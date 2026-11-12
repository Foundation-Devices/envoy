// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

// ignore_for_file: constant_identifier_names

import 'dart:io';

import 'package:envoy/business/local_storage.dart';
import 'package:envoy/util/console.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shards/shards.dart';

import 'package:envoy/util/bug_report_helper.dart';

const String LAST_BACKUP_PREFS = "last_backup_prime";
const String PRIME_SECRET = "prime.secret";
const String PRIME_SECRET_LAST_BACKUP_TIMESTAMP_FILE_NAME =
    "$PRIME_SECRET.backup_timestamp";

const int SECRET_LENGTH_BYTES = 16;

class PrimeShard {
  static final PrimeShard _instance = PrimeShard._internal();
  static const _platform = MethodChannel('envoy');
  static const _shardStorePlatform = MethodChannel('envoy/shard_store');

  static Future<void> init() async {
    try {
      await RustLib.init();
      if (Platform.isIOS) {
        await _logIOSShardStoreEvent("Legacy shard migration started");
        try {
          final status = await _migrateIOSShards();
          await _logIOSShardStoreEvent(
            "Legacy shard migration completed: "
            "${status.sources} source file(s) migrated and verified, "
            "${status.shards} shard record(s) verified",
          );
        } catch (e, stack) {
          await _logIOSShardStoreEvent(
            "Legacy shard migration failed: $e",
            stackTrace: stack,
          );
        }
      }
    } catch (e) {
      EnvoyReport().log("PrimeShard", "Error initializing ShardsLib: $e");
    }
  }

  factory PrimeShard() {
    return _instance;
  }

  // Android: Link reads this path through its ContentProvider.
  String getPrimeSecretPath() {
    return "${LocalStorage().appSupportDir.path}/$PRIME_SECRET";
  }

  PrimeShard._internal() {
    kPrint("Instance of PrimeShard created!");
  }

  Future<Uint8List?> getShard({
    required Uint8List fingerprint,
    int? timestamp,
  }) async {
    if (Platform.isIOS) {
      final currentShard = await _readIOSShard(
        fingerprint: fingerprint,
        timestamp: timestamp,
      );
      try {
        // An older Envoy installation can still update the shared iCloud file,
        // so merge it again before selecting latest.
        await _migrateIOSShards();
      } catch (e, stack) {
        await _logIOSShardStoreEvent(
          "Legacy shard migration retry failed: $e",
          stackTrace: stack,
        );
        final availableShard = currentShard ??
            await _readIOSShard(
              fingerprint: fingerprint,
              timestamp: timestamp,
            );
        if (availableShard != null) {
          return availableShard;
        }
        rethrow;
      }

      final migratedShard = await _readIOSShard(
        fingerprint: fingerprint,
        timestamp: timestamp,
      );
      if (migratedShard != null) {
        return migratedShard;
      }
      return null;
    }

    return ShardBackupFile.getShard(
      filePath: getPrimeSecretPath(),
      fingerprint: U8Array32(fingerprint),
      timestamp: timestamp,
    );
  }

  Future addShard({required List<int> shard}) async {
    if (Platform.isIOS) {
      final backup = await ShardBackup.fromShard(shard: shard);
      await _writeIOSShard(backup);
      return;
    }

    await ShardBackupFile.addNewShard(
      shard: shard,
      filePath: getPrimeSecretPath(),
    );
    if (!Platform.isLinux) {
      _platform.invokeMethod('data_changed');
    }
  }

  static Future<({int sources, int shards})> _migrateIOSShards() async {
    final snapshots = await _shardStorePlatform.invokeMethod<List<Object?>>(
          'read_legacy_prime_shard_files',
        ) ??
        const [];
    var shardCount = 0;
    final verifiedSnapshots = <({String identifier, Uint8List data})>[];

    for (final snapshot in snapshots) {
      if (snapshot is! Map<Object?, Object?>) {
        throw const FormatException('Invalid legacy Prime shard snapshot');
      }
      final data = snapshot['data'];
      final identifier = snapshot['identifier'];
      if (identifier is! String || data is! Uint8List) {
        throw const FormatException('Invalid legacy Prime shard data');
      }

      final backups = data.isEmpty
          ? const <ShardBackup>[]
          : await ShardBackupFile.decodeBytes(data: data);
      shardCount += backups.length;
      for (final backup in backups) {
        await _writeIOSShard(backup);
        final readback = await _readIOSShard(
          fingerprint: Uint8List.fromList(backup.fingerprint),
          timestamp: backup.timestamp.toInt(),
        );
        if (!listEquals(readback, backup.shard)) {
          throw StateError('Prime shard migration readback failed');
        }
      }
      verifiedSnapshots.add((identifier: identifier, data: data));
    }

    for (final snapshot in verifiedSnapshots) {
      final finalized = await _shardStorePlatform.invokeMethod<bool>(
        'finalize_legacy_prime_shard_file',
        {
          'identifier': snapshot.identifier,
          'data': snapshot.data,
        },
      );
      if (finalized != true) {
        throw StateError('Legacy Prime shard cleanup failed');
      }
    }

    return (sources: snapshots.length, shards: shardCount);
  }

  static Future<int> clearIOSShardStoreForDebug() async {
    if (!kDebugMode || !Platform.isIOS) {
      throw UnsupportedError(
        'Clearing the shard Keychain is only available in iOS debug builds',
      );
    }

    final deleted = await _shardStorePlatform.invokeMethod<int>(
      'debug_clear_shard_store',
    );
    if (deleted == null) {
      throw StateError('Shard Keychain clear did not return a result');
    }
    await _logIOSShardStoreEvent(
      "Shard store debug clear completed: $deleted item(s) removed",
    );
    return deleted;
  }

  static Future<void> _logIOSShardStoreEvent(
    String message, {
    StackTrace? stackTrace,
  }) async {
    try {
      await EnvoyReport().log(
        "PrimeShardMigration",
        message,
        stackTrace: stackTrace,
      );
    } catch (e, logStackTrace) {
      kPrint(
        "[PrimeShardMigration] failed to write Envoy report: $e",
        stackTrace: logStackTrace,
      );
    }
  }

  static Future<void> _writeIOSShard(ShardBackup backup) async {
    final written = await _shardStorePlatform.invokeMethod<bool>(
      'write_prime_shard',
      {
        'fingerprint': Uint8List.fromList(backup.fingerprint),
        'timestamp': backup.timestamp.toInt(),
        'shard': backup.shard,
      },
    );
    if (written != true) {
      throw StateError('Prime shard Keychain write failed');
    }
  }

  static Future<Uint8List?> _readIOSShard({
    required Uint8List fingerprint,
    int? timestamp,
  }) async {
    final shard = await _shardStorePlatform.invokeMethod<Uint8List>(
      'read_prime_shard',
      {'fingerprint': fingerprint, 'timestamp': timestamp},
    );
    if (shard == null) {
      return null;
    }

    final backup = await ShardBackup.fromShard(shard: shard);
    if (!listEquals(backup.fingerprint, fingerprint) ||
        (timestamp != null && backup.timestamp.toInt() != timestamp)) {
      throw StateError('Prime shard Keychain metadata mismatch');
    }
    return backup.shard;
  }

  void showSettingsMenu() {
    _platform.invokeMethod('show_settings');
  }

  Future<DateTime?> getNonSecureLastBackupTimestamp() async {
    if (!await LocalStorage().fileExists(
      PRIME_SECRET_LAST_BACKUP_TIMESTAMP_FILE_NAME,
    )) {
      return null;
    }

    String timestampString = await LocalStorage().readFile(
      PRIME_SECRET_LAST_BACKUP_TIMESTAMP_FILE_NAME,
    );
    int timestamp = int.parse(
      timestampString.replaceAll(".", "").substring(0, 13),
    );
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }
}
