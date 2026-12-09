// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/home/setup_overlay.dart';
import 'package:envoy/ui/onboard/prime/firmware_update/prime_fw_update_state.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showPrimeFirmwareRebootDialog(
  BuildContext context,
  WidgetRef ref,
  PrimeFirmwareHomeAction action,
) async {
  final (title, content) = switch (action) {
    PrimeFirmwareHomeAction.resumeSetup => (
        S().firmware_rebootSetup_header,
        S().firmware_rebootSetup_content,
      ),
    PrimeFirmwareHomeAction.reconnect => (
        S().device_deviceDetailsPrimeRemoved_reconnectPassport,
        S().firmware_rebootReconnect_content,
      ),
  };
  final scan = await showEnvoyPopUp(
    context,
    content,
    S().receive_tx_list_scan,
    (dialogContext) => Navigator.pop(dialogContext, true),
    title: title,
    customWidget: Container(),
    icon: EnvoyIcons.info,
  );

  if (context.mounted && scan == true) scanForDevice(context, ref);
}
