// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:convert';
import 'dart:io';

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/account/device_manager.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/business/uniform_resource.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:ngwallet/src/rust/frb_generated.dart' show RustLibApi;
import 'package:sembast/sembast_io.dart';

// One Passport export, from pairing_test.dart.
const _xfp = 808196535;
const _bip84Xpub =
    'xpub6DSVbgAYYafWnxj7S58sdcuqLDiDtD3sWTN1eWgH8J3V11BajGSDWr1mHY7Cw1LNLCz8WAW16L1SZ3hJs45CvB31RjkNa7XrK8SpeEYSNKZ';
const _otherXpub =
    'xpub6Bn4NJb2qKkQUfHhWkRkvfVxDLxfcBcBBqBM4inCyt6tjH7iFmWcAcyDi4GC9ppYPvWPfppYTwQ9pJieVrd6NL27tHXprXeNSuWDdS7XovD';

Map<String, dynamic> _export({
  required String serial,
  String deviceName = 'Mine',
  String accountName = 'Primary',
  String derivation = "m/84'/0'/0'",
  String xpub = _bip84Xpub,
}) =>
    {
      "acct_name": accountName,
      "acct_num": 0,
      "fw_version": "v2.3.0",
      "serial": serial,
      "device_name": deviceName,
      "hw_version": 1.2,
      "bip84": {"derivation": derivation, "xpub": xpub, "xfp": _xfp},
    };

Binary _qr(Map<String, dynamic> export) =>
    Binary.fromPayload(utf8.encode(jsonEncode(export)));

EnvoyAccount _account(NgAccountConfig config) => EnvoyAccount(
      id: config.id,
      name: config.name,
      color: '',
      deviceSerial: config.deviceSerial,
      preferredAddressType: config.preferredAddressType,
      seedHasPassphrase: false,
      index: config.index,
      descriptors: config.descriptors,
      network: config.network,
      nextAddress: [],
      balance: BigInt.zero,
      unlockedBalance: BigInt.zero,
      isHot: false,
      transactions: [],
      utxo: [],
      tags: [],
      xfp: '',
      externalPublicDescriptors: [],
      archived: false,
    );

String? _deviceName(String serial) =>
    Devices().devices.where((d) => d.serial == serial).firstOrNull?.name;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final api = _WalletApi();
  late Directory directory;

  // An account paired from [serial], with its device registered.
  Future<_AccountHandler> pair(String serial) async {
    final export = _export(serial: serial);
    final handler =
        _AccountHandler(_account(await getPassportAccountFromJson(export)));
    await NgAccountManager().addAccount(handler.account, handler);
    await Devices().add(getDeviceFromJson(export));
    return handler;
  }

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('envoy-import-test-');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => directory.path,
    );
    await LocalStorage.init();
    await EnvoyStorage().init();
    final errorHandler = FlutterError.onError;
    await EnvoyReport().init();
    FlutterError.onError = errorHandler;
    RustLib.initMock(api: api);
  });

  tearDown(() async {
    for (final account in [...NgAccountManager().accounts]) {
      await NgAccountManager().deleteAccount(account);
    }
    api.failCreate = false;
  });

  tearDownAll(() async {
    await databaseFactoryIo.deleteDatabase('${directory.path}/envoy.db');
    await databaseFactoryIo.deleteDatabase('${directory.path}/logs.db');
    await directory.delete(recursive: true);
  });

  test('an import with other keys changes nothing', () async {
    final existing = await pair('AAAA-0001');

    await expectLater(
      NgAccountManager().addPassportAccount(_qr(_export(
        serial: 'AAAA-0001',
        deviceName: 'Evil',
        accountName: 'Evil',
        xpub: _otherXpub,
      ))),
      throwsA(isA<RejectedPassportImport>()),
    );

    expect(existing.renamedTo, isNull);
    expect(existing.added, isEmpty);
    expect(_deviceName('AAAA-0001'), 'Mine');
    expect(NgAccountManager().accounts.map((a) => a.id), [existing.account.id]);
  });

  test('a malformed derivation changes nothing', () async {
    final existing = await pair('AAAA-0002');

    await expectLater(
      NgAccountManager().addPassportAccount(_qr(_export(
        serial: 'AAAA-0002',
        deviceName: 'Evil',
        derivation: "m/84'/0'/0']86",
      ))),
      throwsA(isA<RejectedPassportImport>()),
    );

    expect(existing.added, isEmpty);
    expect(_deviceName('AAAA-0002'), 'Mine');
  });

  test('an import that matches no account leaves the device alone', () async {
    final existing = await pair('AAAA-0003');
    final descriptor = existing.account.descriptors.single;
    await NgAccountManager.getAccountDirectory(
      deviceSerial: 'AAAA-0003',
      network: existing.account.network.toString(),
      number: existing.account.index,
      fingerprint: NgAccountManager.getFingerprint(descriptor.internal)!,
    ).create(recursive: true);

    await expectLater(
      NgAccountManager().addPassportAccount(_qr(_export(
        serial: 'AAAA-0003',
        deviceName: 'Evil',
        derivation: "m/84'/0'/5'",
      ))),
      throwsA(isA<AccountAlreadyPaired>()),
    );

    expect(_deviceName('AAAA-0003'), 'Mine');
  });

  test('a failed replacement keeps the old account', () async {
    final existing = await pair('AAAA-0004');
    api.failCreate = true;

    final (result, account) = await NgAccountManager()
        .addPassportAccount(_qr(_export(serial: 'BBBB-0004')));

    expect(result, DeviceAccountResult.ERROR);
    expect(account, isNull);
    expect(existing.deleted, isFalse);
    expect(NgAccountManager().accounts.map((a) => a.id), [existing.account.id]);
    expect(_deviceName('BBBB-0004'), isNull);
  });

  test('a replacement deletes the old account after the new one exists',
      () async {
    final existing = await pair('AAAA-0005');

    final (result, account) = await NgAccountManager()
        .addPassportAccount(_qr(_export(serial: 'BBBB-0005')));

    expect(result, DeviceAccountResult.ADDED);
    expect(account?.deviceSerial, 'BBBB-0005');
    expect(existing.deleted, isTrue);
    expect(
        NgAccountManager().accounts.map((a) => a.deviceSerial), ['BBBB-0005']);
    expect(_deviceName('BBBB-0005'), 'Mine');
  });
}

mixin _NativeHandle {
  bool disposed = false;

  bool get isDisposed => disposed;
  void dispose() => disposed = true;
}

class _AccountHandler extends Fake
    with _NativeHandle
    implements EnvoyAccountHandler {
  _AccountHandler(this.account);

  final EnvoyAccount account;
  final added = <NgDescriptor>[];
  String? renamedTo;
  bool deleted = false;

  @override
  Future<EnvoyAccount> state() async => account;

  @override
  Future<void> renameAccount({required String name}) async {
    renamedTo = name;
  }

  @override
  Future<void> addDescriptor({required NgDescriptor ngDescriptor}) async =>
      added.add(ngDescriptor);

  @override
  Future<void> setPreferredAddressType(
      {required AddressType addressType}) async {}

  @override
  Future<void> deleteAccount() async {
    deleted = true;
  }
}

class _WalletApi extends Fake implements RustLibApi {
  bool failCreate = false;

  @override
  Future<EnvoyAccountHandler>
      crateApiEnvoyWalletEnvoyAccountHandlerAddAccountFromConfig(
          {required NgAccountConfig config, required String dbPath}) async {
    if (failCreate) throw StateError('Account creation failed');
    return _AccountHandler(_account(config));
  }
}
