// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/ble/qlv2/protocol_handler.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/prime_onboarding.dart';
import 'package:envoy/channels/ql_connection.dart';
import 'package:envoy/ui/envoy_colors.dart' as legacy_colors;
import 'package:envoy/util/console.dart';
import 'package:qlv2/qlv2.dart' as qlv2;

typedef SaveCompletedQlv2PassportDevice = Future<qlv2.PassportDetailsResponse>
    Function({
  required QLConnection device,
  required QLV2ProtocolHandler handler,
  qlv2.PassportDetailsResponse? passportDetails,
});

Future<qlv2.PassportDetailsResponse> saveCompletedQlv2PassportDevice({
  required QLConnection device,
  required QLV2ProtocolHandler handler,
  qlv2.PassportDetailsResponse? passportDetails,
  Device? replacingQlv1,
}) async {
  passportDetails ??= await handler.fetchPassportDetails();
  final serial = passportDetails.serial.field0;
  if (replacingQlv1 != null &&
      (serial != replacingQlv1.serial || !passportDetails.onboardingComplete)) {
    throw StateError('The QR does not identify the saved onboarded Passport');
  }
  final identityBytes = await handler.ownIdentity();
  final peerBundleBytes = await handler.getPersistedPeer();
  if (identityBytes.isEmpty ||
      peerBundleBytes == null ||
      peerBundleBytes.isEmpty) {
    throw StateError('QL v2 pairing credentials are incomplete.');
  }
  final existingDevice = replacingQlv1 ??
      Devices().getDeviceBySerial(serial) ??
      device.getDevice();

  final reportedName = passportDetails.deviceName.trim();
  final deviceName = reportedName.isNotEmpty
      ? reportedName
      : existingDevice?.name ?? "Passport Prime";
  final peripheralId = device.lastDeviceStatus.peripheralId;
  final deviceType = _mapQlv2PassportModel(
    passportDetails.model,
    fallback: existingDevice?.type,
  );
  final deviceColor = _mapQlv2PassportColor(
    passportDetails.color,
    fallback: existingDevice?.deviceColor,
  );

  kPrint(
    "[PrimeOnboarding] qlv2_device_storage: saving device "
    "serial=$serial name=$deviceName bleId=${device.deviceId} "
    "peripheralId=${peripheralId == null || peripheralId.isEmpty ? device.deviceId : peripheralId} "
    "existing=${existingDevice != null} onboardingComplete=true",
  );

  await Devices().add(
    Device(
      deviceName,
      deviceType,
      serial,
      existingDevice?.datePaired ?? DateTime.now(),
      passportDetails.firmwareVersion.field0,
      existingDevice?.color ??
          legacy_colors.EnvoyColors.listAccountTileColors[0],
      bleId: device.deviceId,
      peripheralId: peripheralId == null || peripheralId.isEmpty
          ? device.deviceId
          : peripheralId,
      deviceColor: deviceColor,
      qlv2Identity: identityBytes,
      qlv2PeerBundle: peerBundleBytes,
      protocol: PrimeConnectionProtocol.qlV2,
      pairedAccountIds: existingDevice?.pairedAccountIds,
      primeBackupEnabled: existingDevice?.primeBackupEnabled,
      onboardingComplete: true,
    ),
    replacingQlv1: replacingQlv1,
  );
  device.primeSerial = serial;

  kPrint(
    "[PrimeOnboarding] qlv2_device_storage: saved device serial=$serial",
  );
  return passportDetails;
}

Future<bool> prepareQlv2PassportDeviceAfterPairing({
  required QLConnection device,
  required QLV2ProtocolHandler handler,
  SaveCompletedQlv2PassportDevice save = saveCompletedQlv2PassportDevice,
  FinishPrimeOnboarding finish = finishPrimeOnboarding,
}) async {
  final passportDetails = await handler.fetchPassportDetailsAfterPairing();
  device.primeSerial = passportDetails.serial.field0;
  if (!passportDetails.onboardingComplete) return false;

  await save(
    device: device,
    handler: handler,
    passportDetails: passportDetails,
  );
  await finish(passportDetails.firmwareVersion.field0);
  return true;
}

DeviceType _mapQlv2PassportModel(
  qlv2.PassportModel model, {
  DeviceType? fallback,
}) {
  return switch (model) {
    qlv2.PassportModel.gen1 => DeviceType.passportGen1,
    qlv2.PassportModel.gen2 => DeviceType.passportGen12,
    qlv2.PassportModel.prime => DeviceType.passportPrime,
    qlv2.PassportModel.unknown => fallback ?? DeviceType.passportPrime,
  };
}

DeviceColor _mapQlv2PassportColor(
  qlv2.PassportColor color, {
  DeviceColor? fallback,
}) {
  return switch (color) {
    qlv2.PassportColor.light => DeviceColor.light,
    qlv2.PassportColor.dark => DeviceColor.dark,
    qlv2.PassportColor.unknown => fallback ?? DeviceColor.light,
  };
}
