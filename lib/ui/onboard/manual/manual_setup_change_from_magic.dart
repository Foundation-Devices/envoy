// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later
// ignore_for_file: constant_identifier_names

import 'dart:io';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/ui/onboard/onboard_page_wrapper.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/envoy_button.dart';

class MagicBackupDeactivated extends ConsumerStatefulWidget {
  const MagicBackupDeactivated({super.key});

  @override
  ConsumerState<MagicBackupDeactivated> createState() =>
      _MagicBackupDeactivatedState();
}

class _MagicBackupDeactivatedState
    extends ConsumerState<MagicBackupDeactivated> {
  bool _loading = true;

  @override
  void initState() {
    _deleteMagicBackup();

    super.initState();
  }

  Future<void> _deleteMagicBackup() async {
    await EnvoySeed().deleteMagicBackup();
    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return OnboardPageBackground(
      child: Material(color: Colors.transparent, child: mainWidget(context)),
    );
  }

  Widget mainWidget(BuildContext context) {
    if (_loading) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          vertical: EnvoySpacing.medium1,
        ),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: EnvoySpacing.xl),
              SizedBox(
                height: 180,
                width: 180,
                child: CircularProgressIndicator(
                  color: EnvoyColors.tealLight,
                  backgroundColor: EnvoyColors.surface4,
                  strokeWidth: 15,
                  strokeCap: StrokeCap.round,
                ),
              ),
              SizedBox(
                height: EnvoySpacing.medium3,
              ),
              Text(
                S().send_keyboard_address_loading,
                textAlign: TextAlign.center,
                style: EnvoyTypography.heading,
              ),
            ],
          ),
        ),
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: EnvoySpacing.medium1,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: EnvoySpacing.xl),
                    Image.asset(
                      "assets/images/onboarding_info.png",
                      height: 184,
                    ),
                    const SizedBox(height: EnvoySpacing.medium3),
                    Text(
                      S().manual_setup_change_from_magic_header,
                      textAlign: TextAlign.center,
                      style: EnvoyTypography.heading,
                    ),
                    const SizedBox(height: EnvoySpacing.medium3),
                    Text(
                      Platform.isAndroid
                          ? S().manual_setup_change_from_magic_subheaderGoogle
                          : S().manual_setup_change_from_magic_subheaderApple,
                      textAlign: TextAlign.center,
                      style: EnvoyTypography.body,
                    ),
                    const SizedBox(height: EnvoySpacing.medium3),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: EnvoySpacing.small,
              right: EnvoySpacing.small,
              bottom: EnvoySpacing.medium2,
            ),
            child: EnvoyButton(
              S().component_confirm,
              type: EnvoyButtonTypes.primary,
              borderRadius: BorderRadius.all(
                Radius.circular(EnvoySpacing.medium1),
              ),
              onTap: () async {
                context.go("/");
              },
            ),
          ),
        ],
      );
    }
  }
}
