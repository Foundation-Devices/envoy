// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:animations/animations.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/onboard/routes/onboard_routes.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/envoy_method_channel.dart';
import 'package:envoy/ui/onboard/onboard_page_wrapper.dart';
import 'package:envoy/ui/onboard/onboard_welcome.dart';
import 'package:envoy/ui/onboard/onboarding_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rive/rive.dart' as rive;
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/widgets/blur_dialog.dart';
import 'package:envoy/ui/widgets/expandable_page_view.dart';
import 'package:envoy/ui/envoy_button.dart';

final magicSetupRiveFileProvider = FutureProvider<rive.File>((ref) async {
  final file = await rive.File.asset(
    'assets/envoy_magic_setup.riv',
    riveFactory: rive.Factory.rive,
  );
  return file!;
});

class MagicSetupGenerate extends ConsumerStatefulWidget {
  const MagicSetupGenerate({super.key});

  @override
  ConsumerState<MagicSetupGenerate> createState() => _MagicSetupGenerateState();
}

class _MagicSetupGenerateState extends ConsumerState<MagicSetupGenerate> {
  final walletGenerated = EnvoySeed().walletDerived();

  rive.RiveWidgetController? _controller;

  final PageController _pageController = PageController();
  late int step;

  late final List<String> stepsHeadings = walletGenerated
      ? [
          S().magic_setup_generate_backup_heading,
          S().magic_setup_send_backup_to_envoy_server_heading,
        ]
      : [
          S().magic_setup_generate_envoy_key_heading,
          S().magic_setup_generate_backup_heading,
          S().magic_setup_send_backup_to_envoy_server_heading,
        ];

  late final List<String> stepSubHeadings = walletGenerated
      ? [
          S().magic_setup_generate_backup_subheading,
          S().magic_setup_send_backup_to_envoy_server_subheading,
        ]
      : [
          Platform.isAndroid
              ? S().magic_setup_generate_envoy_key_android_subheading
              : S().magic_setup_generate_envoy_key_ios_subheading,
          S().magic_setup_generate_backup_subheading,
          S().magic_setup_send_backup_to_envoy_server_subheading,
        ];

  @override
  void initState() {
    super.initState();
    step = 0;

    // Try to use pre-loaded Rive file synchronously
    final preloadedFile = ref.read(magicSetupRiveFileProvider).valueOrNull;
    if (preloadedFile != null) {
      _setupController(preloadedFile);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _initiateWalletCreate();
      });
    } else {
      _initRiveAsync();
    }
  }

  void _setupController(rive.File file) {
    _controller = rive.RiveWidgetController(
      file,
      stateMachineSelector: rive.StateMachineSelector.byName('STM'),
    );

    // Set initial state based on wallet generation status
    final stateMachine = _controller!.stateMachine;
    if (walletGenerated) {
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('ShowKey')?.value = false;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showLock')?.value = true;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showShield')?.value = false;
    } else {
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('ShowKey')?.value = true;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showLock')?.value = false;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showShield')?.value = false;
    }
  }

  void _initRiveAsync() async {
    final file = await ref.read(magicSetupRiveFileProvider.future);
    if (!mounted) return;

    _setupController(file);

    setState(() {});

    _initiateWalletCreate();
  }

  void _initiateWalletCreate() async {
    final goRouter = GoRouter.of(context);

    if (!walletGenerated) {
      Settings().setSyncToCloud(true);
      Settings().store();

      // A stored seed is a Magic Backup to recover, as the welcome screen's
      // Recover button does, never one to replace with a new wallet.
      if (await EnvoySeed().seedMayBeStored()) {
        if (!mounted) return;
        ref.read(triedAutomaticRecovery.notifier).state = false;
        ref.read(successfulManualRecovery.notifier).state = false;
        ref.read(successfulSetupWallet.notifier).state = false;
        goRouter.pushReplacementNamed(ONBOARD_ENVOY_MAGIC_RECOVER_SETUP);
        return;
      }

      await EnvoySeed().generate();
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      setState(() {
        step = 1;
      });
      _updateProgress();
      await Future.delayed(const Duration(seconds: 4));
    }

    if (!mounted) return;
    setState(() {
      step = walletGenerated ? 1 : 2;
    });

    if (walletGenerated) {
      Settings().setSyncToCloud(true);
      await EnvoySeed().enableMagicBackup();
    }
    if (!mounted) return;
    _updateProgress();
    await _uploadBackup();
  }

  Future<void> _uploadBackup() async {
    while (mounted) {
      try {
        await EnvoySeed().backupData();
        break;
      } catch (_) {
        if (!mounted) return;
        var answered = false;
        void closeDialog(BuildContext context, bool retry) {
          if (answered) return;
          answered = true;
          Navigator.pop(context, retry);
        }

        final retry = await showEnvoyDialog<bool>(
          context: context,
          useRootNavigator: true,
          dismissible: false,
          dialog: EnvoyPopUp(
            icon: EnvoyIcons.alert,
            typeOfMessage: PopUpState.warning,
            showCloseButton: false,
            title: S().magic_setup_upload_failed_heading,
            content: S().magic_setup_upload_failed_subheading,
            primaryButtonLabel: S().component_retry,
            onPrimaryButtonTap: (context) => closeDialog(context, true),
            secondaryButtonLabel: S().component_continue,
            onSecondaryButtonTap: (context) => closeDialog(context, false),
          ),
        );
        if (!mounted || retry == null) return;
        if (!retry) {
          if (walletGenerated) {
            context.go("/");
          } else {
            context.pushReplacementNamed(ONBOARD_ENVOY_MAGIC_WALLET_READY);
          }
          return;
        }
      }
    }
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.pushNamed(
      ONBOARD_ENVOY_MAGIC_RECOVER_INFO,
      queryParameters: walletGenerated ? {"skip": "1"} : {},
    );
  }

  void _updateProgress() async {
    if (_controller?.stateMachine == null || !_pageController.hasClients) {
      return;
    }

    final stateMachine = _controller!.stateMachine;

    if (walletGenerated) {
      // Only 2 steps: Lock (0), Shield (1)
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showLock')?.value = step == 0;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showShield')?.value = step == 1;
    } else {
      // All 3 steps: Key (0), Lock (1), Shield (2)
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('ShowKey')?.value = step == 0;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showLock')?.value = step == 1;
      //TODO: fix rive with databindings.
      // ignore: deprecated_member_use
      stateMachine.boolean('showShield')?.value = step == 2;
    }

    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 580),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {},
      child: OnboardPageBackground(
        child: Material(
            color: Colors.transparent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      alignment: Alignment.topCenter,
                      height: 280,
                      width: 280,
                      child: _controller != null
                          ? rive.RiveWidget(
                              controller: _controller!,
                              fit: rive.Fit.contain,
                              alignment: Alignment.center,
                            )
                          : const SizedBox(),
                    ),
                    ExpandablePageView(
                      estimatedPageSize: 150,
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _pageController,
                      children: List.generate(
                        stepsHeadings.length,
                        (index) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Flexible(
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Text(
                                        stepsHeadings[index],
                                        textAlign: TextAlign.center,
                                        style: EnvoyTypography.heading,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: EnvoySpacing.medium3,
                                        ),
                                        child: Text(
                                          stepSubHeadings[index],
                                          textAlign: TextAlign.center,
                                          style: EnvoyTypography.info.copyWith(
                                            height: 1.2,
                                            color: EnvoyColors.textSecondary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox.shrink(),
              ],
            )),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _controller?.dispose();
    super.dispose();
  }
}

class MagicRecoveryInfo extends ConsumerStatefulWidget {
  final bool skipSuccessScreen;
  final GestureTapCallback? onContinue;

  const MagicRecoveryInfo({
    super.key,
    this.skipSuccessScreen = false,
    this.onContinue,
  });

  @override
  ConsumerState<MagicRecoveryInfo> createState() => _MagicRecoveryInfoState();
}

class _MagicRecoveryInfoState extends ConsumerState<MagicRecoveryInfo> {
  int _androidBackupInfoPage = 0;

  @override
  Widget build(BuildContext context) {
    bool isAndroid = Platform.isAndroid;
    return PopScope(
      canPop: false,
      child: OnboardPageBackground(
        child: Material(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: EnvoySpacing.medium3,
                          top: EnvoySpacing.large2,
                        ),
                        child: Container(
                          constraints: BoxConstraints.tight(
                            const Size.fromHeight(184),
                          ),
                          child: Image.asset(
                            "assets/images/onboarding_info.png",
                            height: 184,
                          ),
                        ),
                      ),
                      isAndroid
                          ? _androidBackUPInfo(context)
                          : _recoverStepsInfo(context),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: EnvoySpacing.medium2,
                  left: EnvoySpacing.xs,
                  right: EnvoySpacing.xs,
                ),
                child: EnvoyButton(
                  S().component_continue,
                  type: EnvoyButtonTypes.primary,
                  borderRadius: BorderRadius.all(
                    Radius.circular(EnvoySpacing.medium1),
                  ),
                  onTap: () {
                    if (isAndroid && _androidBackupInfoPage == 0) {
                      setState(() {
                        _androidBackupInfoPage = 1;
                      });
                      return;
                    }
                    if (widget.onContinue != null) {
                      widget.onContinue!.call();
                      return;
                    }
                    if (widget.skipSuccessScreen) {
                      //clear on-boarding routes and go to home
                      context.go("/");
                    } else {
                      context.pushNamed(ONBOARD_ENVOY_MAGIC_WALLET_READY);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding _recoverStepsInfo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EnvoySpacing.medium2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            S().recovery_scenario_heading,
            textAlign: TextAlign.center,
            style: EnvoyTypography.heading,
          ),
          const SizedBox(height: EnvoySpacing.medium3),
          Text(
            S().recovery_scenario_subheading,
            textAlign: TextAlign.center,
            style: EnvoyTypography.body.copyWith(
              color: EnvoyColors.textSecondary,
            ),
          ),
          const SizedBox(height: EnvoySpacing.medium3),
          ListTile(
            minLeadingWidth: 20,
            dense: true,
            leading: Container(
              padding: const EdgeInsets.symmetric(
                vertical: EnvoySpacing.xs,
                horizontal: EnvoySpacing.small,
              ),
              decoration: BoxDecoration(
                color: EnvoyColors.accentPrimary,
                borderRadius: BorderRadius.circular(EnvoySpacing.small),
              ),
              child: Text(
                "1",
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textPrimaryInverse,
                ),
              ),
            ),
            title: Text(
              Platform.isAndroid
                  ? S().recovery_scenario_Android_instruction1
                  : S().recovery_scenario_ios_instruction1,
              textAlign: TextAlign.start,
              style: EnvoyTypography.info.copyWith(
                color: EnvoyColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: EnvoySpacing.medium1),
          ListTile(
            minLeadingWidth: 20,
            dense: true,
            leading: Container(
              padding: const EdgeInsets.symmetric(
                vertical: EnvoySpacing.xs,
                horizontal: EnvoySpacing.small,
              ),
              decoration: BoxDecoration(
                color: EnvoyColors.accentPrimary,
                borderRadius: BorderRadius.circular(EnvoySpacing.small),
              ),
              child: Text(
                "2",
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textPrimaryInverse,
                ),
              ),
            ),
            title: Text(
              S().recovery_scenario_instruction2,
              textAlign: TextAlign.start,
              style: EnvoyTypography.info.copyWith(
                color: EnvoyColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: EnvoySpacing.medium1),
          ListTile(
            minLeadingWidth: 20,
            dense: true,
            leading: Container(
              padding: const EdgeInsets.symmetric(
                vertical: EnvoySpacing.xs,
                horizontal: EnvoySpacing.small,
              ),
              decoration: BoxDecoration(
                color: EnvoyColors.accentPrimary,
                borderRadius: BorderRadius.circular(EnvoySpacing.small),
              ),
              child: Text(
                "3",
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textPrimaryInverse,
                ),
              ),
            ),
            title: Text(
              S().recovery_scenario_ios_instruction3,
              textAlign: TextAlign.start,
              style: EnvoyTypography.info.copyWith(
                color: EnvoyColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  PageTransitionSwitcher _androidBackUPInfo(BuildContext context) {
    return PageTransitionSwitcher(
      reverse: _androidBackupInfoPage == 1,
      duration: const Duration(milliseconds: 600),
      transitionBuilder: (
        Widget child,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
      ) {
        return SharedAxisTransition(
          animation: animation,
          fillColor: Colors.transparent,
          secondaryAnimation: secondaryAnimation,
          transitionType: SharedAxisTransitionType.vertical,
          child: child,
        );
      },
      child: _androidBackupInfoPage == 0
          ? Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(height: EnvoySpacing.medium3),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: EnvoySpacing.medium2,
                      ),
                      child: Text(
                        S().android_backup_info_heading,
                        textAlign: TextAlign.center,
                        style: EnvoyTypography.heading,
                      ),
                    ),
                    const SizedBox(height: EnvoySpacing.medium3),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: EnvoySpacing.medium2,
                      ),
                      child: LinkText(
                        text: S().android_backup_info_subheading,
                        onTap: () {
                          openAndroidSettings();
                        },
                        linkStyle: EnvoyTypography.button.copyWith(
                          color: EnvoyColors.accentPrimary,
                        ),
                        textStyle: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : _recoverStepsInfo(context),
    );
  }
}
