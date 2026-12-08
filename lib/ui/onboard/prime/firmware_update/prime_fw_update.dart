// SPDX-FileCopyrightText: 2024 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:animations/animations.dart';
import 'package:envoy/ble/bluetooth_manager.dart';
import 'package:envoy/channels/bluetooth_channel.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/envoy_scaffold.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/envoy_button.dart';
import 'package:envoy/ui/onboard/onboard_page_wrapper.dart';
import 'package:envoy/ui/onboard/prime/firmware_update/prime_changelog.dart';
import 'package:envoy/ui/onboard/prime/firmware_update/prime_fw_update_state.dart';
import 'package:envoy/ui/onboard/prime/prime_routes.dart';
import 'package:envoy/ui/onboard/prime/state/ble_onboarding_state.dart';
import 'package:envoy/ui/routes/accounts_router.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/widgets/blur_dialog.dart';
import 'package:envoy/ui/widgets/envoy_gradient_progress.dart';
import 'package:envoy/ui/widgets/envoy_step_item.dart';
import 'package:envoy/util/console.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rive/rive.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class OnboardPrimeFwUpdate extends ConsumerStatefulWidget {
  const OnboardPrimeFwUpdate({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnboardPrimeFwUpdateState();
}

class _OnboardPrimeFwUpdateState extends ConsumerState<OnboardPrimeFwUpdate> {
  File? _riveFile;
  RiveWidgetController? _controller;
  bool _isInitialized = false;
  ProviderSubscription<PrimeOnboardingStep?>? _onboardingStepSubscription;

  @override
  void initState() {
    super.initState();
    _onboardingStepSubscription = ref.listenManual<PrimeOnboardingStep?>(
      primeOnboardingStepProvider,
      (_, next) => _routeFromOnboardingStep(next),
      fireImmediately: true,
    );
    _initRive();
  }

  void _routeFromOnboardingStep(PrimeOnboardingStep? state) {
    kPrint("[PrimeOnboarding] route_listener(firmware): step=$state");
    if (state == null || !mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      switch (state) {
        case PrimeOnboardingStep.securingDevice:
          context.goNamed(ONBOARD_PRIME_CONTINUING_SETUP);
          break;
        case PrimeOnboardingStep.walletConnected:
          context.goNamed(ONBOARD_PRIME_CONNECTED_SUCCESS);
          break;
        case PrimeOnboardingStep.completed:
          context.go(ROUTE_ACCOUNTS_HOME);
          break;
        default:
          break;
      }
    });
  }

  void _initRive() async {
    _riveFile = await File.asset(
      "assets/envoy_loader.riv",
      riveFactory: Factory.rive,
    );
    _controller = RiveWidgetController(
      _riveFile!,
      stateMachineSelector: StateMachineSelector.byName('STM'),
    );

    // Set the boolean input after controller is ready
    //TODO: fix rive with databindings.
    // ignore: deprecated_member_use
    _controller!.stateMachine.boolean('indeterminate')?.value = true;
    _updateAnimState(ref.read(primeUpdateStateProvider));

    setState(() => _isInitialized = true);

    await WakelockPlus.enable(); // keep screen awake during onboarding
  }

  @override
  void dispose() {
    _onboardingStepSubscription?.close();
    _controller?.dispose();
    _riveFile?.dispose();
    unawaited(WakelockPlus.disable());
    super.dispose();
  }

  void _updateAnimState(PrimeFwUpdateStep next) async {
    final stateMachine = _controller?.stateMachine;
    if (stateMachine == null) return;

    switch (next) {
      case PrimeFwUpdateStep.finished:
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("indeterminate")?.value = false;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("happy")?.value = true;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("unhappy")?.value = false;
      case PrimeFwUpdateStep.error:
        //need
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean('indeterminate')?.value = true;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("unhappy")?.value = false;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("happy")?.value = false;
        await Future.delayed(const Duration(milliseconds: 500));
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean('indeterminate')?.value = false;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("unhappy")?.value = true;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("happy")?.value = false;
      default:
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean('indeterminate')?.value = true;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("unhappy")?.value = false;
        //TODO: fix rive with databindings.
        // ignore: deprecated_member_use
        stateMachine.boolean("happy")?.value = false;
        break;
    }
  }

  bool get _isSettingsUpdate =>
      ref.read(primeOnboardingControllerProvider).isSettingsFirmwareUpdate;

  Future<bool> showExitWarningOnboarding(BuildContext context) {
    final Completer<bool> completer = Completer<bool>();
    showEnvoyDialog(
      context: context,
      dismissible: true,
      dialog: EnvoyPopUp(
        icon: EnvoyIcons.alert,
        typeOfMessage: PopUpState.warning,
        showCloseButton: false,
        title: S().onboarding_connectionModalAbort_header,
        content: S().onboarding_connectionModalExitOnboarding_content,
        primaryButtonLabel: S().component_back,
        secondaryButtonLabel: S().firmware_updateModalConnectionLost_exit,
        onPrimaryButtonTap: (context) async {
          completer.complete(false);
          Navigator.pop(context);
        },
        onSecondaryButtonTap: (context) async {
          final qlConnection = ref.read(onboardingDeviceProvider);
          if (qlConnection == null) {
            completer.complete(false);
            Navigator.pop(context);
            return;
          }
          await qlConnection.disconnect();
          await Future.delayed(const Duration(milliseconds: 200));
          if (Platform.isIOS) {
            final id = qlConnection.deviceId;
            await BluetoothChannel().removeAccessory(id);
          }
          completer.complete(true);
          if (context.mounted) {
            Navigator.pop(context);
          }
        },
      ),
    );
    return completer.future;
  }

  Future<bool> showExitWarning(BuildContext context) {
    final Completer<bool> completer = Completer<bool>();
    showEnvoyDialog(
      context: context,
      dismissible: true,
      dialog: EnvoyPopUp(
        icon: EnvoyIcons.alert,
        typeOfMessage: PopUpState.warning,
        showCloseButton: false,
        title: S().firmware_connectionModalCancelUpdate_header,
        content: S().firmware_connectionModalCancelUpdate_content,
        primaryButtonLabel: S().component_cancel,
        secondaryButtonLabel: S().component_exit,
        onPrimaryButtonTap: (context) async {
          completer.complete(false);
          Navigator.pop(context);
        },
        onSecondaryButtonTap: (context) async {
          ref
              .read(onboardingDeviceProvider)
              ?.qlHandler
              .fwUpdateHandler
              .stopFirmwareTransfer();
          if (context.mounted) {
            await clearOnboardingPrimeSession(
              ProviderScope.containerOf(context),
            );
          }
          completer.complete(true);
        },
      ),
    );
    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    final primeUpdateState = ref.watch(primeUpdateStateProvider);

    ref.listen(
      primeUpdateStateProvider,
      (previous, next) => _updateAnimState(next),
    );

    Widget downloadImage = Image.asset(
      "assets/images/fw_download.png",
      alignment: Alignment.bottomCenter,
      width: 184,
      height: 184,
    );

    Widget progressAnimation = SizedBox(
      width: 184,
      height: 184,
      child: _isInitialized && _controller != null
          ? Transform.scale(
              scale: 1.6,
              child: RiveWidget(
                controller: _controller!,
                fit: Fit.contain,
                alignment: Alignment.center,
              ),
            )
          : const SizedBox(),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {
        if (_isSettingsUpdate) {
          // No disconnect needed — device is already paired. Go home directly.
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            final shouldExit = await showExitWarning(context);
            if (shouldExit && context.mounted) {
              context.go(ROUTE_ACCOUNTS_HOME);
            }
          });
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            final shouldExit = await showExitWarningOnboarding(context);
            if (shouldExit && context.mounted) {
              context.go(ROUTE_ACCOUNTS_HOME);
            }
          });
        }
      },
      child: OnboardPageBackground(
        topBarLeading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () async {
            if (_isSettingsUpdate) {
              // No disconnect needed — device is already paired. Go home directly.
              final shouldExit = await showExitWarning(context);
              if (shouldExit && context.mounted) {
                context.go(ROUTE_ACCOUNTS_HOME);
              }
            } else {
              final shouldExit = await showExitWarningOnboarding(context);
              if (shouldExit && context.mounted) {
                context.go(ROUTE_ACCOUNTS_HOME);
              }
            }
          },
        ),
        child: EnvoyScaffold(
          removeAppBarPadding: true,
          topBarLeading: const SizedBox.shrink(),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: EnvoySpacing.small,
              vertical: EnvoySpacing.small,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 24,
              children: [
                _pageTransitionBuilder(
                  context: context,
                  child: switch (primeUpdateState) {
                    PrimeFwUpdateStep.idle ||
                    PrimeFwUpdateStep.notAvailable ||
                    PrimeFwUpdateStep.downloading ||
                    PrimeFwUpdateStep.transferring =>
                      downloadImage,
                    _ => progressAnimation,
                  },
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        key: ValueKey(_getTitle(context)),
                        _getTitle(context),
                        textAlign: TextAlign.center,
                        style: EnvoyTypography.heading,
                      ),
                      const SizedBox(height: EnvoySpacing.medium3),
                      Expanded(
                        child: _pageTransitionBuilder(
                          context: context,
                          child: switch (primeUpdateState) {
                            PrimeFwUpdateStep.idle => _updateIntroWidget(
                                context,
                              ),
                            PrimeFwUpdateStep.downloading ||
                            PrimeFwUpdateStep.transferring =>
                              const PrimeFwDownloadProgress(),
                            PrimeFwUpdateStep.verifying ||
                            PrimeFwUpdateStep.installing ||
                            PrimeFwUpdateStep.rebooting =>
                              const PrimeFwFlashProgress(),
                            PrimeFwUpdateStep.finished => _updateFinishedWidget(
                                context,
                              ),
                            PrimeFwUpdateStep.notAvailable =>
                              _updateNotAvailableWidget(context),
                            PrimeFwUpdateStep.error => _updateErrorWidget(
                                context,
                              ),
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _pageTransitionBuilder({
    required BuildContext context,
    required Widget child,
  }) {
    return PageTransitionSwitcher(
      child: child,
      transitionBuilder: (child, animation, secondaryAnimation) {
        return SharedAxisTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          transitionType: SharedAxisTransitionType.vertical,
          fillColor: Colors.transparent,
          child: child,
        );
      },
    );
  }

  Widget _updateFinishedWidget(BuildContext context) {
    //TODO: fix rive with databindings.
    // ignore: deprecated_member_use
    _controller?.stateMachine.boolean('happy')?.value = true;
    final onboardingState = ref.watch(primeOnboardingControllerProvider);
    final isSettingsUpdate = onboardingState.isSettingsFirmwareUpdate;

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text(
              S().firmware_updateSuccess_content1(
                "KeyOS v${onboardingState.targetFirmwareVersion}",
              ),
              textAlign: TextAlign.center,
              style: EnvoyTypography.body.copyWith(
                color: EnvoyColors.textSecondary,
              ),
            ),
            const SizedBox(height: EnvoySpacing.medium3),
            if (!isSettingsUpdate)
              Text(
                S().firmware_updateSuccess_content2,
                textAlign: TextAlign.center,
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textSecondary,
                ),
              ),
          ],
        ),
        if (isSettingsUpdate)
          Padding(
            padding: const EdgeInsets.only(bottom: EnvoySpacing.medium2),
            child: EnvoyButton(
              S().component_done,
              type: EnvoyButtonTypes.primary,
              onTap: () async {
                await clearOnboardingPrimeSession(
                  ProviderScope.containerOf(context),
                );
                if (!context.mounted) return;
                context.go(ROUTE_ACCOUNTS_HOME);
              },
            ),
          ),
      ],
    );
  }

  Widget _updateNotAvailableWidget(BuildContext context) {
    final currentVersion =
        ref.watch(primeOnboardingControllerProvider).currentFirmwareVersion;

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            if (currentVersion.isNotEmpty)
              Text(
                "KeyOS v$currentVersion",
                textAlign: TextAlign.center,
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textSecondary,
                ),
              ),
            if (!_isSettingsUpdate) ...[
              const SizedBox(height: EnvoySpacing.medium3),
              Text(
                S().firmware_updateSuccess_content2,
                textAlign: TextAlign.center,
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
        // During onboarding Prime's OnboardingState owns route advancement,
        // just as it does after a successful installation.
        if (_isSettingsUpdate)
          Padding(
            padding: const EdgeInsets.only(bottom: EnvoySpacing.medium2),
            child: EnvoyButton(
              S().component_done,
              type: EnvoyButtonTypes.primary,
              onTap: () async {
                await clearOnboardingPrimeSession(
                  ProviderScope.containerOf(context),
                );
                if (!context.mounted) return;
                context.go(ROUTE_ACCOUNTS_HOME);
              },
            ),
          ),
      ],
    );
  }

  Widget _updateIntroWidget(BuildContext context) {
    final onboardingState = ref.watch(primeOnboardingControllerProvider);
    final newVersion = onboardingState.targetFirmwareVersion;
    final currentVersion = onboardingState.currentFirmwareVersion;

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text(
              "KeyOS v$newVersion",
              textAlign: TextAlign.center,
              style: EnvoyTypography.button.copyWith(
                color: EnvoyColors.textSecondary,
              ),
            ),
            const SizedBox(height: EnvoySpacing.xs),
            Text(
              S().firmware_updateAvailable_estimatedUpdateTime(
                onboardingState.estimatedFirmwareUpdateTime.isEmpty
                    ? (Platform.isAndroid ? "~1 min" : "~2.5 min")
                    : onboardingState.estimatedFirmwareUpdateTime,
              ),
              textAlign: TextAlign.center,
              style: EnvoyTypography.body.copyWith(
                color: EnvoyColors.textSecondary,
              ),
            ),
            const SizedBox(height: EnvoySpacing.medium3),
            Padding(
              padding: const EdgeInsets.all(EnvoySpacing.small),
              child: Text(
                S().firmware_updateAvailable_content2("KeyOS v$currentVersion"),
                textAlign: TextAlign.center,
                style: EnvoyTypography.body.copyWith(
                  color: EnvoyColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: EnvoySpacing.medium2),
          child: EnvoyButton(
            S().firmware_updateAvailable_whatsNew("KeyOS v$newVersion"),
            type: EnvoyButtonTypes.secondary,
            onTap: () {
              showPrimeChangelogSheet(
                context: context,
                newVersion: newVersion,
                changelogs: onboardingState.firmwareChangelogs,
              );
            },
          ),
        ),
      ],
    );
  }

  String _getTitle(BuildContext context) {
    final primeUpdateState = ref.watch(primeUpdateStateProvider);
    //TODO: copy update
    return switch (primeUpdateState) {
      PrimeFwUpdateStep.idle => S().firmware_updateAvailable_header,
      PrimeFwUpdateStep.downloading =>
        S().firmware_updatingDownload_downloading,
      PrimeFwUpdateStep.transferring ||
      PrimeFwUpdateStep.verifying ||
      PrimeFwUpdateStep.installing ||
      PrimeFwUpdateStep.rebooting =>
        S().firmware_updatingDownload_header,
      PrimeFwUpdateStep.finished => S().firmware_updateSuccess_header,
      PrimeFwUpdateStep.notAvailable =>
        S().onboarding_connectionNoUpdates_noUpdates,
      PrimeFwUpdateStep.error => S().firmware_updateError_header,
    };
  }

  Widget _updateErrorWidget(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: SizedBox.expand()),
        EnvoyButton(
          S().common_button_contactSupport,
          type: EnvoyButtonTypes.secondary,
          onTap: () {
            launchUrl(
              Uri.parse(
                "https://community.foundation.xyz/c/passport-prime/12",
              ),
            );
          },
        ),
        const Padding(padding: EdgeInsets.all(EnvoySpacing.small)),
      ],
    );
  }
}

class PrimeFwDownloadProgress extends ConsumerStatefulWidget {
  const PrimeFwDownloadProgress({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrimeFwDownloadProgressState();
}

class _PrimeFwDownloadProgressState
    extends ConsumerState<PrimeFwDownloadProgress> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EnvoySpacing.medium1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            S().firmware_updatingDownload_content,
            textAlign: TextAlign.center,
            style: EnvoyTypography.explainer.copyWith(
              fontSize: 14,
              color: EnvoyColors.contentSecondary,
            ),
          ),
          const Padding(padding: EdgeInsets.all(EnvoySpacing.small)),
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.center,
              direction: Axis.horizontal,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: EnvoySpacing.medium1,
              children: [
                const Padding(padding: EdgeInsets.all(EnvoySpacing.xs)),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EnvoyStepItem(step: ref.watch(fwDownloadStateProvider)),
                    SizedBox(height: EnvoySpacing.medium1),
                    EnvoyStepItem(step: ref.watch(fwTransferStateProvider)),
                  ],
                ),
                const Padding(padding: EdgeInsets.all(EnvoySpacing.small)),
                Consumer(
                  builder: (context, ref, child) {
                    final updateStep = ref.watch(primeUpdateStateProvider);
                    final downloadProgress = ref.watch(fwDownloadProgress);
                    final transferProgress = ref.watch(fwTransferProgress);
                    final isQlv2 = ref.watch(
                      onboardingDeviceProvider.select(
                        (connection) => connection?.v2Handler != null,
                      ),
                    );
                    final progress = updateStep == PrimeFwUpdateStep.downloading
                        ? downloadProgress
                        : transferProgress?.progress ?? 0.0;

                    return Column(
                      children: [
                        EnvoyGradientProgress(
                          progress: progress,
                          indeterminate:
                              updateStep == PrimeFwUpdateStep.transferring &&
                                  isQlv2,
                        ),
                        const Padding(
                          padding: EdgeInsets.all(EnvoySpacing.small),
                        ),
                        if (updateStep == PrimeFwUpdateStep.transferring &&
                            !isQlv2)
                          Builder(builder: (context) {
                            final remainingTime =
                                transferProgress?.remainingTime ?? "";
                            final String label;
                            if (remainingTime.isEmpty) {
                              label = S().firmware_downloadingUpdate_estimating;
                            } else if (remainingTime ==
                                S().firmware_downloadingUpdate_aboutOneMin) {
                              label = remainingTime;
                            } else {
                              label = S()
                                  .firmware_downloadingUpdate_timeRemaining(
                                      remainingTime);
                            }
                            return Text(
                              label,
                              style: EnvoyTypography.explainer.copyWith(
                                fontSize: 14,
                              ),
                            );
                          }),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PrimeFwFlashProgress extends ConsumerStatefulWidget {
  const PrimeFwFlashProgress({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrimeFwFlashProgressState();
}

class _PrimeFwFlashProgressState extends ConsumerState<PrimeFwFlashProgress> {
  ProviderSubscription<(bool, PrimeFwUpdateStep, String, String)>?
      _rebootSubscription;
  bool _closingForReboot = false;

  @override
  void initState() {
    super.initState();
    _rebootSubscription = ref.listenManual(
      primeOnboardingControllerProvider.select(
        (state) => (
          state.isSettingsFirmwareUpdate,
          state.firmwareUpdateStep,
          state.currentFirmwareVersion,
          state.targetFirmwareVersion,
        ),
      ),
      (_, next) {
        final (isSettingsUpdate, step, current, target) = next;
        if (step != PrimeFwUpdateStep.rebooting) return;
        final action = crossesPrimeQlv2FirmwareBoundary(current, target)
            ? (isSettingsUpdate
                ? PrimeFirmwareHomeAction.reconnect
                : PrimeFirmwareHomeAction.resumeSetup)
            : null;
        if (isSettingsUpdate || action != null) {
          _closeAfterReboot(action);
        }
      },
      fireImmediately: true,
    );
  }

  void _closeAfterReboot(PrimeFirmwareHomeAction? action) {
    if (_closingForReboot) return;
    _closingForReboot = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await clearOnboardingPrimeSession(ProviderScope.containerOf(context));
      if (!mounted) return;
      context.go(ROUTE_ACCOUNTS_HOME, extra: action);
    });
  }

  @override
  void dispose() {
    _rebootSubscription?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rebootProgress = ref.watch(primeFwRebootStateProvider);
    final isSettingsUpdate = ref.watch(
      primeOnboardingControllerProvider.select(
        (state) => state.isSettingsFirmwareUpdate,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          S().firmware_updatingDownload_content,
          textAlign: TextAlign.center,
          style: EnvoyTypography.explainer.copyWith(
            fontSize: 14,
            color: EnvoyColors.contentSecondary,
          ),
        ),
        const SizedBox(height: EnvoySpacing.medium3),
        Wrap(
          alignment: WrapAlignment.center,
          direction: Axis.horizontal,
          crossAxisAlignment: WrapCrossAlignment.center,
          runSpacing: EnvoySpacing.medium1,
          children: [
            const SizedBox(height: EnvoySpacing.small),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EnvoyStepItem(step: ref.watch(primeFwSigVerifyStateProvider)),
                SizedBox(height: EnvoySpacing.medium1),
                EnvoyStepItem(step: ref.watch(primeFwInstallStateProvider)),
                SizedBox(height: EnvoySpacing.medium1),
                EnvoyStepItem(step: rebootProgress),
                SizedBox(height: EnvoySpacing.medium3),
              ],
            ),
            const Padding(padding: EdgeInsets.all(EnvoySpacing.small)),
          ],
        ),
        if (!isSettingsUpdate && rebootProgress.state == EnvoyStepState.LOADING)
          Text(
            S().firmware_updatingPrime_content2,
            textAlign: TextAlign.center,
            style: EnvoyTypography.body,
          ),
      ],
    );
  }
}
