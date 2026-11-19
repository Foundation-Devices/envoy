// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/business/uniform_resource.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/widgets/toast/envoy_toast.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/new_envoy_color.dart';

class UnableToDecodeException implements Exception {
  @override
  toString() => S().camera_toast_couldntDecodeUr;
}

abstract class ScannerDecoder {
  Function(double progress)? _progressCallBack;
  UniformResourceReader _urDecoder = UniformResourceReader();
  bool _processing = false;
  String _lastLoggedFailedCode = "";

  ScannerDecoder();

  void onProgressUpdates(Function(double progress) progressCallBack) {
    _progressCallBack = progressCallBack;
  }

  UniformResourceReader get urDecoder => _urDecoder;

  double get progress => _urDecoder.urDecoder.progress;

  Function(double progress)? get progressCallBack => _progressCallBack;

  Future<void> onDetectBarCode(Barcode barCode);

  Object? processUr(Barcode barCode) {
    if (_urDecoder.decoded == null && !_processing) {
      _processing = true;
      try {
        _urDecoder.receive(barCode.code?.toLowerCase() ?? "");
        progressCallBack?.call(_urDecoder.urDecoder.progress);
      } catch (e, stack) {
        final code = barCode.code ?? "";
        if (code != _lastLoggedFailedCode) {
          _lastLoggedFailedCode = code;
          final colon = code.indexOf(":");
          final slash = code.indexOf("/");
          final urType = (colon >= 0 && slash > colon + 1)
              ? code.substring(colon + 1, slash)
              : "?";
          EnvoyReport().log(
            "ScannerDecoder",
            "UR receive() failed | ur_type=$urType "
                "progress=${_urDecoder.urDecoder.progress.toStringAsFixed(2)} "
                "code_len=${code.length} cause=${e.runtimeType}: $e",
            stackTrace: stack,
          );
        }
        _clearUrState(); // clear bad partial state so next scan can work
        throw UnableToDecodeException();
      } finally {
        _processing = false;
      }
    }
    return urDecoder.decoded;
  }

  void _clearUrState() {
    _processing = false;
    _urDecoder = UniformResourceReader();
  }

  void reset() {
    _clearUrState();
    _lastLoggedFailedCode = "";
  }

  /// Allow subclasses to handle decoding errors in their own way
  void onDecodeError(
    BuildContext context,
    Exception e, {
    VoidCallback? onRetry,
    VoidCallback? onCancel,
  }) {
    // Default behavior: show EnvoyToast and reset scanning when retry is tapped
    EnvoyToast(
      replaceExisting: true,
      message: e.toString(),
      actionButtonText: S().component_retry,
      isDismissible: false,
      onActionTap: () {
        EnvoyToast.dismissPreviousToasts(context);
        if (onRetry != null) onRetry();
      },
      icon: EnvoyIcon(
        EnvoyIcons.alert,
        color: NewEnvoyColor.contentNotice,
        size: EnvoyIconSize.small,
      ),
    ).show(context);
  }
}
