// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:backup/backup.dart' as backup;
import 'package:backup/src/rust/frb_generated.dart' show RustLibApi;
import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:sembast/sembast_io.dart';

/// A Magic Backup seed that device backup restored onto a fresh install.
const _restoredSeed = 'abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon abandon about';
const _legacyTimestampKeys = ['last_backup', 'last_cloud_backup'];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('envoy-seed-test-');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => directory.path,
    );
    await EnvoyStorage().init();
    await EnvoyStorage().setString('startup_backup_test', 'before paths');
    await LocalStorage.init();
    final errorHandler = FlutterError.onError;
    await EnvoyReport().init();
    FlutterError.onError = errorHandler;
  });

  tearDownAll(() async {
    await databaseFactoryIo.deleteDatabase('${directory.path}/envoy.db');
    await databaseFactoryIo.deleteDatabase('${directory.path}/logs.db');
    await directory.delete(recursive: true);
  });

  test('generate keeps a stored seed that has no wallet yet', () async {
    await EnvoySeed().store(_restoredSeed);

    expect(await EnvoySeed().seedMayBeStored(), isTrue);
    expect(await EnvoySeed().generate(), isFalse);
    expect(await EnvoySeed().get(), _restoredSeed);
    expect(EnvoySeed().walletDerived(), isFalse);
  });

  test('the settings upload and explicit backup share one request', () async {
    final seed = EnvoySeed();
    final api = _BackupApi();
    backup.RustLib.initMock(api: api);
    await Settings().setSyncToCloud(false);
    expect(seed.getLastBackupTime(cloud: false), isNull);
    expect(seed.getLastBackupTime(cloud: true), isNull);
    await seed.store(_restoredSeed);
    final account = EnvoyAccount(
      id: 'backup-test',
      name: 'Backup test',
      color: '',
      preferredAddressType: AddressType.p2Wpkh,
      seedHasPassphrase: false,
      index: 0,
      descriptors: [],
      network: Network.bitcoin,
      nextAddress: [],
      balance: BigInt.zero,
      unlockedBalance: BigInt.zero,
      isHot: true,
      transactions: [],
      utxo: [],
      tags: [],
      xfp: '12345678',
      externalPublicDescriptors: [],
      archived: false,
    );
    await NgAccountManager().addAccount(account, _AccountHandler(account));

    await seed.backupData();
    final localTime = seed.getLastBackupTime(cloud: false);
    expect(localTime, isNotNull);
    expect(seed.getLastBackupTime(cloud: true), isNull);

    api.failUpload = true;
    final failed = seed.backupCompletedStream.stream.first;
    await Settings().setSyncToCloud(true);
    await api.uploadStarted.future.timeout(const Duration(seconds: 5));

    final explicitBackup = expectLater(seed.backupData(), throwsStateError);
    api.uploadGate.complete();
    await explicitBackup;
    expect(await failed, isFalse);
    expect(api.uploads, 1);
    expect(seed.getLastBackupTime(cloud: true), isNull);
    expect(seed.getLastBackupTime(cloud: false), localTime);

    api.failUpload = false;
    final completed = seed.backupCompletedStream.stream.first;
    await seed.backupData();
    expect(await completed, isTrue);
    expect(seed.getLastBackupTime(cloud: true), isNotNull);
    expect(seed.getLastBackupTime(cloud: false), localTime);
    expect(api.uploads, 2);
  });

  test('local timestamp files stay out of exports and survive restores',
      () async {
    final storage = EnvoyStorage();
    final seed = EnvoySeed();
    final cloudTime = DateTime.now().toUtc();
    final localTime = cloudTime.subtract(const Duration(minutes: 1));
    await LocalStorage().saveFile(
      'envoy_local_backup.timestamp',
      localTime.toIso8601String(),
    );
    await LocalStorage().saveFile(
      'envoy_cloud_backup.timestamp',
      cloudTime.toIso8601String(),
    );
    await storage.setString('backup_test_preference', 'keep this');

    final exported = jsonDecode(await storage.export()) as Map<String, dynamic>;
    final stores = exported['stores'] as List;
    final preferences = stores.singleWhere(
      (store) => store['name'] == preferencesStoreName,
    );
    final keys = preferences['keys'] as List;
    final values = preferences['values'] as List;
    for (final key in _legacyTimestampKeys) {
      expect(keys, isNot(contains(key)));
    }

    final legacyTime = DateTime.utc(2024).toIso8601String();
    keys.insertAll(0, _legacyTimestampKeys);
    values.insertAll(0, [legacyTime, legacyTime]);
    await storage.restore(jsonEncode(exported));

    expect(seed.getLastBackupTime(cloud: false), localTime);
    expect(seed.getLastBackupTime(cloud: true), cloudTime);
    expect(storage.getString('backup_test_preference'), 'keep this');

    final restored = await storage.export();
    for (final key in _legacyTimestampKeys) {
      expect(restored, isNot(contains('"$key"')));
    }

    await seed.removeSeed();
    expect(await seed.get(), isNull);
    expect(seed.getLastBackupTime(cloud: false), isNull);
    expect(seed.getLastBackupTime(cloud: true), isNull);
  });
}

class _BackupApi implements RustLibApi {
  final uploadStarted = Completer<void>();
  final uploadGate = Completer<void>();
  bool failUpload = false;
  int uploads = 0;

  @override
  Future<bool> crateApiBackupBackupPerformBackupV2({
    required Map<String, String> payload,
    required String seedWords,
    required String v2ServerUrl,
    required String localBackup,
    required int proxyPort,
    required bool performCloud,
  }) async {
    if (performCloud) {
      uploads++;
      if (!uploadStarted.isCompleted) uploadStarted.complete();
      await uploadGate.future;
      if (failUpload) throw StateError('upload failed');
    }
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _AccountHandler implements EnvoyAccountHandler {
  _AccountHandler(this.account);

  final EnvoyAccount account;

  @override
  Future<EnvoyAccount> state() async => account;

  @override
  Future<String> getAccountBackup() async => '{}';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
