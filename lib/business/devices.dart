// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later
// ignore_for_file: constant_identifier_names
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/ble/bluetooth_manager.dart';
import 'package:envoy/ble/qlv2/protocol_handler.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/channels/bluetooth_channel.dart';
import 'package:envoy/channels/ql_connection.dart';
import 'package:envoy/channels/serialized_operation_queue.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/util/color_serializer.dart';
import 'package:envoy/util/console.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:envoy/util/list_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation_api/foundation_api.dart' as api;
import 'package:json_annotation/json_annotation.dart';

part 'devices.g.dart';

enum DeviceType {
  passportGen1(0),
  passportGen12(1),
  passportPrime(2);

  final int id;

  const DeviceType(this.id);
}

enum DeviceColor { light, dark }

enum PrimeConnectionProtocol { qlV1, qlV2 }

@JsonSerializable()
class Device {
  String name;
  final DeviceType type;
  final DeviceColor deviceColor;
  final String serial;
  @JsonKey(defaultValue: "")
  final String bleId;
  @JsonKey(defaultValue: "")
  final String peripheralId;
  @JsonKey(defaultValue: false)
  bool onboardingComplete;
  @JsonKey(defaultValue: PrimeConnectionProtocol.qlV1)
  final PrimeConnectionProtocol protocol;
  @Uint8ListConverter()
  Uint8List? xid;

  //type QuantumLinkIdentity
  @Uint8ListConverter()
  Uint8List? senderXid;
  @Uint8ListConverter()
  Uint8List? qlv2Identity;
  @Uint8ListConverter()
  Uint8List? qlv2PeerBundle;
  final DateTime datePaired;
  String firmwareVersion;
  List<String>? pairedAccountIds;
  bool? primeBackupEnabled;
  String? primeFiatCurrency;

  @JsonKey(toJson: colorToJson, fromJson: colorFromJson)
  final Color color;

  Device(
    this.name,
    this.type,
    this.serial,
    this.datePaired,
    this.firmwareVersion,
    this.color, {
    this.deviceColor = DeviceColor.light,
    this.bleId = "",
    this.peripheralId = "",
    this.xid,
    this.senderXid,
    this.qlv2Identity,
    this.qlv2PeerBundle,
    this.pairedAccountIds,
    this.primeBackupEnabled,
    this.primeFiatCurrency,
    this.onboardingComplete = false,
    this.protocol = PrimeConnectionProtocol.qlV1,
  });

  // Serialisation
  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceToJson(this);

  bool get hasQlPairingCredentials => switch (protocol) {
        PrimeConnectionProtocol.qlV1 => xid?.isNotEmpty == true,
        PrimeConnectionProtocol.qlV2 => qlv2Identity?.isNotEmpty == true &&
            qlv2PeerBundle?.isNotEmpty == true,
      };

  /// Deserialize the stored QuantumLinkIdentity (sender XID)
  Future<api.QuantumLinkIdentity?> getQlIdentity() async {
    if (type != DeviceType.passportPrime) {
      throw UnimplementedError(
        "This method is only supported for Passport Prime devices",
      );
    }
    List<int>? senderXid = this.senderXid?.toList();
    if (senderXid == null) {
      /// Fallback to old storage method for backwards compatibility
      final qlIdentity = await EnvoyStorage().getQuantumLinkIdentity();
      if (qlIdentity == null) return null;
      return qlIdentity;
    }
    final sender = await api.deserializeQlIdentity(data: senderXid.toList());
    QLConnection.debugIdentitiesQuantumLinkIdentity(
      message: "Deserializing QL Identity ",
      identity: sender,
    );
    return sender;
  }

  /// Deserialize the stored XidDocument (recipient XID)
  Future<api.XidDocument?> getXidDocument() async {
    if (type != DeviceType.passportPrime) {
      throw UnimplementedError(
        "This method is only supported for Passport Prime devices",
      );
    }
    if (xid == null) return null;
    final x = await api.deserializeXid(data: xid!.toList());
    QLConnection.debugIdentitiesXidDocument(
      message: "Deserializing  XID ",
      recipient: x,
    );
    return x;
  }

  // //getter for connection associated with this device
  QLConnection qlConnection() {
    if (type != DeviceType.passportPrime) {
      throw UnimplementedError(
        "This method is only supported for Passport Prime devices",
      );
    }
    final id = Platform.isAndroid ? bleId : peripheralId;
    return BluetoothChannel().getDeviceChannel(id);
  }
}

class Devices extends ChangeNotifier {
  // Prevent concurrent connect() calls
  bool _isConnectingPrimes = false;

  @override
  // ignore: must_call_super
  void dispose({bool? force}) {
    // prevents riverpods StateNotifierProvider from disposing it
    if (force == true) {
      super.dispose();
    }
  }

  List<Device> devices = [];
  final LocalStorage _ls = LocalStorage();
  final _deviceWrites = SerializedOperationQueue<void>();

  static const String DEVICES_PREFS = "devices";
  static final Devices _instance = Devices._internal();

  factory Devices() {
    return _instance;
  }

  //reconnect to all paired primes
  Future<void> connect() async {
    if (_isConnectingPrimes) {
      kPrint("connect already in progress, skipping duplicate call");
      return;
    }

    final primes = getPrimeDevices;
    if (primes.isEmpty) {
      return;
    }
    _isConnectingPrimes = true;
    try {
      kPrint("Connecting to primes...");

      // Register native per-device channels first to avoid EventChannel listen races
      // when Dart QLConnection instances are created.
      for (final device in primes) {
        final deviceId =
            Platform.isAndroid ? device.bleId : device.peripheralId;
        if (deviceId.isEmpty) continue;
        try {
          await BluetoothChannel().prepareDevice(deviceId);
        } catch (e, stack) {
          kPrint("Failed to prepare device $deviceId: $e", stackTrace: stack);
        }
      }

      final denied = await BluetoothManager.isBluetoothDenied();
      if (denied) {
        kPrint("Bluetooth permissions denied, cannot connect to device ");
        await BluetoothManager().getPermissions();
      }
      if (await BluetoothManager.isBluetoothDenied()) {
        kPrint("Bluetooth permissions still denied, cannot connect to device ");
        return;
      }

      // wait for the bluetooth manager to initialize
      await Future.delayed(const Duration(seconds: 2));

      final connectedIds = (await BluetoothChannel().getAccessories())
          .where((d) => d.isConnected)
          .map((d) => d.peripheralId)
          .where((id) => id.isNotEmpty)
          .toSet();

      for (final device in primes) {
        final deviceId =
            Platform.isAndroid ? device.bleId : device.peripheralId;
        if (deviceId.isEmpty ||
            !identical(device, getDeviceBySerial(device.serial))) {
          continue;
        }

        try {
          final hadChannel = BluetoothChannel().hasDeviceChannel(deviceId);
          if (hadChannel && device.qlConnection().isMigratingToQlv2) continue;

          final shouldResetChannel = Platform.isAndroid &&
              hadChannel &&
              !connectedIds.contains(deviceId);

          // Create/reset Dart side channel only after native prepareDevice() has run.
          final qlConnection = BluetoothChannel().getDeviceChannel(
            deviceId,
            reset: shouldResetChannel,
          );

          // Attach exactly one decoder before (re)connection. Incoming bytes
          // must never be offered to both QL protocol versions.
          await restoreProtocolSession(device, qlConnection);

          if (connectedIds.contains(deviceId)) {
            kPrint("Device already connected: $deviceId");
            continue;
          }

          // Initiate BLE connection - events will be received by Dart.
          await BluetoothChannel().reconnect(deviceId);
        } catch (e, stack) {
          kPrint(
            "Failed to reconnect device $deviceId: $e",
            stackTrace: stack,
          );
        }
      }
    } catch (e, s) {
      debugPrintStack(
        label: "Error connecting to primes: $e",
        stackTrace: s,
      );
    } finally {
      _isConnectingPrimes = false;
    }
  }

  Future<void> _restoreQlv2Session(
    Device device,
    QLConnection connection,
  ) async {
    final identity = device.qlv2Identity;
    final peer = device.qlv2PeerBundle;
    if (identity == null || identity.isEmpty || peer == null || peer.isEmpty) {
      throw StateError(
        'Stored QL v2 device ${device.serial} is missing protocol credentials',
      );
    }
    final handler = await QLV2ProtocolHandler.create(
      transport: connection,
      identityBytes: identity,
      peerBundleBytes: peer,
      autoConnect: false,
      onOwnIdentity: (bytes) async {
        device.qlv2Identity = Uint8List.fromList(bytes);
        await storeDevices();
      },
      onPeerBundle: (bytes) async {
        device.qlv2PeerBundle = Uint8List.fromList(bytes);
        await storeDevices();
      },
    );
    connection.v2Handler = handler;
    await handler.connect();
  }

  Future<void> restoreProtocolSession(
    Device device,
    QLConnection connection,
  ) async {
    switch (device.protocol) {
      case PrimeConnectionProtocol.qlV1:
        await connection.reconnect(device);
      case PrimeConnectionProtocol.qlV2:
        await _restoreQlv2Session(device, connection);
    }
  }

  static Future<Devices> init() async {
    var singleton = Devices._instance;
    return singleton;
  }

  Devices._internal() {
    kPrint("Instance of Devices created!");
    //_clearDevices();
    restore();
  }

  Future<void> add(Device device, {Device? replacingQlv1}) =>
      _deviceWrites.enqueue(() async {
        final existingIndex =
            devices.indexWhere((d) => d.serial == device.serial);

        if (replacingQlv1 != null &&
            (existingIndex == -1 ||
                !identical(devices[existingIndex], replacingQlv1) ||
                replacingQlv1.protocol != PrimeConnectionProtocol.qlV1 ||
                device.protocol != PrimeConnectionProtocol.qlV2)) {
          throw StateError('The saved QL v1 pairing changed during re-pairing');
        }

        if (existingIndex != -1) {
          final existing = devices[existingIndex];
          device.pairedAccountIds = existing.pairedAccountIds;
          device.primeBackupEnabled ??= existing.primeBackupEnabled;
          device.primeFiatCurrency ??= existing.primeFiatCurrency;
          if (replacingQlv1 != null) {
            final updated = [...devices]..[existingIndex] = device;
            await _writeDevices(updated);
            final currentIndex = devices.indexOf(existing);
            if (currentIndex == -1) {
              throw StateError(
                  'The saved QL v1 pairing was removed during re-pairing');
            }
            devices[currentIndex] = device;
            notifyListeners();
            return;
          }
          devices[existingIndex] = device;
        } else {
          devices.add(device);
        }
        await _writeDevices(devices);
        notifyListeners();
      });

  //ignore:unused_element
  void _clearDevices() {
    _ls.prefs.remove(DEVICES_PREFS);
  }

  Future<void> storeDevices() =>
      _deviceWrites.enqueue(() => _writeDevices(devices));

  Future<void> _writeDevices(List<Device> snapshot) async {
    await _ls.prefs.setString(DEVICES_PREFS, jsonEncode(snapshot));
  }

  Future restore({bool hasExitingSetup = false}) async {
    if (!hasExitingSetup) {
      devices.clear();
    }

    if (_ls.prefs.containsKey(DEVICES_PREFS)) {
      var storedDevices = jsonDecode(_ls.prefs.getString(DEVICES_PREFS)!);
      for (var deviceData in storedDevices) {
        var newDevice = Device.fromJson(deviceData);

        bool alreadyExists = devices.any((d) => d.serial == newDevice.serial);
        if (!alreadyExists) {
          devices.add(newDevice);
        }
      }
    }
    await storeDevices();
    notifyListeners();
  }

  Future<void> renameDevice(
    Device device,
    String newName, {
    String? expectedName,
  }) async {
    newName = newName.trim();
    if (newName.isEmpty) return;
    if (device.type == DeviceType.passportPrime &&
        device.protocol == PrimeConnectionProtocol.qlV2) {
      final handler = device.qlConnection().v2Handler;
      if (handler == null) {
        throw StateError('Passport Quantum Link is inactive');
      }
      // Passport details events own the stored name, including after reconnect.
      await handler.updateDeviceName(
        expectedName: expectedName ?? device.name,
        newName: newName,
      );
      return;
    }

    if (device.name == newName) return;
    device.name = newName;
    await storeDevices();
    notifyListeners();

    if (device.type == DeviceType.passportPrime &&
        device.protocol == PrimeConnectionProtocol.qlV1) {
      try {
        await device.qlConnection().writeMessage(
              api.QuantumLinkMessage.deviceNameUpdate(
                api.DeviceNameUpdate(deviceName: newName),
              ),
            );
      } catch (e, stack) {
        kPrint("Failed to push device name update to Prime: $e",
            stackTrace: stack);
      }
    }
  }

  void markDeviceUpdated(int deviceId, String firmwareVersion) {
    for (var device in devices) {
      if (deviceId == device.type.index) {
        device.firmwareVersion = firmwareVersion;
      }
    }

    storeDevices();
    notifyListeners();
  }

  Future markPrimeUpdated(String serial, String firmwareVersion) async {
    for (var device in getPrimeDevices) {
      if (serial == device.serial) {
        device.firmwareVersion = firmwareVersion;
      }
    }

    await storeDevices();
    notifyListeners();
  }

  Future<bool> updatePrimeDetails({
    required String serial,
    required String name,
    required String firmwareVersion,
    required bool onboardingComplete,
  }) async {
    final device = getDeviceBySerial(serial);
    if (device == null || device.type != DeviceType.passportPrime) {
      return false;
    }
    name = name.trim();
    if (name.isNotEmpty) device.name = name;
    device.firmwareVersion = firmwareVersion;
    device.onboardingComplete = onboardingComplete;
    await storeDevices();
    notifyListeners();
    return true;
  }

  Future<void> reorderDevices(List<String> serials) async {
    devices.sort((a, b) {
      final ai = serials.indexOf(a.serial);
      final bi = serials.indexOf(b.serial);
      // Devices not in the order list go to the end
      if (ai == -1) return 1;
      if (bi == -1) return -1;
      return ai.compareTo(bi);
    });
    await storeDevices();
    notifyListeners();
  }

  Future deleteDevice(Device device) async {
    if (device.type == DeviceType.passportPrime) {
      final qlConnection = device.qlConnection();
      if (Platform.isIOS) {
        try {
          final accessories = await BluetoothChannel().getAccessories();
          final accessory = accessories.firstWhereOrNull(
            (accessory) => accessory.peripheralId == qlConnection.deviceId,
          );
          if (accessory != null) {
            final removed =
                await BluetoothChannel().removeAccessory(qlConnection.deviceId);
            if (removed) {
              BluetoothChannel().removeDeviceChannel(qlConnection.deviceId);
            } else {
              //user denied accessory removal, due to the iOS Bluetooth permission prompt.
              // we don't want to disconnect without removing the accessory first
              return;
            }
          }
          await qlConnection.disconnect();
        } catch (e) {
          return;
        }
      } else if (Platform.isAndroid) {
        await qlConnection.disconnect();
      }
    }
    // Delete connected accounts
    await NgAccountManager().deleteDeviceAccounts(device);

    devices.remove(device);
    await storeDevices();
    notifyListeners();
  }

  String getDeviceName(String serialNumber) {
    if (serialNumber == "envoy") {
      return S().accounts_screen_walletType_Envoy;
    }

    //TODO: for demo
    if (serialNumber == "prime" || serialNumber.isEmpty) {
      return "Passport Prime";
    }

    final device = devices.firstWhereOrNull((d) => d.serial == serialNumber);
    return device?.name ?? "";
  }

  String? getDeviceFirmwareVersion(String serialNumber) {
    return devices
            .firstWhereOrNull((d) => d.serial == serialNumber)
            ?.firmwareVersion ??
        "";
  }

  Device? getDeviceById(int deviceId) {
    return devices.firstWhereOrNull((device) => device.type.index == deviceId);
  }

  Device? getDeviceByBleId(String bleId) {
    return devices.firstWhereOrNull((device) => device.bleId == bleId);
  }

  List<Device> get getPrimeDevices {
    return devices
        .where((device) => device.type == DeviceType.passportPrime)
        .toList();
  }

  Device? getDeviceBySerial(String serialNumber) {
    return devices.firstWhereOrNull((device) => device.serial == serialNumber);
  }

  Device? getQlv1PrimeBySerial(String? serial) {
    if (serial == null || serial.isEmpty) return null;
    final device = getDeviceBySerial(serial);
    if (device?.type == DeviceType.passportPrime &&
        device?.protocol == PrimeConnectionProtocol.qlV1) {
      return device;
    }
    return null;
  }

  Future updatePrimeBackupStatus(bool isEnabled, Device targetDevice) async {
    for (var device in devices) {
      if (device.serial == targetDevice.serial &&
          device.type == DeviceType.passportPrime) {
        device.primeBackupEnabled = isEnabled;
        await storeDevices();
        notifyListeners();
        return;
      }
    }
  }

  Future updatePrimeFiatCurrency(
      String currencyCode, Device targetDevice) async {
    for (var device in devices) {
      if (device.serial == targetDevice.serial &&
          device.type == DeviceType.passportPrime) {
        device.primeFiatCurrency = currencyCode;
        await storeDevices();
        notifyListeners();
        return;
      }
    }
  }

  bool hasNonPrimeDevices() {
    return devices.any((device) => device.type != DeviceType.passportPrime);
  }

  Future<void> markPrimeOnboarded(bool onboarded, Device targetDevice) async {
    for (var device in devices) {
      if (device.type == DeviceType.passportPrime &&
          device.serial == targetDevice.serial) {
        device.onboardingComplete = onboarded;
        await storeDevices();
        notifyListeners();
        return;
      }
    }
  }

  Future<void> clearDeviceQLKeys(Device targetDevice) async {
    for (var device in devices) {
      if (device.serial == targetDevice.serial) {
        device.xid = null;
        device.senderXid = null;
        device.qlv2Identity = null;
        device.qlv2PeerBundle = null;
        await storeDevices();
        notifyListeners();
        return;
      }
    }
  }
}

class Uint8ListConverter implements JsonConverter<Uint8List?, List<dynamic>?> {
  /// Create a new instance of [Uint8ListConverter].
  const Uint8ListConverter();

  @override
  Uint8List? fromJson(List<dynamic>? json) {
    if (json == null) return null;

    try {
      final list = json.map((e) => e as int).toList();
      return Uint8List.fromList(list);
    } catch (e) {
      return null;
    }
  }

  @override
  List<int>? toJson(Uint8List? object) {
    if (object == null) return null;

    return object.toList();
  }
}

final devicesProvider = ChangeNotifierProvider<Devices>((ref) {
  return Devices();
});

// Provider that checks if any Prime device has backup enabled
final primeBackupEnabledProvider = Provider<bool>((ref) {
  final devices = ref.watch(devicesProvider).devices;

  return devices.any(
    (device) =>
        device.type == DeviceType.passportPrime &&
        device.primeBackupEnabled == true,
  );
});
