// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:envoy/ble/ql_handlers.dart';
import 'package:envoy/ble/qlv2/protocol_handler.dart';
import 'package:envoy/ble/quantum_link_router.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/channels/ble_status.dart';
import 'package:envoy/channels/bluetooth_channel.dart';
import 'package:envoy/channels/serialized_operation_queue.dart';
import 'package:envoy/ui/widgets/envoy_step_item.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/console.dart';
import 'package:envoy/util/list_utils.dart';
import 'package:envoy/util/stream_replay_cache.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:foundation_api/foundation_api.dart' as api;

/// QLConnection clas Handles BLE physical connection and quantum link message encoding/decoding
/// Manages Bluetooth communication for a specific BLE device.
/// Each device has its own channels for communication.
///
/// Channel naming convention:
/// - Method channel: envoy/bluetooth/{deviceId}
/// - Read channel: envoy/ble/read/{deviceId}
/// - Write channel: envoy/ble/write/{deviceId}
/// - Connection stream: envoy/bluetooth/connection/stream/{deviceId}
/// - Write progress stream: envoy/ble/write/progress/{deviceId}
///
/// QLConnection will support both v2 and v1 protocol
///
class QLConnection with EnvoyMessageWriter implements QLBleTransport {
  // Threshold for considering the QL connection active based on last heartbeat, in seconds
  // Prime sends heartbeat every 6 seconds. Give the app enough slack to avoid
  // flapping while it is doing work like firmware checks or queued writes.
  static const int _heartbeatActiveThreshold = 15;
  static const Duration _heartbeatCheckInterval = Duration(seconds: 1);
  static const Duration _autoReconnectInterval = Duration(seconds: 3);
  static const Duration _pairingResponseTimeout = Duration(seconds: 2);

  //Mac address on android, Device UUID on iOS
  @override
  final String deviceId;

  // Device-specific method channel for BLE operations
  late final MethodChannel _methodChannel;

  // Device-specific write progress channel
  late final EventChannel _writeProgressChannel;
  late final QLHandlers _qlHandlers;

  // Device-specific binary message channel for BLE data (incoming data from device)
  late final BasicMessageChannel<ByteData> _bleReadChannel;

  // Device-specific binary message channel for BLE writes (outgoing data to device)
  late final BasicMessageChannel<ByteData> _bleWriteChannel;

  // Device-specific event channel for BLE connection state events
  late final EventChannel _connectionEventChannel;

  var _lastDeviceStatus = DeviceStatus(connected: false);

  @override
  DeviceStatus get lastDeviceStatus => _lastDeviceStatus;

  final _readController = StreamController<Uint8List>.broadcast();
  final _qlActiveController = StreamController<bool>.broadcast();

  Stream<Uint8List> get dataStream => _readController.stream;

  Stream<bool> get qlActiveStream => _qlActiveController.stream.replayLatest(
        _lastQLActive,
      );

  StreamSubscription? _deviceStatusSubscription;
  StreamSubscription<Uint8List>? _dataSubscription;
  StreamSubscription<bool>? _qlv2ActiveSubscription;
  Timer? _qlActivityMonitorTimer;
  Timer? _autoReconnectTimer;
  Timer? _postTransferLivenessTimer;
  Timer? _pairingRetryTimer;

  late final Stream<DeviceStatus> _deviceStatusStream;
  late final Stream<WriteProgress> _writeProgressStream;

  api.EnvoyMasterDechunker? _decoder;
  api.EnvoyAridCache? _aridCache;

  //identity associated with this device
  api.QuantumLinkIdentity? _qlIdentity;
  api.XidDocument? _recipientXid;

  QLV2ProtocolHandler? _v2Handler;
  final _v2HandlerChanges =
      StreamController<QLV2ProtocolHandler?>.broadcast(sync: true);

  QLV2ProtocolHandler? get v2Handler => _v2Handler;
  Stream<QLV2ProtocolHandler?> get v2HandlerChanges => _v2HandlerChanges.stream;

  set v2Handler(QLV2ProtocolHandler? handler) {
    if (identical(_v2Handler, handler)) return;
    unawaited(_qlv2ActiveSubscription?.cancel());
    _qlv2ActiveSubscription = null;
    _v2Handler?.dispose();
    _v2Handler = handler;
    if (handler != null) {
      _cancelPairingRetry();
      _qlv2ActiveSubscription = handler.activeStream.listen((_) {
        _emitQLActiveIfChanged();
      });
    }
    _emitQLActiveIfChanged();
    if (!_v2HandlerChanges.isClosed) _v2HandlerChanges.add(handler);
  }

  api.XidDocument? get recipientXid => _recipientXid;

  api.QuantumLinkIdentity? get senderXid => _qlIdentity;

  /// Replay stream for device status with latest value caching.
  /// New subscribers immediately receive the last known status.
  @override
  Stream<DeviceStatus> get deviceStatusStream =>
      _deviceStatusStream.replayLatest(_lastDeviceStatus);

  bool _sendingExRate = false;
  bool _lastQLActive = false;
  bool _awaitingHeartbeatAfterConnect = false;
  bool _autoReconnectInFlight = false;
  bool _intentionalDisconnectPending = false;
  bool _pairingRetryInFlight = false;
  int _pairingGeneration = 0;

  bool _firmwareTransferInProgress = false;
  bool _migratingToQlv2 = false;

  bool get isMigratingToQlv2 => _migratingToQlv2;

  Future<void> beginQlv2Migration() async {
    if (_migratingToQlv2 ||
        _v2Handler != null ||
        _firmwareTransferInProgress ||
        _readController.isClosed) {
      throw StateError('Prime is busy');
    }
    _migratingToQlv2 = true;
    _cancelPairingRetry();
    _stopAutoReconnect();
    _postTransferLivenessTimer?.cancel();
    qlHandler.heartbeatHandler.lastHeartbeat = null;
    _emitQLActiveIfChanged();
    _writeQueue.completePending(false);
    await _writeQueue.drained;
  }

  void endQlv2Migration() {
    _migratingToQlv2 = false;
    if (_readController.isClosed) return;
    _emitQLActiveIfChanged();
    if (!_lastDeviceStatus.connected && getDevice() != null) {
      _startAutoReconnect();
    }
  }

  /// Serial number of the connected Prime device, set synchronously when the
  /// pairing response is received (before the async [getDevice] lookup works).
  String? primeSerial;

  Stream<DeviceStatus> get connectionEvents =>
      deviceStatusStream.where((status) => status.isConnectionEvent);

  QLConnection(this.deviceId) {
    _initChannels();
  }

  void _initChannels() {
    kPrint('Initializing channels for device $deviceId');
    // Initialize device-specific channels with deviceId suffix
    _methodChannel = MethodChannel('envoy/bluetooth/$deviceId');

    _writeProgressChannel = EventChannel('envoy/ble/write/progress/$deviceId');

    _bleReadChannel = BasicMessageChannel(
      'envoy/ble/read/$deviceId',
      const BinaryCodec(),
    );

    _bleWriteChannel = BasicMessageChannel(
      'envoy/ble/write/$deviceId',
      const BinaryCodec(),
    );

    _connectionEventChannel = EventChannel(
      'envoy/bluetooth/connection/stream/$deviceId',
    );

    // Setup read channel message handler
    _bleReadChannel.setMessageHandler((ByteData? message) async {
      if (message != null) {
        final data = message.buffer.asUint8List();
        _readController.add(data);
      }
      return ByteData(0);
    });

    // Setup device status stream
    _deviceStatusStream = _connectionEventChannel.receiveBroadcastStream().map((
      dynamic event,
    ) {
      if (event is Map<dynamic, dynamic>) {
        return DeviceStatus.fromMap(event);
      } else {
        return DeviceStatus(connected: false);
      }
    });

    // Setup write progress stream
    _writeProgressStream = _writeProgressChannel.receiveBroadcastStream().map((
      dynamic event,
    ) {
      if (event is Map<dynamic, dynamic>) {
        return WriteProgress.fromMap(event);
      } else {
        return WriteProgress(
          progress: 0.0,
          id: "",
          totalBytes: 0,
          bytesProcessed: 0,
        );
      }
    }).asBroadcastStream();

    _qlHandlers = QLHandlers(this);
    _startQLActivityMonitoring();

    // Listen to device status updates
    _deviceStatusSubscription = _deviceStatusStream.listen((
      DeviceStatus event,
    ) {
      _lastDeviceStatus = event;
      switch (event.type) {
        case BluetoothConnectionEventType.connectionAttempt:
          _intentionalDisconnectPending = false;
          _autoReconnectInFlight = true;
        case BluetoothConnectionEventType.deviceConnected:
          _intentionalDisconnectPending = false;
          // after this BLE connect event.
          _stopAutoReconnect();
          _awaitingHeartbeatAfterConnect = true;
        case BluetoothConnectionEventType.deviceDisconnected:
          _cancelPairingRetry();
          final shouldAutoReconnect = !_intentionalDisconnectPending;
          _intentionalDisconnectPending = false;
          _autoReconnectInFlight = false;
          _awaitingHeartbeatAfterConnect = false;
          qlHandler.heartbeatHandler.lastHeartbeat = null;
          qlHandler.bleAccountHandler.resetSendingState();
          _sendingExRate = false;
          _abortFirmwareTransferOnDisconnect();
          _v2Handler?.markTransportDisconnected();
          _emitQLActiveIfChanged();
          if (shouldAutoReconnect) {
            _startAutoReconnect();
          } else {
            _stopAutoReconnect();
          }
        case BluetoothConnectionEventType.connectionError:
          _cancelPairingRetry();
          _autoReconnectInFlight = false;
          _abortFirmwareTransferOnDisconnect();
        default:
      }
      kPrint(
        "[$deviceId] BLE Connection Event: connected=${event.connected}, bonded=${event.bonded}",
      );
    });

    _dataSubscription = dataStream.listen((data) {
      final handler = _v2Handler;
      if (handler != null) {
        unawaited(handler.handleBleData(data));
      } else if (!_migratingToQlv2) {
        unawaited(_handleData(data));
      }
    });
  }

  QLHandlers get qlHandler => _qlHandlers;

  Future _handleData(Uint8List data) async {
    // Don't auto-generate identity here - it should be set via pair() or reconnect()
    if (_qlIdentity == null || _recipientXid == null) {
      kPrint("[$deviceId] Identity not set yet, skipping data handling");
      return;
    }
    // debugIdentities(
    //   message: "_handleData to device...",
    //   identity: _qlIdentity!,
    //   recipient: _recipientXid!,
    // );
    final message = await _decode(data, _qlIdentity!);
    if (message != null && !_migratingToQlv2 && _v2Handler == null) {
      if (message.message is api.QuantumLinkMessage_PairingResponse) {
        _cancelPairingRetry();
      }
      _qlHandlers.dispatch(message);
    }
  }

  /// Get the current device status
  Future<DeviceStatus> getCurrentDeviceStatus() async {
    try {
      final result = await _methodChannel.invokeMethod<Map<dynamic, dynamic>>(
        'getCurrentDeviceStatus',
      );

      if (result != null) {
        return DeviceStatus.fromMap(result);
      } else {
        return DeviceStatus(connected: false);
      }
    } catch (e, stack) {
      debugPrintStack(
        label: "[$deviceId] Error getting current device status: $e",
        stackTrace: stack,
      );
      return DeviceStatus(connected: false);
    }
  }

  // send exchange rate history on ble connect.
  void onQLConnected() async {
    kPrint("[$deviceId] onQLConnected ");
    if (_v2Handler != null) return;
    if (getDevice()?.onboardingComplete == true && !_sendingExRate) {
      try {
        _sendingExRate = true;
        await qlHandler.bleAccountHandler.sendExchangeRateHistory();
        await Future.delayed(const Duration(seconds: 1));
        await qlHandler.bleAccountHandler.sendExchangeRate();
      } finally {
        _sendingExRate = false;
      }
    }
  }

  /// Check if the device is connected
  Future<bool> isConnected() async {
    try {
      final result = await _methodChannel.invokeMethod<bool>('isConnected');
      return result ?? false;
    } catch (e) {
      debugPrint("[$deviceId] Error checking connection: $e");
      return false;
    }
  }

  bool isQLActive() {
    if (_migratingToQlv2) return false;
    final handler = _v2Handler;
    if (handler != null) return handler.isActive;
    final lastHeartbeat = qlHandler.heartbeatHandler.lastHeartbeat;
    if (lastHeartbeat == null) {
      return false;
    }
    return DateTime.now().difference(lastHeartbeat).inSeconds <=
        _heartbeatActiveThreshold;
  }

  /// Called by HeartbeatHandler when a heartbeat is received.
  void onHeartbeatReceived() {
    final wasQLActive = _lastQLActive;
    _emitQLActiveIfChanged();

    if (_awaitingHeartbeatAfterConnect) {
      _awaitingHeartbeatAfterConnect = false;
      onQLConnected();
    } else if (!wasQLActive && _lastQLActive) {
      onQLConnected();
    }
  }

  void _startQLActivityMonitoring() {
    _emitQLActiveIfChanged();
    _qlActivityMonitorTimer = Timer.periodic(_heartbeatCheckInterval, (_) {
      _emitQLActiveIfChanged();
    });
  }

  void _emitQLActiveIfChanged() {
    _emitQLActive(isQLActive());
  }

  void _emitQLActive(bool isActive) {
    final wasActive = _lastQLActive;
    if (wasActive == isActive) {
      return;
    }
    _lastQLActive = isActive;
    _qlActiveController.add(isActive);

    if (_v2Handler == null && !_migratingToQlv2 && wasActive && !isActive) {
      unawaited(_reconnectAfterQLStall());
    }
  }

  /// Toggled by the firmware update handler while a firmware fetch or chunk
  /// transfer is active so the heartbeat-stall watchdog does not reconnect
  /// during the exchange.
  void setFirmwareTransferInProgress(bool inProgress) {
    _firmwareTransferInProgress = inProgress;
    _postTransferLivenessTimer?.cancel();
    if (!inProgress && _v2Handler == null) {
      _postTransferLivenessTimer = Timer(
        const Duration(seconds: _heartbeatActiveThreshold),
        () {
          if (!_firmwareTransferInProgress && !isQLActive()) {
            unawaited(_reconnectAfterQLStall());
          }
        },
      );
    }
  }

  void _abortFirmwareTransferOnDisconnect() {
    if (!_firmwareTransferInProgress) {
      return;
    }
    _firmwareTransferInProgress = false;
    _postTransferLivenessTimer?.cancel();
    qlHandler.fwUpdateHandler.pauseFirmwareTransferForDisconnect();
  }

  Future<void> _reconnectAfterQLStall() async {
    if (_v2Handler != null || _migratingToQlv2) {
      return;
    }
    if (_autoReconnectInFlight) {
      return;
    }

    if (_firmwareTransferInProgress) {
      return;
    }

    final device = getDevice();
    if (device == null) {
      kPrint(
          "[$deviceId] Skipping QL stall reconnect, paired device not found");
      return;
    }

    _autoReconnectInFlight = true;
    var nativeReconnectStarted = false;
    try {
      if (await isConnected() &&
          !_firmwareTransferInProgress &&
          !_migratingToQlv2) {
        kPrint(
          "[$deviceId] QL heartbeat stalled while BLE is connected; forcing BLE reconnect",
        );
        await reconnect(device);
        if (_qlIdentity == null || _recipientXid == null || _migratingToQlv2) {
          return;
        }
        await BluetoothChannel().reconnect(deviceId);
        nativeReconnectStarted = true;
      }
    } catch (e, stack) {
      _autoReconnectInFlight = false;
      debugPrintStack(
        label: "[$deviceId] QL stall reconnect failed: $e",
        stackTrace: stack,
      );
    } finally {
      if (!nativeReconnectStarted) {
        _autoReconnectInFlight = false;
      }
    }
  }

  void resetQLStatus() {
    _qlActiveController.add(false);
    _lastQLActive = false;
    _qlActivityMonitorTimer?.cancel();
    _startQLActivityMonitoring();
  }

  void _startAutoReconnect() {
    if (_autoReconnectTimer?.isActive ?? false) {
      return;
    }

    if (getDevice() == null &&
        _v2Handler == null &&
        (_qlIdentity == null || _recipientXid == null)) {
      kPrint("[$deviceId] Skipping auto-reconnect, QL identity not found");
      return;
    }

    kPrint("[$deviceId] Starting BLE auto-reconnect");
    _autoReconnectTimer = Timer.periodic(_autoReconnectInterval, (_) {
      unawaited(_autoReconnect());
    });
  }

  Future<void> _autoReconnect() async {
    if (_autoReconnectInFlight ||
        (_migratingToQlv2 && _v2Handler == null) ||
        _lastDeviceStatus.connected ||
        _lastDeviceStatus.type ==
            BluetoothConnectionEventType.connectionAttempt) {
      return;
    }

    final device = getDevice();
    if (device == null &&
        _v2Handler == null &&
        (_qlIdentity == null || _recipientXid == null)) {
      kPrint("[$deviceId] Skipping auto-reconnect, QL identity not found");
      return;
    }

    _autoReconnectInFlight = true;
    var nativeReconnectStarted = false;
    try {
      kPrint("[$deviceId] Auto-reconnecting BLE");
      if (!_migratingToQlv2 &&
          device != null &&
          device.protocol == PrimeConnectionProtocol.qlV1) {
        await reconnect(device);
      }
      if (_migratingToQlv2 && _v2Handler == null) return;
      if (_v2Handler == null &&
          (_qlIdentity == null || _recipientXid == null)) {
        return;
      }
      await BluetoothChannel().reconnect(deviceId);
      nativeReconnectStarted = true;
    } catch (e, stack) {
      _autoReconnectInFlight = false;
      debugPrintStack(
        label: "[$deviceId] Auto-reconnect failed: $e",
        stackTrace: stack,
      );
    } finally {
      if (!nativeReconnectStarted) {
        _autoReconnectInFlight = false;
      }
    }
  }

  void _stopAutoReconnect() {
    _autoReconnectTimer?.cancel();
    _autoReconnectTimer = null;
    _autoReconnectInFlight = false;
  }

  /// Write all data chunks to this BLE device.
  /// Returns true if successful, false otherwise.
  Future<bool> writeAll(List<Uint8List> data) async {
    if (!Platform.isIOS && !Platform.isAndroid) {
      throw Exception("BLE write is only supported on iOS and Android");
    }

    try {
      // Concatenate all chunks into single binary data
      var totalLength = 0;
      for (final chunk in data) {
        totalLength += chunk.length;
      }

      final combinedData = Uint8List(totalLength);
      var offset = 0;
      for (final chunk in data) {
        combinedData.setRange(offset, offset + chunk.length, chunk);
        offset += chunk.length;
      }

      // Send binary data through write channel
      final result = await _bleWriteChannel.send(
        ByteData.sublistView(combinedData),
      );

      if (result != null && result.lengthInBytes > 0) {
        final successByte = result.getUint8(0);
        final success = successByte == 1;
        if (!success) {
          kPrint("[$deviceId] BLE binary write result: success=$successByte");
        }
        return success;
      }

      return false;
    } catch (e, stack) {
      debugPrintStack(
        label: "[$deviceId] Error writing binary data over BLE: $e",
        stackTrace: stack,
      );
      return false;
    }
  }

  /// Initiate bonding with this device (Android only)
  Future<bool> bond() async {
    try {
      final result = await _methodChannel.invokeMethod<bool>('bond');
      return result ?? false;
    } catch (e) {
      debugPrint("[$deviceId] Error bonding: $e");
      return false;
    }
  }

  /// Disconnect from this device
  Future<void> disconnect() async {
    _intentionalDisconnectPending = true;
    _stopAutoReconnect();
    try {
      await _methodChannel.invokeMethod("disconnect");
      kPrint("[$deviceId] Disconnected");
    } catch (e) {
      _intentionalDisconnectPending = false;
      debugPrint("[$deviceId] Error disconnecting: $e");
    }
  }

  /// Get write progress stream for this device
  Stream<WriteProgress> writeProgressStream() {
    return _writeProgressStream;
  }

  /// Get write progress for a specific transfer ID
  Stream<WriteProgress> getWriteProgress(String id) {
    kPrint("[$deviceId] Getting write progress for id: $id");
    return _writeProgressStream
        .where((progress) => progress.id == id)
        .asBroadcastStream();
  }

  /// Send large data by writing to file and passing path to native platform
  Future<bool> transmitFromFile(String path) async {
    try {
      await _methodChannel.invokeMethod("transmitFromFile", {"path": path});
      return true;
    } catch (e, stack) {
      debugPrintStack(
        label: "[$deviceId] Error sending large data: $e",
        stackTrace: stack,
      );
      return false;
    }
  }

  /// Cancel ongoing transfer for this device
  Future<bool> cancelTransfer() async {
    try {
      final result = await _methodChannel.invokeMethod<Map>("cancelTransfer");
      return result?["cancelled"] ?? false;
    } catch (e, stack) {
      debugPrintStack(
        label: "[$deviceId] Error cancelling transfer: $e",
        stackTrace: stack,
      );
      return false;
    }
  }

  /// Request high BLE connection priority (Android only, no-op on iOS)
  Future<bool> requestHighConnectionPriority() async {
    if (!Platform.isAndroid) return false;
    try {
      final result =
          await _methodChannel.invokeMethod<bool>('requestHighPriority');
      return result ?? false;
    } catch (e) {
      debugPrint("[$deviceId] Error requesting high connection priority: $e");
      return false;
    }
  }

  /// Request balanced BLE connection priority (Android only, no-op on iOS)
  Future<bool> requestBalancedConnectionPriority() async {
    if (!Platform.isAndroid) return false;
    try {
      final result =
          await _methodChannel.invokeMethod<bool>('requestBalancedPriority');
      return result ?? false;
    } catch (e) {
      debugPrint(
          "[$deviceId] Error requesting balanced connection priority: $e");
      return false;
    }
  }

  /// Get the connected peripheral ID (MAC address/ Device UUID on ios)
  Future<String?> getConnectedPeripheralId() async {
    try {
      return await _methodChannel.invokeMethod<String>(
        'getConnectedPeripheralId',
      );
    } catch (e) {
      debugPrint("[$deviceId] Error getting peripheral ID: $e");
      return null;
    }
  }

  Future<api.PassportMessage?> _decode(
    Uint8List bleData,
    api.QuantumLinkIdentity identity,
  ) async {
    _decoder ??= await api.getDecoder();
    _aridCache ??= await api.getAridCache();

    api.DecoderStatus decoderStatus = await api.decode(
      data: bleData.toList(),
      decoder: _decoder!,
      quantumLinkIdentity: identity,
      aridCache: _aridCache!,
    );
    if (decoderStatus.payload != null) {
      return decoderStatus.payload;
    } else {
      return null;
    }
  }

  @override
  Future<bool> writeBleChunk(Uint8List data) {
    return _writeQueue.enqueue(
      () async {
        if (_readController.isClosed) return false;
        return writeAll([data]);
      },
      timeout: const Duration(seconds: 10),
      onTimeout: () => _handleWriteTimeout("QL v2 chunk"),
    );
  }

  @override
  Future<bool> isBleConnected() => isConnected();

  @override
  Future<void> reconnectBle() => BluetoothChannel().reconnect(deviceId);

  @override
  Future<bool> requestHighBlePriority() => requestHighConnectionPriority();

  @override
  Future<bool> requestBalancedBlePriority() =>
      requestBalancedConnectionPriority();

  @override
  Future<bool> writeMessage(api.QuantumLinkMessage message) async {
    if (_migratingToQlv2) return false;
    if (_v2Handler != null) {
      throw StateError(
        'Cannot send a QL v1 message through an active QL v2 session',
      );
    }
    return _writeQueue.enqueue(
      () async {
        if (_readController.isClosed || _migratingToQlv2) return false;
        final data = await encodeMessage(message: message);
        if (_readController.isClosed || _migratingToQlv2) return false;
        kPrint("Encoded message! Size: ${data.length}");
        if (Platform.isIOS || Platform.isAndroid) {
          final success = await writeAll(data);
          if (!success) {
            kPrint(
              "[$deviceId] BLE write failed for message type: ${message.runtimeType}",
            );
          }
          return success;
        } else {
          throw UnimplementedError(
            "Bluetooth write not implemented for this platform",
          );
        }
      },
      timeout: const Duration(seconds: 10),
      onTimeout: () =>
          _handleWriteTimeout("message of type ${message.runtimeType}"),
    );
  }

  Future<bool> _handleWriteTimeout(String operation) async {
    unawaited(
      EnvoyReport().log(
        "QLConnection",
        "Timeout writing $operation to device $deviceId",
      ),
    );
    kPrint("[$deviceId] Timeout writing $operation");
    if (!_readController.isClosed) {
      _abortFirmwareTransferOnDisconnect();
    }
    _writeQueue.completePending(false);
    try {
      await _methodChannel
          .invokeMethod<void>('resetAfterWriteTimeout')
          .timeout(const Duration(seconds: 2));
    } catch (e, stack) {
      debugPrintStack(
        label: "[$deviceId] Failed to reset BLE after write timeout: $e",
        stackTrace: stack,
      );
    }
    _writeQueue.completePending(false);
    return false;
  }

  @override
  Future<Stream<double>> writeMessageWithProgress(
    api.QuantumLinkMessage message,
  ) async {
    await writeMessage(message);
    return Stream.empty();
  }

  final SerializedOperationQueue<bool> _writeQueue =
      SerializedOperationQueue<bool>();

  Future<List<Uint8List>> encodeMessage({
    required api.QuantumLinkMessage message,
  }) async {
    final DateTime dateTime = DateTime.now();
    if (_recipientXid == null) {
      throw Exception(
        "Recipient XID not set for encoding message for device $deviceId",
      );
    }
    if (_qlIdentity == null) {
      throw Exception(
        "Sender XID not set for encoding message for device $deviceId",
      );
    }
    final timestampSeconds = (dateTime.millisecondsSinceEpoch ~/ 1000);

    api.EnvoyMessage envoyMessage = api.EnvoyMessage(
      message: message,
      timestamp: timestampSeconds,
    );

    kPrint("Encoding message type: ${message.runtimeType}");
    return await api.encode(
      message: envoyMessage,
      sender: _qlIdentity!,
      recipient: _recipientXid!,
    );
  }

  /// Dispose of stream subscriptions and cleanup
  void dispose() {
    _firmwareTransferInProgress = false;
    _writeQueue.completePending(false);
    _cancelPairingRetry();
    _deviceStatusSubscription?.cancel();
    _dataSubscription?.cancel();
    _qlv2ActiveSubscription?.cancel();
    _v2Handler?.dispose();
    _v2Handler = null;
    unawaited(_v2HandlerChanges.close());
    _qlActivityMonitorTimer?.cancel();
    _autoReconnectTimer?.cancel();
    _postTransferLivenessTimer?.cancel();
    _qlHandlers.dispose();
    _readController.close();
    _qlActiveController.close();
    _bleReadChannel.setMessageHandler(null);
    kPrint("[$deviceId] QLConnection disposed");
  }

  Future<bool> pair(api.XidDocument payload) async {
    _cancelPairingRetry();
    final pairingGeneration = _pairingGeneration;
    final identity = _qlIdentity ?? await api.generateQlIdentity();
    if (pairingGeneration != _pairingGeneration) {
      return false;
    }
    _qlIdentity ??= identity;
    _recipientXid = payload;
    debugIdentities(
      message: "Pairing to device...",
      identity: _qlIdentity!,
      recipient: _recipientXid!,
    );
    //
    //reset onboarding state
    try {
      qlHandler.bleOnboardHandler.reset();
      qlHandler.bleOnboardHandler.updateBlePairState(
        "Connecting to Prime",
        EnvoyStepState.LOADING,
      );
    } catch (e) {
      kPrint("Error resetting onboard handler during pairing: $e");
    }

    final success = await _sendOnboardingPairingRequest(pairingGeneration);
    if (success &&
        pairingGeneration == _pairingGeneration &&
        !qlHandler.bleOnboardHandler.pairingDone) {
      _pairingRetryTimer = Timer(_pairingResponseTimeout, () {
        _pairingRetryTimer = null;
        if (pairingGeneration != _pairingGeneration ||
            qlHandler.bleOnboardHandler.pairingDone) {
          return;
        }
        _retryOnboardingPairingRequest(pairingGeneration);
      });
    }
    return success;
  }

  Future<bool> _sendOnboardingPairingRequest(
    int pairingGeneration,
  ) async {
    final identity = _qlIdentity;
    if (pairingGeneration != _pairingGeneration ||
        identity == null ||
        _recipientXid == null) {
      return false;
    }

    final xid = await api.serializeXid(quantumLinkIdentity: identity);

    final deviceName = await BluetoothChannel().getDeviceName();

    if (pairingGeneration != _pairingGeneration) {
      return false;
    }

    final success = await writeMessage(
      api.QuantumLinkMessage.pairingRequest(
        api.PairingRequest(xidDocument: xid, deviceName: deviceName),
      ),
    );
    kPrint("Pairing... success ?  $success");
    return success;
  }

  void _retryOnboardingPairingRequest(int pairingGeneration) {
    if (_pairingRetryInFlight ||
        pairingGeneration != _pairingGeneration ||
        qlHandler.bleOnboardHandler.pairingDone) {
      return;
    }

    _pairingRetryInFlight = true;
    final timeoutSeconds = _pairingResponseTimeout.inSeconds;
    kPrint(
      "[$deviceId] No PairingResponse after $timeoutSeconds seconds; retrying PairingRequest",
    );
    unawaited(
      EnvoyReport().log(
        "QLPairing",
        "No PairingResponse after $timeoutSeconds seconds; retrying PairingRequest for device=$deviceId",
      ),
    );
    unawaited(() async {
      try {
        final success = await _sendOnboardingPairingRequest(
          pairingGeneration,
        );
        await EnvoyReport().log(
          "QLPairing",
          "PairingRequest retry completed after $timeoutSeconds seconds; success=$success device=$deviceId",
        );
      } catch (e, stack) {
        await EnvoyReport().log(
          "QLPairing",
          "PairingRequest retry failed for $deviceId: $e",
          stackTrace: stack,
        );
      } finally {
        if (pairingGeneration == _pairingGeneration) {
          _pairingRetryInFlight = false;
        }
      }
    }());
  }

  void _cancelPairingRetry() {
    _pairingGeneration++;
    _pairingRetryTimer?.cancel();
    _pairingRetryTimer = null;
    _pairingRetryInFlight = false;
  }

  /// Set up the QuantumLink identity for an existing connection.
  /// The actual BLE connection is handled by BluetoothChannel.reconnect().
  Future<void> reconnect(Device device) async {
    if (_migratingToQlv2 || device.protocol != PrimeConnectionProtocol.qlV1) {
      return;
    }
    _qlIdentity = await device.getQlIdentity();
    _recipientXid = await device.getXidDocument();

    if (_qlIdentity == null || _recipientXid == null) {
      kPrint("[$deviceId] Warning: Could not load XIDs for reconnect");
      return;
    }

    debugIdentities(
      message: "[$deviceId] reconnect",
      identity: _qlIdentity!,
      recipient: _recipientXid!,
    );
    kPrint("[$deviceId] QL identity set up for reconnect");
  }

  Device? getDevice() {
    final device = Devices().getPrimeDevices.firstWhereOrNull(
          (d) => d.bleId == deviceId || d.peripheralId == deviceId,
        );
    return device;
  }

  static void debugIdentities({
    String message = "",
    required api.QuantumLinkIdentity identity,
    required api.XidDocument recipient,
  }) async {
    final serialXidSerial = await api.serializeQlIdentity(
      quantumLinkIdentity: identity,
    );
    final recipientSerial = await api.serializeXidDocument(
      xidDocument: recipient,
    );
    kPrint(
      "\n\n$message DebugIdentities serializeXidDocument: ${sha256.convert(recipientSerial).toString()}",
    );
    kPrint(
      "$message DebugIdentities quantumLinkIdentity: ${sha256.convert(serialXidSerial).toString()}\n\n",
    );
  }

  Future<bool> encodeToFile({
    required Uint8List message,
    required String filePath,
    required int chunkSize,
  }) async {
    final DateTime dateTime = DateTime.now();
    if (_recipientXid == null) {
      throw Exception(
        "Recipient XID not set for encoding message for device $deviceId",
      );
    }
    if (_qlIdentity == null) {
      throw Exception(
        "Sender XID not set for encoding message for device $deviceId",
      );
    }
    final timestampSeconds = (dateTime.millisecondsSinceEpoch ~/ 1000);
    kPrint("Encoding Message timestamp: $timestampSeconds");
    //
    // List<api.EnvoyMessage> envoyMessages = messages.map((message) =>
    //     api.EnvoyMessage(message: message, timestamp: timestampSeconds)).toList();
    // kPrint("Encoded Message $timestampSeconds");
    kPrint("Encoding magic backup file");
    return await api.encodeToMagicBackupFile(
      payload: message,
      sender: _qlIdentity!,
      recipient: _recipientXid!,
      path: filePath,
      chunkSize: BigInt.from(chunkSize),
      timestamp: timestampSeconds,
    );
  }

  static void debugIdentitiesQuantumLinkIdentity({
    String message = "",
    required api.QuantumLinkIdentity identity,
  }) async {
    final serialXidSerial = await api.serializeQlIdentity(
      quantumLinkIdentity: identity,
    );
    kPrint(
      "$message debugIdentities QuantumLinkIdentity : ${sha256.convert(serialXidSerial).toString()}\n\n",
    );
  }

  static void debugIdentitiesXidDocument({
    String message = "",
    required api.XidDocument recipient,
  }) async {
    final recipientSerial = await api.serializeXidDocument(
      xidDocument: recipient,
    );
    kPrint(
      "\n\n$message debugIdentities XidDocument: ${sha256.convert(recipientSerial).toString()}",
    );
  }
}
