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
            "${status.sources} source file(s) migrated, backed up, and removed, "
            "${status.shards} shard record(s) verified, "
            "${status.failures} source file(s) failed",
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
      try {
        // An older Envoy installation can still update the shared iCloud file,
        // so merge it again before selecting latest.
        await _migrateIOSShards();
      } catch (e, stack) {
        await _logIOSShardStoreEvent(
          "Legacy shard migration retry failed: $e",
          stackTrace: stack,
        );
      }

      return _readIOSShard(
        fingerprint: fingerprint,
        timestamp: timestamp,
      );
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

  static Future<({int sources, int shards, int failures})>
      _migrateIOSShards() async {
    final snapshots = await _shardStorePlatform.invokeMethod<List<Object?>>(
          'read_legacy_prime_shard_files',
        ) ??
        const [];
    var sourceCount = 0;
    var shardCount = 0;
    var failureCount = 0;

    for (final snapshot in snapshots) {
      var identifier = "unknown";
      try {
        if (snapshot is! Map<Object?, Object?>) {
          throw const FormatException('Invalid legacy Prime shard snapshot');
        }
        final data = snapshot['data'];
        final rawIdentifier = snapshot['identifier'];
        if (rawIdentifier is String) {
          identifier = rawIdentifier;
        }
        if (rawIdentifier is! String || data is! Uint8List) {
          throw const FormatException('Invalid legacy Prime shard data');
        }

        final backups = data.isEmpty
            ? const <ShardBackup>[]
            : await ShardBackupFile.decodeBytes(data: data);
        for (final backup in backups) {
          await _writeIOSShard(backup);
          final readback = await _readIOSShard(
            fingerprint: Uint8List.fromList(backup.fingerprint),
            timestamp: backup.timestamp.toInt(),
          );
          if (!listEquals(readback, backup.shard)) {
            throw StateError('Prime shard migration readback failed');
          }
          shardCount++;
        }

        final finalized = await _shardStorePlatform.invokeMethod<bool>(
          'finalize_legacy_prime_shard_file',
          {
            'identifier': identifier,
            'data': data,
          },
        );
        if (finalized != true) {
          throw StateError('Legacy Prime shard cleanup failed');
        }
        sourceCount++;
      } catch (e, stack) {
        failureCount++;
        await _logIOSShardStoreEvent(
          "Legacy shard migration source failed: $identifier: $e",
          stackTrace: stack,
        );
      }
    }

    return (
      sources: sourceCount,
      shards: shardCount,
      failures: failureCount,
    );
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
