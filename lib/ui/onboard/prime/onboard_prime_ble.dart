// SPDX-FileCopyrightText: 2024 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:animations/animations.dart';
import 'package:envoy/ble/bluetooth_manager.dart';
import 'package:envoy/ble/qlv2/pairing_invite.dart';
import 'package:envoy/ble/qlv2/protocol_handler.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/channels/ble_device_info.dart';
import 'package:envoy/channels/ble_status.dart';
import 'package:envoy/channels/bluetooth_channel.dart';
import 'package:envoy/channels/ql_connection.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/envoy_button.dart';
import 'package:envoy/ui/envoy_pattern_scaffold.dart';
import 'package:envoy/ui/onboard/manual/widgets/mnemonic_grid_widget.dart';
import 'package:envoy/ui/onboard/onboarding_page.dart';
import 'package:envoy/ui/onboard/prime/connection_lost_dialog.dart';
import 'package:envoy/ui/onboard/prime/prime_routes.dart';
import 'package:envoy/ui/onboard/prime/state/ble_onboarding_state.dart';
import 'package:envoy/ui/onboard/prime/state/qlv2/prime_onboarding_qlv2_device_storage.dart';
import 'package:envoy/ui/onboard/wallet_setup_success.dart';
import 'package:envoy/ui/routes/accounts_router.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/widgets/blur_dialog.dart';
import 'package:envoy/ui/widgets/expandable_page_view.dart';
import 'package:envoy/ui/widgets/scanner/decoders/prime_ql_payload_decoder.dart';
import 'package:envoy/ui/widgets/scanner/qr_scanner.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/console.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foundation_api/foundation_api.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

QLConnection? _onboardingDevice;
// TODO: remove this, store somewhere else
final estimatedTimeProvider = StateProvider<int>((ref) => 0);
final bleMacRegex = RegExp(r'^([0-9A-Fa-f]{2}:){5}([0-9A-Fa-f]{2})$');

enum BleConnectState { idle, invalidId, connecting, connected }

String? _bleIdCache;

class OnboardPrimeBluetooth extends ConsumerStatefulWidget {
  const OnboardPrimeBluetooth({super.key});

  @override
  ConsumerState<OnboardPrimeBluetooth> createState() =>
      _OnboardPrimeBluetoothState();
}

PairingResponse? pairingResponse;

class _OnboardPrimeBluetoothState extends ConsumerState<OnboardPrimeBluetooth>
    with SingleTickerProviderStateMixin {
  final s = Settings();
  bool dialogShown = false;
  bool scanForPayload = false;
  bool onboardingCompleted = false;
  BleConnectState bleConnectState = BleConnectState.idle;
  bool _connectInFlight = false;
  bool _showQlv2Approval = false;
  Completer<void>? _cancelQlv2Approval;
  int colorWay = 1;
  String? bleDeviceName;
  String? qlv2PairingToken;
  Device? _migrationTarget;

  Completer<QuantumLinkMessage_BroadcastTransaction>? _completer;

  Completer<QuantumLinkMessage_BroadcastTransaction>? get completer =>
      _completer;

  StreamSubscription<PassportMessage>? _passportMessagesSubscription;
  ProviderSubscription<PrimeOnboardingStep?>? _onboardingStepSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final params = GoRouter.of(context).state.uri.queryParameters;
      setState(() {
        final param = params["c"] ?? "1";
        onboardingCompleted = int.tryParse(params["o"] ?? "0") == 1;
        colorWay = int.tryParse(param) ?? 1;
        final name = params["n"]?.trim();
        bleDeviceName = (name == null || name.isEmpty) ? null : name;
        qlv2PairingToken =
            params.containsKey("k") ? (params["k"] ?? "").trim() : null;
        if (qlv2PairingToken != null) {
          _migrationTarget = Devices().getQlv1PrimeBySerial(params["s"]);
        }
      });
      if (GoRouter.of(context).state.extra is bool) {
        onboardingCompleted = GoRouter.of(context).state.extra as bool;
      }
      if (_migrationTarget != null) {
        unawaited(_connectToPrime());
      } else {
        unawaited(_listenForOnboardingSteps());
      }
    });
  }

  Future<void> _listenForOnboardingSteps() async {
    if (ref.read(primeOnboardingStepProvider) ==
        PrimeOnboardingStep.completed) {
      await ref.read(primeOnboardingControllerProvider.notifier).clearSession();
      if (!mounted) return;
      ref.read(onboardingDeviceProvider.notifier).state = null;
    }

    if (!mounted) return;
    _onboardingStepSubscription = ref.listenManual<PrimeOnboardingStep?>(
      primeOnboardingStepProvider,
      (_, next) => _routeFromOnboardingStep(next),
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    _cancelPrimeApproval();
    _onboardingStepSubscription?.close();
    _passportMessagesSubscription?.cancel();
    _connectionMonitorSubscription?.cancel();
    super.dispose();
  }

  StreamSubscription? _connectionMonitorSubscription;

  void _routeFromOnboardingStep(PrimeOnboardingStep? step) {
    if (step != PrimeOnboardingStep.completed || !mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.go(ROUTE_ACCOUNTS_HOME);
    });
  }

  Future<void> _connectToPrime() async {
    if (_connectInFlight) return;
    _connectInFlight = true;
    try {
      await _connectToPrimeOnce();
    } finally {
      _connectInFlight = false;
      if (mounted && _showQlv2Approval) {
        setState(() => _showQlv2Approval = false);
      }
    }
  }

  Future<void> _connectToPrimeOnce() async {
    // Check Bluetooth permissions
    bool isDenied = false;
    if (Platform.isAndroid) {
      await BluetoothManager().getPermissions();
      isDenied = await BluetoothManager.isBluetoothDenied();
    }
    String? bleId;

    if (mounted) {
      // Get the initial bleId from the router (if available)
      bleId = GoRouter.of(context).state.uri.queryParameters["p"];
      if (GoRouter.of(context).state.uri.queryParameters["p"] == null &&
          _bleIdCache != null) {
        bleId = _bleIdCache;
      }
      _bleIdCache = bleId;
    }

    if (isDenied && mounted) {
      // Navigate to the permission denied screen and wait for result
      final result = await context.pushNamed(
        ONBOARD_BLUETOOTH_DENIED,
        queryParameters: {"p": bleId ?? ""},
      );

      // If user provided a bleId, use it; else exit
      if (result is String) {
        bleId = result;
      } else {
        return;
      }
    }

    if (!mounted) return;

    setState(() {
      bleConnectState = BleConnectState.connecting;
    });

    try {
      if (_migrationTarget case final target?) {
        await _migrateToQlv2(target, bleId ?? "");
        return;
      }
      if (bleMacRegex.hasMatch(bleId ?? "")) {
        if (Platform.isIOS) {
          // On iOS, the system manages BLE accessories via the EAAccessory
          // framework. We first check if the device is already connected as a
          // system accessory before initiating a new setup flow.
          final connectedDevices = await BluetoothChannel().getAccessories();
          BleDeviceInfo? matchedDevice;

          // Find if there an accessory that hasn't been paired with Envoy yet.
          // this is usually case when user has already gone through the setup flow but didn't complete pairing
          for (final device in connectedDevices) {
            final isAlreadyPaired = Devices().getPrimeDevices.any(
                  (paired) =>
                      paired.bleId == device.peripheralId ||
                      paired.peripheralId == device.peripheralId,
                );
            if (!isAlreadyPaired) {
              matchedDevice = device;
              break;
            }
          }
          if (matchedDevice == null) {
            // No matching accessory found — trigger the iOS accessory setup
            // flow which will prompt the user to pair a new device.
            _onboardingDevice = await BluetoothChannel().setupBle(
              bleId ?? "",
              colorWay,
              deviceName: bleDeviceName,
            );
          } else if (matchedDevice.peripheralName
              .toLowerCase()
              .contains("prime")) {
            // Accessory is already connected — skip setup and reuse the
            // existing channel directly.
            await BluetoothChannel().prepareDevice(matchedDevice.peripheralId);
            if (!matchedDevice.isConnected) {
              await BluetoothChannel().reconnect(matchedDevice.peripheralId);
            }
            _onboardingDevice =
                BluetoothChannel().getDeviceChannel(matchedDevice.peripheralId);
          } else {
            // Accessory is not connected — trigger setup to establish a new
            // connection with the device.
            _onboardingDevice = await BluetoothChannel().setupBle(
              bleId ?? "",
              colorWay,
              deviceName: bleDeviceName,
            );
          }
        } else {
          // On Android, BLE connection is managed directly without the
          // accessory framework, so we just request permissions and connect.
          await BluetoothManager().getPermissions();
          _onboardingDevice = await BluetoothChannel().setupBle(
            bleId ?? "",
            colorWay,
            deviceName: bleDeviceName,
          );
        }
        ref.read(onboardingDeviceProvider.notifier).state = _onboardingDevice;
        if (_onboardingDevice == null) {
          throw Exception("Got null device when trying to connect to Prime.");
        }
        if (Platform.isAndroid) {
          await Future.delayed(const Duration(seconds: 1));
        }
        await Future.doWhile(
          () async {
            if (_onboardingDevice!.lastDeviceStatus.readyForWrite) {
              return false;
            }
            await Future.delayed(const Duration(milliseconds: 500));
            return true;
          },
        ).timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            throw BleSetupTimeoutException(
                "Timed out waiting for device to be ready for communication.");
          },
        );
        if (!_onboardingDevice!.lastDeviceStatus.readyForWrite && mounted) {
          setState(() {
            bleConnectState = BleConnectState.idle;
          });
          //on ios accessory setup handles connection failures
          if (!Platform.isIOS) {
            throw Exception("Failed to connect to Prime device.");
          }
        }
        if (mounted && _onboardingDevice!.lastDeviceStatus.readyForWrite) {
          setState(() {
            bleConnectState = BleConnectState.connected;
          });
          if (context.mounted && mounted) {
            final token = qlv2PairingToken;
            if (selectPrimeQrProtocol(token) == PrimeQrProtocolSelection.qlV1) {
              await setOnboardingPrimeQlv1Session(
                container: ProviderScope.containerOf(context),
                device: _onboardingDevice!,
              );
              if (!mounted) return;
              showQLScanner(context);
            } else {
              await _pairWithPrimeQlv2(context, token!);
            }
          }
        }
      } else {
        throw Exception("Invalid Prime Serial");
      }
    } catch (e, stack) {
      String message = switch (e) {
        QLV2PairingCancellationIncomplete() =>
          S().onboarding_bluetoothApproval_dismissOnPassport,
        TimeoutException() when qlv2PairingToken != null =>
          S().onboarding_bluetoothApproval_timeout,
        _ => S().onboarding_modalBluetoothUnableConnect_content,
      };
      if (e is PlatformException) {
        if (e.code == "BLUETOOTH_DISABLED") {
          final bool? allowed = await BluetoothChannel().requestEnableBle();
          if (allowed == true) {
            return _connectToPrimeOnce();
          } else {
            message = "Unable to connect to device, Error code ${e.code}";
          }
        } else {
          message = S().onboarding_modalBluetoothUnableConnect_content;
        }
      }
      if (mounted) {
        setState(() {
          bleConnectState = BleConnectState.idle;
        });

        //handle specific errors
        if (e is BleSetupException) {
          message = S().onboarding_modalBluetoothUnableConnect_content;
        }

        showEnvoyDialog(
          context: context,
          dismissible: true,
          dialog: EnvoyPopUp(
            icon: EnvoyIcons.alert,
            typeOfMessage: PopUpState.warning,
            showCloseButton: false,
            content: message,
            title: S().onboarding_modalBluetoothUnableConnect_header,
            primaryButtonLabel: S().component_retry,
            secondaryButtonLabel: S().component_dismiss,
            onSecondaryButtonTap: (BuildContext context) {
              Navigator.pop(context);
            },
            onPrimaryButtonTap: (BuildContext context) async {
              Navigator.pop(context);
              _connectToPrime();
            },
          ),
        );
        kPrint(e, stackTrace: stack);
        EnvoyReport().log("BleConnect", e.toString(), stackTrace: stack);
      }
    }
  }

  void showQLScanner(BuildContext context) async {
    final qrDecoder = await getQrDecoder();

    if (!context.mounted) return;

    await showScannerDialog(
      infoType: QrIntentInfoType.prime,
      context: context,
      onBackPressed: (ctx) {
        if (ctx.mounted) Navigator.pop(ctx);
      },
      decoder: PrimeQlPayloadDecoder(
        decoder: qrDecoder,
        refreshDecoder: getQrDecoder,
        onScan: (XidDocument payload) async {
          // TODO: process XidDocument for connection
          if (!context.mounted) return;

          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          await Future.delayed(const Duration(milliseconds: 200));

          if (!onboardingCompleted) {
            await pairWithPrime(payload);
            if (!context.mounted) return;
            context.goNamed(ONBOARD_PRIME_PAIR);
          } else {
            if (context.mounted) {
              context.goNamed(ONBOARD_REPAIRING);
            }
            await Future.delayed(const Duration(milliseconds: 400));
            await pairWithPrime(payload);
          }
        },
      ),
    );
  }

  bool canPop = false;

  @override
  Widget build(BuildContext context) {
    if (_showQlv2Approval) {
      return WalletSetupSuccess(
        isPrimeWallet: true,
        waitingForPrimeApproval: true,
        onCancelPrimeApproval:
            _cancelQlv2Approval == null ? null : _cancelPrimeApproval,
      );
    }
    if (_migrationTarget == null) {
      startBluetoothDisconnectionListener(context, ref);
    }
    //TODO: update copy based on s.syncToCloud
    // bool enabledMagicBackup = s.syncToCloud;
    return PopScope(
      canPop: canPop || _migrationTarget != null,
      onPopInvokedWithResult: (didPop, result) async {
        if (_migrationTarget != null) return;
        final providerScope = ProviderScope.containerOf(context);
        final onboardingQlConnection =
            providerScope.read(onboardingDeviceProvider);
        try {
          if (Platform.isIOS && onboardingQlConnection?.deviceId != null) {
            final removed = await BluetoothChannel()
                .removeAccessory(onboardingQlConnection!.deviceId);
            if (removed) {
              await onboardingQlConnection.disconnect();
            } else {
              setState(() {
                canPop = false;
              });
              return;
            }
            setState(() {
              canPop = removed;
            });
          }
        } catch (e, stack) {
          EnvoyReport().log("onboard_prime_ble", "Error during disconnect: $e",
              stackTrace: stack);
        }
      },
      child: EnvoyPatternScaffold(
        gradientHeight: 1.8,
        appBar: AppBar(
          elevation: 0,
          toolbarHeight: kToolbarHeight,
          backgroundColor: Colors.transparent,
          leading: CupertinoNavigationBarBackButton(
            color: Colors.white,
            onPressed: () {
              context.pop();
              return;
            },
          ),
          automaticallyImplyLeading: false,
        ),
        header: Transform.translate(
          offset: const Offset(0, 70),
          child: TweenAnimationBuilder(
            duration: const Duration(milliseconds: 600),
            tween: Tween<double>(end: 1.0, begin: 0.0),
            curve: Curves.decelerate,
            builder: (context, value, child) {
              return Opacity(opacity: value, child: child);
            },
            child: Hero(
              tag: "hero_prime_devices",
              child: Image.asset(
                "assets/images/prime_bluetooth_shield.png",
                alignment: Alignment.bottomCenter,
                width: MediaQuery.of(context).size.width * 0.8,
                height: 320,
              ),
            ),
          ),
        ),
        shield: PageTransitionSwitcher(
          transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
            return SharedAxisTransition(
              fillColor: Colors.transparent,
              animation: primaryAnimation,
              secondaryAnimation: secondaryAnimation,
              transitionType: SharedAxisTransitionType.vertical,
              child: child,
            );
          },
          child: quantumLinkIntro(context),
        ),
      ),
    );
  }

  Widget quantumLinkIntro(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: EnvoySpacing.medium2,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: EnvoySpacing.large1),
                  Text(
                    S().onboarding_bluetoothIntro_header,
                    textAlign: TextAlign.center,
                    style: EnvoyTypography.heading.copyWith(
                      color: EnvoyColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: EnvoySpacing.medium1),
                  Text(
                    S().onboarding_bluetoothIntro_content,
                    style: EnvoyTypography.info.copyWith(
                      color: EnvoyColors.contentSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: EnvoySpacing.medium1,
            right: EnvoySpacing.medium1,
            bottom: EnvoySpacing.medium1,
            top: EnvoySpacing.small,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EnvoyButton(
                S().component_learnMore,
                type: EnvoyButtonTypes.tertiary,
                onTap: () {
                  launchUrl(
                    Uri.parse("https://docs.foundation.xyz/prime/quantumlink"),
                  );
                },
              ),
              const SizedBox(height: EnvoySpacing.small),
              Opacity(
                opacity: (bleConnectState == BleConnectState.invalidId ||
                        bleConnectState == BleConnectState.connecting)
                    ? 0.5
                    : 1,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Opacity(
                      opacity: bleConnectState == BleConnectState.connecting
                          ? 0.5
                          : 1,
                      child: EnvoyButton(
                        S().onboarding_bluetoothIntro_connect,
                        enabled:
                            bleConnectState != BleConnectState.connecting &&
                                bleConnectState != BleConnectState.invalidId,
                        onTap: () {
                          _connectToPrime();
                        },
                      ),
                    ),
                    if (bleConnectState == BleConnectState.connecting)
                      const CupertinoActivityIndicator(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<bool> pairWithPrime(XidDocument payload) async {
    return await _onboardingDevice?.pair(payload) ?? false;
  }

  Future<void> _migrateToQlv2(Device target, String qrBleId) async {
    final invite = decodeQlv2PairingInvite(qlv2PairingToken!);
    final bluetooth = BluetoothChannel();
    final id = Platform.isIOS ? target.peripheralId : target.bleId;
    final pausedConnections = <QLConnection>[];
    QLConnection? connection;
    QLV2ProtocolHandler? handler;
    var saved = false;
    try {
      try {
        if (id.isEmpty) throw BleSetupException('Missing saved BLE identifier');
        await bluetooth.prepareDevice(id);
        if (!mounted) return;
        final savedConnection = target.qlConnection();
        await savedConnection.beginQlv2Migration();
        pausedConnections.add(savedConnection);
        final status = await savedConnection.getCurrentDeviceStatus();
        if (!status.connected &&
            savedConnection.lastDeviceStatus.type !=
                BluetoothConnectionEventType.connectionAttempt) {
          await bluetooth.reconnect(id).timeout(const Duration(seconds: 10));
        }
        await _waitForMigrationBle(savedConnection);
        connection = savedConnection;
      } on Exception {
        if (!Platform.isIOS || !mounted || !bleMacRegex.hasMatch(qrBleId)) {
          rethrow;
        }
        connection = await bluetooth.setupBle(
          qrBleId,
          colorWay,
          deviceName: bleDeviceName,
        );
        await connection.beginQlv2Migration();
        pausedConnections.add(connection);
        await _waitForMigrationBle(connection);
      }

      if (!mounted) return;
      handler = await QLV2ProtocolHandler.create(
        transport: connection,
        autoConnect: false,
      );
      if (!mounted) return;
      connection.v2Handler = handler;
      if (!await _pairWithQlv2Approval(
        handler,
        invite,
        pairingTimeout: const Duration(seconds: 30),
      )) {
        return;
      }
      final details = await handler.fetchPassportDetailsAfterPairing();
      if (!mounted) return;
      await saveCompletedQlv2PassportDevice(
        device: connection,
        handler: handler,
        passportDetails: details,
        replacingQlv1: target,
      );
      saved = true;
      if (!mounted) return;
      ref.read(onboardingDeviceProvider.notifier).state = connection;
      context.goNamed(ONBOARD_REPAIRING);
    } finally {
      if (!saved && handler != null) {
        if (connection?.v2Handler == handler) {
          connection!.v2Handler = null;
        } else {
          handler.dispose();
        }
      }
      for (final paused in pausedConnections) {
        paused.endQlv2Migration();
      }
    }
  }

  Future<void> _waitForMigrationBle(QLConnection connection) async {
    await connection.deviceStatusStream
        .firstWhere((status) => status.readyForWrite)
        .timeout(const Duration(seconds: 10));
  }

  Future<void> _pairWithPrimeQlv2(
    BuildContext context,
    String pairingToken,
  ) async {
    final device = _onboardingDevice;
    if (device == null) {
      throw StateError('No onboarding device available for QL v2 pairing.');
    }

    QLV2ProtocolHandler? handler;
    var handedOff = false;
    try {
      final invite = decodeQlv2PairingInvite(pairingToken);
      handler = await QLV2ProtocolHandler.create(
        transport: device,
        autoConnect: false,
      );
      if (!context.mounted) {
        handler.dispose();
        return;
      }
      kPrint(
        "[PrimeOnboarding] QL v2 QR mode: repair=$onboardingCompleted",
      );
      await setOnboardingPrimeQlv2Session(
        container: ProviderScope.containerOf(context),
        device: device,
        handler: handler,
        isRepair: onboardingCompleted,
      );
      if (!context.mounted || !await _pairWithQlv2Approval(handler, invite)) {
        return;
      }
      final alreadyOnboarded = await prepareQlv2PassportDeviceAfterPairing(
        device: device,
        handler: handler,
      );

      if (alreadyOnboarded) {
        stopOnboardingPrimeQlv2Scope(device);
        if (context.mounted) context.goNamed(ONBOARD_REPAIRING);
      } else if (context.mounted) {
        if (onboardingCompleted) {
          await setOnboardingPrimeQlv2Session(
            container: ProviderScope.containerOf(context),
            device: device,
            handler: handler,
          );
        }
        if (context.mounted) context.goNamed(ONBOARD_PRIME_PAIR);
      }
      handedOff = true;
    } finally {
      if (!handedOff) {
        if (handler != null && device.v2Handler == handler) {
          device.v2Handler = null;
        } else {
          handler?.dispose();
        }
        if (context.mounted) {
          await ProviderScope.containerOf(context)
              .read(primeOnboardingControllerProvider.notifier)
              .clearSession();
        }
      }
    }
  }

  Future<bool> _pairWithQlv2Approval(
    QLV2ProtocolHandler handler,
    Uint8List invite, {
    Duration? pairingTimeout,
  }) async {
    final cancellation = Completer<void>();
    setState(() {
      _showQlv2Approval = true;
      _cancelQlv2Approval = cancellation;
    });
    try {
      final approved = await handler.pairWithApproval(
        invite,
        cancelled: cancellation.future,
        pairingTimeout: pairingTimeout,
      );
      if (!approved && mounted) {
        setState(() => bleConnectState = BleConnectState.idle);
      }
      return approved && mounted;
    } finally {
      if (mounted) {
        setState(() => _cancelQlv2Approval = null);
      }
    }
  }

  void _cancelPrimeApproval() {
    final cancellation = _cancelQlv2Approval;
    if (cancellation != null && !cancellation.isCompleted) {
      cancellation.complete();
    }
  }

  Future<void> showCommunicationModal(BuildContext context) async {
    if (!context.mounted) return;

    showEnvoyDialog(
      context: context,
      dismissible: false,
      dialog: QuantumLinkCommunicationInfo(
        onContinue: () async {
          showQLScanner(context);
        },
      ),
    );
  }
}

//TODO: QL intro implmenentation
//TODO: implement platform specific copy with appropriate
class QuantumLinkCommunicationInfo extends StatefulWidget {
  final GestureTapCallback onContinue;

  const QuantumLinkCommunicationInfo({super.key, required this.onContinue});

  @override
  State<QuantumLinkCommunicationInfo> createState() =>
      _QuantumLinkCommunicationInfoState();
}

class _QuantumLinkCommunicationInfoState
    extends State<QuantumLinkCommunicationInfo> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      //TODO: test for different sizes
      height: 550,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: EnvoySpacing.medium2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: EnvoySpacing.medium1),
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
            const Padding(padding: EdgeInsets.all(EnvoySpacing.small)),
            Column(
              children: [
                SvgPicture.asset(
                  "assets/images/bluetooth_communication_info.svg",
                  height: 100,
                ),
                const Padding(padding: EdgeInsets.all(EnvoySpacing.xs)),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: EnvoySpacing.small,
                    horizontal: EnvoySpacing.xs,
                  ),
                  child: Text(
                    //TODO: copy update
                    "The Communication is Secured",
                    textAlign: TextAlign.center,
                    style: EnvoyTypography.info,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: EnvoySpacing.small,
                    horizontal: EnvoySpacing.medium1,
                  ),
                  child: Container(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height *
                          0.6, // max size of PageView
                    ),
                    child: SingleChildScrollView(
                      child: ExpandablePageView(
                        controller: _pageController,
                        children: [
                          LinkText(
                            text: Platform.isAndroid
                                ? S()
                                    .wallet_security_modal_1_4_android_subheading
                                : S().wallet_security_modal_1_4_ios_subheading,
                            linkStyle: EnvoyTypography.info.copyWith(
                              color: EnvoyColors.accentPrimary,
                            ),
                            onTap: () => launchUrl(
                              Uri.parse(
                                Platform.isAndroid
                                    ? "https://developer.android.com/guide/topics/data/autobackup"
                                    : "https://support.apple.com/en-us/HT202303",
                              ),
                            ),
                          ),
                          Text(
                            S().backups_erase_wallets_and_backups_modal_2_2_subheading,
                            textAlign: TextAlign.center,
                            style: EnvoyTypography.info,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                DotsIndicator(totalPages: 2, pageController: _pageController),
              ],
            ),
            OnboardingButton(
              type: EnvoyButtonTypes.tertiary,
              label: S().component_cancel,
              onTap: () {
                context.pop(context);
              },
            ),
            OnboardingButton(
              type: EnvoyButtonTypes.primaryModal,
              label: S().component_continue,
              onTap: () {
                context.pop();
                widget.onContinue();
              },
            ),
            const Padding(padding: EdgeInsets.all(EnvoySpacing.small)),
          ],
        ),
      ),
    );
  }
}

class OnboardBluetoothDenied extends StatelessWidget {
  const OnboardBluetoothDenied({super.key});

  @override
  Widget build(BuildContext context) {
    return EnvoyPatternScaffold(
      gradientHeight: 1.8,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: kToolbarHeight,
        backgroundColor: Colors.transparent,
        leading: CupertinoNavigationBarBackButton(
          color: Colors.white,
          onPressed: () {
            context.pop();
            return;
          },
        ),
        automaticallyImplyLeading: false,
      ),
      header: Transform.translate(
        offset: const Offset(0, 70),
        child: TweenAnimationBuilder(
          duration: const Duration(milliseconds: 600),
          tween: Tween<double>(end: 1.0, begin: 0.0),
          curve: Curves.decelerate,
          builder: (context, value, child) {
            return Opacity(opacity: value, child: child);
          },
          child: Image.asset(
            "assets/images/bluetooth_shield_denied.png",
            alignment: Alignment.bottomCenter,
            width: MediaQuery.of(context).size.width * 0.8,
            height: 320,
          ),
        ),
      ),
      shield: PageTransitionSwitcher(
        transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
          return SharedAxisTransition(
            fillColor: Colors.transparent,
            animation: primaryAnimation,
            secondaryAnimation: secondaryAnimation,
            transitionType: SharedAxisTransitionType.vertical,
            child: child,
          );
        },
        child: bluetoothPermission(context),
      ),
    );
  }

  Widget bluetoothPermission(BuildContext context) {
    return Column(
      children: [
        Flexible(
          child: Container(
            constraints: const BoxConstraints(minHeight: 300),
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  vertical: EnvoySpacing.medium3,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: EnvoySpacing.medium1,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        S().onboarding_bluetoothDisabled_header,
                        textAlign: TextAlign.center,
                        style: EnvoyTypography.body.copyWith(
                          fontSize: 20,
                          color: EnvoyColors.gray1000,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: EnvoySpacing.medium2),
                      Text(
                        S().onboarding_bluetoothDisabled_content,
                        style: EnvoyTypography.info.copyWith(
                          color: EnvoyColors.inactiveDark,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: EnvoySpacing.medium1,
            right: EnvoySpacing.medium1,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              EnvoyButton(
                S().component_learnMore,
                type: EnvoyButtonTypes.tertiary,
                onTap: () {
                  launchUrl(
                    Uri.parse("https://docs.foundation.xyz/prime/quantumlink"),
                  );
                },
              ),
              const SizedBox(height: EnvoySpacing.small),
              EnvoyButton(
                S().onboarding_bluetoothDisabled_enable,
                onTap: () {
                  context.pop();
                  openAppSettings();
                },
              ),
              const SizedBox(height: EnvoySpacing.small),
            ],
          ),
        ),
      ],
    );
  }
}
