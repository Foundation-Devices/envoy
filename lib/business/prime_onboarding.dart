// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:envoy/business/devices.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/business/updates_manager.dart';
import 'package:envoy/ui/routes/routes.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/envoy_storage.dart';

typedef FinishPrimeOnboarding = Future<void> Function(String firmwareVersion);

/// Envoy's side of a Passport Prime that finished onboarding over QL v2: the
/// flag the router checks and the silent wallet before the caller moves on,
/// its Magic Backup and the firmware check in the background. Never throws:
/// a failure is logged and onboarding still completes.
Future<void> finishPrimeOnboarding(String firmwareVersion) async {
  try {
    await EnvoyStorage().setBool(PREFS_ONBOARDED, true);
    unawaited(
      UpdatesManager()
          .checkAndStoreLatestPrimeFirmware(firmwareVersion)
          .catchError((Object e, StackTrace stack) {
        _report("Firmware check", e, stack);
      }),
    );
    final seed = EnvoySeed();
    // The conditions of generateAndBackupWalletSilently; the wallet is awaited
    // so no other generate() can store a second seed before its accounts exist.
    if (Settings().syncToCloud &&
        !Devices().hasNonPrimeDevices() &&
        !seed.walletDerived()) {
      // Device restore can bring back the seed before any hot accounts exist.
      if (await seed.get() != null) return;
      await seed.generate();
      unawaited(
        seed.backupData().catchError((Object e, StackTrace stack) {
          _report("Magic Backup of the silent wallet", e, stack);
        }),
      );
    }
  } catch (e, stack) {
    _report("Finishing the onboarding", e, stack);
  }
}

void _report(String what, Object e, StackTrace stack) {
  EnvoyReport().log("PrimeOnboarding", "$what failed: $e", stackTrace: stack);
}
