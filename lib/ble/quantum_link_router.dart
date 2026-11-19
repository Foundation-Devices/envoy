// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later
// ignore_for_file: constant_identifier_names///

import 'dart:async';

import 'package:envoy/channels/ql_connection.dart';
import 'package:envoy/util/console.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:foundation_api/foundation_api.dart' as api;

/// Handler for incoming `api.QuantumLinkMessage`.
/// Implement `canHandle` and `handle`.
abstract class PassportMessageHandler {
  final EnvoyMessageWriter messageWriter;
  PassportMessageHandler(this.messageWriter);

  /// The concrete connection used by handlers that need connection-specific
  /// state. Handlers that only write messages should use [messageWriter] so
  /// they can be tested without constructing platform channels.
  QLConnection get qlConnection => messageWriter as QLConnection;

  Future<void> handleMessage(api.QuantumLinkMessage message);

  /// Return true if this handler should receive [message].
  bool canHandle(api.QuantumLinkMessage message);

  ///
  void onDeviceStatus(api.DeviceStatus status) {}

  /// Cleanup hook invoked when the parent QLConnection is disposed.
  void dispose() {}
}

/// Writer used by handlers to send messages to the device.
/// Implementations will be on BluethManager, can be used for testing handlers
mixin EnvoyMessageWriter {
  Future<Stream<double>> writeMessageWithProgress(
    api.QuantumLinkMessage message,
  );

  Future<bool> writeMessage(api.QuantumLinkMessage message);
}

/// Routes messages to registered handlers.
/// Calls handlers in insertion order
/// and does not await their `handle` futures (fire-and-forget).
class PassportMessageRouter {
  final List<PassportMessageHandler> _qlHandlers = [];

  void registerHandler(PassportMessageHandler handler) {
    _qlHandlers.add(handler);
  }

  Future<void> dispatch(api.PassportMessage message) async {
    final qMessage = message.message;
    for (final handler in _qlHandlers) {
      if (handler.canHandle(qMessage)) {
        kPrint(
          "Handler ${handler.runtimeType} CAN handle message ${(qMessage.runtimeType)}",
        );
        try {
          //allows multiple handlers to handle same types
          unawaited(handler.handleMessage(qMessage).catchError((
            Object e,
            StackTrace stack,
          ) {
            debugPrintStack(stackTrace: stack);
            kPrint(
              "Async error handling message ${qMessage.runtimeType}: $e",
            );
          }));
        } catch (e, stack) {
          debugPrintStack(stackTrace: stack);
          kPrint("Error handling message ${message.runtimeType}: $e");
        }
        try {
          //handlers who wants to know device status
          handler.onDeviceStatus(message.status);
        } catch (e) {
          // kPrint("Error handling message ${message.runtimeType}: $e");
        }
      }
    }
  }
}
