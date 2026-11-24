// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/local_prime_firmware_update.dart';
import 'package:envoy/business/prime_shard.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/ui/home/settings/qlv2_diagnostics_page.dart';
import 'package:envoy/ui/widgets/toast/envoy_toast.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/console.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

const _envoyPlatform = MethodChannel('envoy');

class DevOptionsPage extends StatefulWidget {
  const DevOptionsPage({super.key});

  @override
  State<DevOptionsPage> createState() => _DevOptionsPageState();
}

class _DevOptionsPageState extends State<DevOptionsPage> {
  bool _wipingWallet = false;
  bool _selectingLocalFirmware = false;
  bool _clearingShardStore = false;

  void _showToast(String message, {bool isError = false}) {
    if (!mounted) {
      return;
    }

    EnvoyToast.dismissPreviousToasts(context);
    EnvoyToast(
      replaceExisting: true,
      duration: const Duration(seconds: 2),
      message: message,
      icon: Icon(
        isError ? Icons.error_outline : Icons.check_circle_outline,
        color: Colors.white,
      ),
    ).show(context);
  }

  Future<void> _runAction(
    Future<void> Function() action, {
    required String successMessage,
    String failureMessage = "Action failed",
  }) async {
    try {
      await action();
      _showToast(successMessage);
    } catch (e) {
      kPrint(e);
      _showToast(failureMessage, isError: true);
    }
  }

  Future<void> _wipeWallet() async {
    setState(() {
      _wipingWallet = true;
    });

    try {
      await EnvoySeed().delete();
      _showToast("Envoy wallet wiped");
    } catch (e) {
      kPrint(e);
      _showToast("Failed to wipe wallet", isError: true);
    } finally {
      if (mounted) {
        setState(() {
          _wipingWallet = false;
        });
      }
    }
  }

  Future<void> _selectLocalQlv2FirmwareFolder() async {
    kPrint("[LocalPrimeFirmware] ui: opening folder picker");
    setState(() {
      _selectingLocalFirmware = true;
    });

    try {
      final folderPath = await _pickLocalFirmwareFolder();
      if (folderPath == null) {
        kPrint("[LocalPrimeFirmware] ui: folder selection cancelled");
        return;
      }
      kPrint("[LocalPrimeFirmware] ui: selected folder=$folderPath");

      final manifest =
          await LocalPrimeFirmwareUpdateOverride.instance.selectFolder(
        folderPath,
      );
      if (!mounted) {
        return;
      }
      setState(() {});
      _showToast(
        "Local QLV2 firmware ${manifest.targetVersion} selected "
        "(${manifest.patches.length} patch(es))",
      );
      kPrint(
        "[LocalPrimeFirmware] ui: selection succeeded "
        "manifest=${manifest.manifestPath}",
      );
    } on LocalPrimeFirmwareManifestException catch (e, stackTrace) {
      kPrint(
        "[LocalPrimeFirmware] ui: selection rejected error=$e",
        stackTrace: stackTrace,
      );
      _showToast(e.message, isError: true);
    } on PlatformException catch (e, stackTrace) {
      final message = e.message ?? "Failed to read selected firmware folder";
      kPrint(
        "[LocalPrimeFirmware] ui: platform selection failed error=$message",
        stackTrace: stackTrace,
      );
      _showToast(message, isError: true);
    } catch (e, stackTrace) {
      kPrint(
        "[LocalPrimeFirmware] ui: selection failed error=$e",
        stackTrace: stackTrace,
      );
      _showToast("Failed to load local QLV2 firmware: $e", isError: true);
    } finally {
      if (mounted) {
        setState(() {
          _selectingLocalFirmware = false;
        });
      }
    }
  }

  Future<String?> _pickLocalFirmwareFolder() {
    if (Platform.isAndroid || Platform.isIOS) {
      return _envoyPlatform.invokeMethod<String>(
        'pick_local_prime_firmware_folder',
      );
    }
    return getDirectoryPath();
  }

  Future<void> _clearLocalQlv2FirmwareFolder() async {
    LocalPrimeFirmwareUpdateOverride.instance.clear();
    setState(() {});
    _showToast("Local QLV2 firmware folder cleared");
  }

  Future<void> _clearShardStore() async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text("Clear shard Keychain?"),
            content: const Text(
              "This deletes every Envoy and Link shard record in the shared "
              "iCloud Keychain. The deletion can sync to other devices. "
              "Local migration rollback copies are kept for one release but "
              "are not restored automatically.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: const Text("Clear"),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed || !mounted) {
      return;
    }

    setState(() {
      _clearingShardStore = true;
    });
    try {
      final deleted = await PrimeShard.clearIOSShardStoreForDebug();
      _showToast("Cleared $deleted shard Keychain item(s)");
    } catch (e, stackTrace) {
      kPrint(
        "[PrimeShardMigration] shard store clear failed: $e",
        stackTrace: stackTrace,
      );
      try {
        await EnvoyReport().log(
          "PrimeShardMigration",
          "Shard store debug clear failed: $e",
          stackTrace: stackTrace,
        );
      } catch (logError, logStackTrace) {
        kPrint(logError, stackTrace: logStackTrace);
      }
      _showToast("Failed to clear shard Keychain", isError: true);
    } finally {
      if (mounted) {
        setState(() {
          _clearingShardStore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const surfaceColor = Colors.black;
    const dividerColor = Color(0xFF3A3C40);
    const titleColor = Colors.white;
    const subtitleColor = Color(0xFFB9BBC1);
    const dangerColor = Color(0xFFE16060);
    final localFirmware = LocalPrimeFirmwareUpdateOverride.instance.manifest;
    final localFirmwareSubtitle = localFirmware == null
        ? "Use a local manifest and patch files for this session."
        : "Selected: ${localFirmware.targetVersion}, "
            "${localFirmware.patches.length} patch(es).";

    return Theme(
      data: ThemeData.dark(useMaterial3: true).copyWith(
          scaffoldBackgroundColor: surfaceColor,
          primaryColor: Colors.white70,
          appBarTheme: AppBarTheme(
            backgroundColor: surfaceColor,
            foregroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
          )),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: surfaceColor,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          title: const Text(
            "Developer options",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                "Development",
                style: TextStyle(
                  color: titleColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SwitchListTile(
              dense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              thumbColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? surfaceColor
                    : const Color(0xFF8E9198);
              }),
              trackColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? Colors.white
                    : const Color(0xFF53555A);
              }),
              trackOutlineColor: const WidgetStatePropertyAll(
                Colors.transparent,
              ),
              title: const Text(
                "Skip Prime security check",
                style: TextStyle(
                  color: titleColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text(
                  "Enable the skip flag for Prime security checks for this session.",
                  style: TextStyle(color: subtitleColor, fontSize: 13),
                ),
              ),
              value: Settings().skipPrimeSecurityCheck,
              onChanged: (enabled) {
                kPrint(
                  "[PrimeOnboarding] qlv2_scv: skip setting changed "
                  "enabled=$enabled",
                );
                setState(() {
                  Settings().skipPrimeSecurityCheck = enabled;
                });
              },
            ),
            const SizedBox(height: 8),
            Card(
              margin: EdgeInsets.zero,
              color: surfaceColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  _DevOptionTile(
                    title: "Select local QLV2 firmware folder",
                    subtitle: localFirmwareSubtitle,
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    iconColor: subtitleColor,
                    isLoading: _selectingLocalFirmware,
                    onTap: _selectingLocalFirmware
                        ? null
                        : _selectLocalQlv2FirmwareFolder,
                  ),
                  if (localFirmware != null) ...[
                    const Divider(height: 1, color: dividerColor),
                    _DevOptionTile(
                      title: "Clear local QLV2 firmware folder",
                      subtitle: "Return QLV2 firmware updates to the server.",
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                      iconColor: subtitleColor,
                      onTap: _clearLocalQlv2FirmwareFolder,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            Card(
              margin: EdgeInsets.zero,
              color: surfaceColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: _DevOptionTile(
                title: "QLv2 diagnostics",
                subtitle: "Run Passport echo and BLE throughput benchmarks.",
                titleColor: titleColor,
                subtitleColor: subtitleColor,
                iconColor: subtitleColor,
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const Qlv2DiagnosticsPage(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                "Envoy",
                style: TextStyle(
                  color: titleColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.zero,
              color: surfaceColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  _DevOptionTile(
                    title: "Clear prompt states",
                    subtitle: "Reset dismissed prompt state in local storage.",
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    iconColor: subtitleColor,
                    onTap: () {
                      return _runAction(() async {
                        await EnvoyStorage().clearDismissedStatesStore();
                      }, successMessage: "Prompt states cleared");
                    },
                  ),
                  const Divider(height: 1, color: dividerColor),
                  _DevOptionTile(
                    title: "Clear Azteco states",
                    subtitle: "Remove pending Azteco state from local storage.",
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    iconColor: subtitleColor,
                    onTap: () {
                      return _runAction(() async {
                        await EnvoyStorage().clearPendingStore();
                      }, successMessage: "Azteco states cleared");
                    },
                  ),
                  const Divider(height: 1, color: dividerColor),
                  _DevOptionTile(
                    title: "Clear Envoy logs",
                    subtitle: "Delete stored bug reports and local logs.",
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    iconColor: subtitleColor,
                    onTap: () {
                      return _runAction(() async {
                        await EnvoyReport().clearAll();
                      }, successMessage: "Envoy logs cleared");
                    },
                  ),
                  const Divider(height: 1, color: dividerColor),
                  _DevOptionTile(
                    title: "Clear Envoy preferences",
                    subtitle: "Remove saved Envoy preferences from storage.",
                    titleColor: titleColor,
                    subtitleColor: subtitleColor,
                    iconColor: subtitleColor,
                    onTap: () {
                      return _runAction(() async {
                        await EnvoyStorage().clear();
                      }, successMessage: "Envoy preferences cleared");
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text(
                "Danger zone",
                style: TextStyle(
                  color: dangerColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.zero,
              color: surfaceColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  if (Platform.isIOS && kDebugMode) ...[
                    _DevOptionTile(
                      title: "Clear shard Keychain",
                      subtitle: "Delete shared Envoy and Link shard records.",
                      titleColor: dangerColor,
                      subtitleColor: subtitleColor,
                      iconColor: dangerColor,
                      isLoading: _clearingShardStore,
                      onTap: _clearingShardStore ? null : _clearShardStore,
                    ),
                    const Divider(height: 1, color: dividerColor),
                  ],
                  _DevOptionTile(
                    title: "Wipe Envoy wallet",
                    subtitle:
                        "Delete the local Envoy wallet data on this device.",
                    titleColor: dangerColor,
                    subtitleColor: subtitleColor,
                    iconColor: dangerColor,
                    isLoading: _wipingWallet,
                    onTap: _wipingWallet ? null : _wipeWallet,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DevOptionTile extends StatelessWidget {
  const _DevOptionTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.titleColor,
    required this.subtitleColor,
    required this.iconColor,
    this.isLoading = false,
  });

  final String title;
  final String subtitle;
  final Future<void> Function()? onTap;
  final Color titleColor;
  final Color subtitleColor;
  final Color iconColor;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      enabled: onTap != null && !isLoading,
      title: Text(
        title,
        style: TextStyle(
          color: titleColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          subtitle,
          style: TextStyle(color: subtitleColor, fontSize: 13),
        ),
      ),
      trailing: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(Icons.chevron_right, color: iconColor),
      onTap: onTap == null
          ? null
          : () async {
              await onTap!();
            },
    );
  }
}

class DevBannerWrapper extends StatelessWidget {
  final Widget child;

  const DevBannerWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final settings = ref.watch(settingsProvider);
        if (settings.useBetaFwUpdate) {
          return Directionality(
            textDirection: TextDirection.ltr,
            child: Banner(
              message: 'BETA',
              location: BannerLocation.bottomEnd,
              color: Colors.orangeAccent,
              child: child!,
            ),
          );
        }
        return child!;
      },
      child: child,
    );
  }
}
