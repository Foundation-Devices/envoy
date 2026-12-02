// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/ui/envoy_colors.dart';
import 'package:envoy/ui/widgets/color_util.dart';
import 'package:envoy/util/xfp_endian.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:uuid/uuid.dart';

Future<NgAccountConfig> getPassportAccountFromJson(dynamic json) async {
  bool oldJsonFormat = json['xpub'] != null;
  bool taprootEnabled = Settings().taprootEnabled();
  List<NgDescriptor> descriptors = [];

  if (!oldJsonFormat) {
    final bip84 = json["bip84"];
    if (bip84 != null) {
// TODO: try here
      descriptors.add(await getWalletFromJson(bip84));
    }

    final bip86 = json["bip86"];
    if (bip86 != null) {
      descriptors.add(await getWalletFromJson(bip86));
    }
  } else {
    descriptors.add(await getWalletFromJson(json));
  }

  Device device = getDeviceFromJson(json);

  int accountNumber = json["acct_num"];

  String externalDescriptor = descriptors.first.external_ ?? "";
  int publicKeyIndex = externalDescriptor.indexOf("]") + 1;

  String publicKeyType =
      externalDescriptor.substring(publicKeyIndex, publicKeyIndex + 4);

  Network network;
  if (publicKeyType == "tpub") {
    network = Network.testnet4;
  } else {
    network = Network.bitcoin;
  }

  AddressType addressType = AddressType.p2Wpkh;

  if (taprootEnabled) {
    //if any of the descriptors is taproot,
    //then use taproot as the preferred address type
    for (var descriptor in descriptors) {
      if (descriptor.addressType == AddressType.p2Tr) {
        addressType = AddressType.p2Tr;
        break;
      }
    }
  }

  int colorIndex = (accountNumber) % (EnvoyColors.listAccountTileColors.length);
  Color color = EnvoyColors.listAccountTileColors[colorIndex];
  if (accountNumber == 2147483646) {
    color = Colors.red;
  }
  NgAccountConfig accountConfig = NgAccountConfig(
      name: json["acct_name"] + " (#${accountNumber.toString()})",
      color: color.toHex(),
      seedHasPassphrase: false,
      deviceSerial: device.serial,
      dateAdded: DateTime.now().toString(),
      preferredAddressType: addressType,
      index: accountNumber,
      descriptors: descriptors,
      dateSynced: null,
      id: Uuid().v4(),
      network: network,
      archived: false,
      lastRemoteSequence: BigInt.zero);

  // show freshly added testnet account if it is the only account (prevents empty Home for new users)
  if ((accountConfig.network == Network.testnet4 ||
          accountConfig.network == Network.testnet) &&
      NgAccountManager().accounts.isEmpty) {
    Settings().setShowTestnetAccounts(true);
  }

  return accountConfig;
}

DeviceColor _deviceColorFromJson(dynamic raw) {
  if (raw == null) return DeviceColor.light;

  switch (raw as String) {
    case 'midnightbronze':
      return DeviceColor.dark;
    case 'arcticcopper':
      return DeviceColor.light;
    default:
      return DeviceColor.light;
  }
}

Device getDeviceFromJson(Map<String, dynamic> json) {
  var fwVersion = json["fw_version"].toString();
  var serial = json["serial"].toString();
  String deviceName = json.containsKey("device_name") &&
          json["device_name"].toString().isNotEmpty
      ? json["device_name"].toString()
      : "Passport";

// Pick colours
  int colorIndex =
      Devices().devices.length % (EnvoyColors.listTileColorPairs.length);

  DeviceType deviceType = () {
    final hwVersion = json["hw_version"];
    if (hwVersion == 1) return DeviceType.passportGen1;
    if (hwVersion == 1.2) return DeviceType.passportGen12;
    return DeviceType.passportPrime;
  }();

  final deviceColor = _deviceColorFromJson(json["color"]);

  Device device = Device(deviceName, deviceType, serial, DateTime.now(),
      fwVersion, EnvoyColors.listAccountTileColors[colorIndex],
      deviceColor: deviceColor);
  return device;
}

Future<NgDescriptor> getWalletFromJson(Map<String, dynamic> json) async {
  // The QR is unauthenticated: accept only Passport's own shape, with the
  // script type taken from the purpose, m/84'|86'/coin'/account'.
  final path = RegExp(r"^m/(84|86)['h](/\d+['h]){2}$")
      .firstMatch(json["derivation"].toString());
  final xpub = json["xpub"].toString();
  if (path == null || !RegExp(r"^[1-9A-HJ-NP-Za-km-z]+$").hasMatch(xpub)) {
    throw RejectedPassportImport();
  }
  String scriptType = path[1] == "86" ? "tr" : "wpkh";
  String xfp = reverseXfpStringEndianness(json["xfp"].toRadixString(16));
  String derivation =
      json["derivation"].toString().replaceAll("'", "h").replaceAll("m", "");

  var partialDescriptor = "$scriptType([$xfp$derivation]$xpub";

  var externalDescriptor = "$partialDescriptor/0/*)";
  var internalDescriptor = "$partialDescriptor/1/*)";
  AddressType addressType = AddressType.p2Wpkh;
  if (scriptType == "tr") {
    addressType = AddressType.p2Tr;
  }
  return NgDescriptor(
      internal: internalDescriptor,
      external_: externalDescriptor,
      addressType: addressType);
}

// Origin and key of a single-key descriptor such as
// `wpkh([xfp/84h/0h/0h]xpub/0/*)`, or null if it has neither.
(String, String)? _descriptorKey(String? descriptor) {
  final match =
      RegExp(r"\[([0-9a-fA-F]+)((?:/\d+['hH]?)*)\]([1-9A-HJ-NP-Za-km-z]+)")
          .firstMatch(descriptor ?? "");
  if (match == null) return null;
  final origin =
      "${match[1]!.toLowerCase()}${match[2]!.replaceAll(RegExp("['H]"), "h")}";
  return (origin, match[3]!);
}

/// Whether [imported] has different keys, or another type, for an address
/// type or origin [existing] already holds. A genuine export never does.
bool descriptorsConflict(
    List<NgDescriptor> existing, List<NgDescriptor> imported) {
  for (final descriptor in imported) {
    for (final current in existing) {
      final keys = [
        descriptor.internal,
        descriptor.external_,
        current.internal,
        current.external_,
      ].nonNulls.map(_descriptorKey).toSet();
      final sameType = current.addressType == descriptor.addressType;
      if (!sameType && keys.map((key) => key?.$1).toSet().length > 1) continue;
      if (!sameType || keys.length != 1 || keys.single == null) return true;
    }
  }
  return false;
}
