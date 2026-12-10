// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:envoy/ble/qlv2/protocol_handler.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/channels/ble_status.dart';
import 'package:envoy/channels/ql_connection.dart';
import 'package:envoy/ui/onboard/prime/prime_routes.dart';
import 'package:envoy/ui/onboard/prime/state/qlv2/prime_onboarding_qlv2_device_storage.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:qlv2/qlv2.dart' as qlv2;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a re-pair QR replaces the saved v1 record and keeps its metadata',
      () async {
    final temp = await Directory.systemTemp.createTemp('qlv2-migration-');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
    messenger.setMockMethodCallHandler(pathProvider, (_) async => temp.path);
    addTearDown(() async {
      messenger.setMockMethodCallHandler(pathProvider, null);
      await temp.delete(recursive: true);
    });
    await LocalStorage.init();
    await EnvoyStorage().init();
    final devices = Devices();
    final existing = Device(
      'Saved Prime',
      DeviceType.passportPrime,
      'prime-1',
      DateTime(2026),
      '1.0.0',
      const Color(0xFF123456),
      bleId: 'original-peripheral',
      peripheralId: 'original-peripheral',
      xid: Uint8List.fromList([1]),
      senderXid: Uint8List.fromList([2]),
      pairedAccountIds: ['existing-account'],
      primeBackupEnabled: true,
      primeFiatCurrency: 'EUR',
      onboardingComplete: true,
    );
    await devices.add(existing);
    final qr = Uri.parse(
        'https://qr.foundation.xyz/?p=00:01:02:03:04:05&k=01&s=prime-1');
    expect(primePairingRoute(qr.queryParameters), ONBOARD_PRIME_BLUETOOTH);
    expect(primePairingRoute({'p': qr.queryParameters['p']!, 'k': '01'}),
        ONBOARD_PRIME);
    expect(primePairingRoute({...qr.queryParameters, 's': 'unknown-prime'}),
        ONBOARD_PRIME);
    expect(
        primePairingRoute({...qr.queryParameters}..remove('k')), ONBOARD_PRIME);
    final connection = _FakeQLConnection();
    final handler = _FakeQLV2ProtocolHandler(
      _details(onboardingComplete: true),
      hasCredentials: true,
    );
    await saveCompletedQlv2PassportDevice(
      device: connection,
      handler: handler,
      replacingQlv1: existing,
    );

    await devices.restore();
    final saved = devices.getPrimeDevices.single;
    expect(primePairingRoute(qr.queryParameters), ONBOARD_PRIME);
    expect(saved.serial, existing.serial);
    expect(saved.protocol, PrimeConnectionProtocol.qlV2);
    expect(saved.name, 'Prime');
    final connected = _ConnectedQlv2Device(saved.name, connection);
    connection.v2Handler = handler;
    await devices.renameDevice(connected, '    ');
    await devices.renameDevice(connected, '  Prime  ');
    expect(handler.renameRequest, isNull);
    await devices.renameDevice(connected, '  Vault  ');
    expect(handler.renameRequest, 'Vault');
    expect(connected.name, 'Prime');

    await devices.updatePrimeDetails(
      serial: saved.serial,
      name: '  Vault  ',
      firmwareVersion: '2.0.0',
      onboardingComplete: true,
    );
    expect(saved.name, 'Vault');
    await devices.updatePrimeDetails(
      serial: saved.serial,
      name: '  ',
      firmwareVersion: '2.0.0',
      onboardingComplete: true,
    );
    expect(saved.name, 'Vault');
    expect(saved.datePaired, existing.datePaired);
    expect(saved.color, existing.color);
    expect(saved.pairedAccountIds, existing.pairedAccountIds);
    expect(saved.primeBackupEnabled, isTrue);
    expect(saved.primeFiatCurrency, 'EUR');
    expect(saved.firmwareVersion, '2.0.0');
    expect(saved.peripheralId, 'new-peripheral');
    expect(saved.qlv2Identity, [3]);
    expect(saved.qlv2PeerBundle, [4]);
    expect(saved.xid, isNull);
    expect(saved.senderXid, isNull);
  });

  test('migration rejects a different serial before reading credentials',
      () async {
    final device = _FakeQLConnection();
    final handler =
        _FakeQLV2ProtocolHandler(_details(onboardingComplete: true));
    final existing = Device(
      'Saved Prime',
      DeviceType.passportPrime,
      'different-prime',
      DateTime(2026),
      '1.0.0',
      const Color(0x00000000),
    );

    await expectLater(
      saveCompletedQlv2PassportDevice(
        device: device,
        handler: handler,
        replacingQlv1: existing,
      ),
      throwsStateError,
    );
    expect(handler.readPairingCredentials, isFalse);
    expect(device.primeSerial, isNull);
  });

  test('fresh QLv2 pairing keeps only the serial in memory', () async {
    final device = _FakeQLConnection();
    final handler =
        _FakeQLV2ProtocolHandler(_details(onboardingComplete: false));
    final finished = <String>[];

    final persisted = await prepareQlv2PassportDeviceAfterPairing(
      device: device,
      handler: handler,
      finish: (firmwareVersion) async => finished.add(firmwareVersion),
    );

    expect(persisted, isFalse);
    expect(device.primeSerial, 'prime-1');
    expect(handler.readPairingCredentials, isFalse);
    expect(finished, isEmpty);
  });

  test('pairing an onboarded QLv2 Prime saves it and finishes onboarding',
      () async {
    final device = _FakeQLConnection();
    final handler =
        _FakeQLV2ProtocolHandler(_details(onboardingComplete: true));
    final events = <String>[];

    final persisted = await prepareQlv2PassportDeviceAfterPairing(
      device: device,
      handler: handler,
      save: ({required device, required handler, passportDetails}) async {
        events.add('save');
        return passportDetails!;
      },
      finish: (firmwareVersion) async => events.add('finish $firmwareVersion'),
    );

    expect(persisted, isTrue);
    expect(events, ['save', 'finish 2.0.0']);
  });
}

qlv2.PassportDetailsResponse _details({required bool onboardingComplete}) {
  return qlv2.PassportDetailsResponse(
    deviceName: 'Prime',
    model: qlv2.PassportModel.prime,
    firmwareVersion: const qlv2.PassportFirmwareVersion(field0: '2.0.0'),
    serial: const qlv2.PassportSerial(field0: 'prime-1'),
    color: qlv2.PassportColor.light,
    onboardingComplete: onboardingComplete,
  );
}

class _ConnectedQlv2Device extends Fake implements Device {
  _ConnectedQlv2Device(this.name, this.connection);

  final QLConnection connection;

  @override
  String name;

  @override
  DeviceType get type => DeviceType.passportPrime;

  @override
  PrimeConnectionProtocol get protocol => PrimeConnectionProtocol.qlV2;

  @override
  QLConnection qlConnection() => connection;
}

class _FakeQLConnection extends Mock implements QLConnection {
  @override
  QLV2ProtocolHandler? v2Handler;

  @override
  String? primeSerial;

  @override
  String get deviceId => 'new-peripheral';

  @override
  DeviceStatus get lastDeviceStatus =>
      const DeviceStatus(connected: true, peripheralId: 'new-peripheral');
}

class _FakeQLV2ProtocolHandler extends Mock implements QLV2ProtocolHandler {
  _FakeQLV2ProtocolHandler(this.details, {this.hasCredentials = false});

  final qlv2.PassportDetailsResponse details;
  final bool hasCredentials;
  bool readPairingCredentials = false;
  String? renameRequest;

  @override
  Future<void> updateDeviceName(String newName) async {
    renameRequest = newName;
  }

  @override
  Future<qlv2.PassportDetailsResponse> fetchPassportDetails() async => details;

  @override
  Future<qlv2.PassportDetailsResponse> fetchPassportDetailsAfterPairing() =>
      fetchPassportDetails();

  @override
  Future<Uint8List> ownIdentity() async {
    readPairingCredentials = true;
    return Uint8List.fromList(hasCredentials ? [3] : []);
  }

  @override
  Future<Uint8List?> getPersistedPeer() async {
    readPairingCredentials = true;
    return hasCredentials ? Uint8List.fromList([4]) : null;
  }
}
