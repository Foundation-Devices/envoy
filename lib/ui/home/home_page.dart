// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/account/envoy_transaction.dart';
import 'package:envoy/account/sync_manager.dart';
import 'package:envoy/ui/home/prime_ql_unpair_dialog.dart';
import 'package:envoy/business/connectivity_manager.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/notifications.dart';
import 'package:envoy/business/server.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/background.dart';
import 'package:envoy/ui/components/bottom_navigation.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/home/cards/accounts/accounts_card.dart';
import 'package:envoy/ui/home/cards/accounts/detail/account_card.dart';
import 'package:envoy/ui/home/cards/accounts/detail/coins/coins_state.dart';
import 'package:envoy/ui/home/cards/accounts/spend/coin_selection_overlay.dart';
import 'package:envoy/ui/home/home_state.dart';
import 'package:envoy/ui/home/migration_dialogs.dart';
import 'package:envoy/ui/home/top_bar_home.dart';
import 'package:envoy/ui/lock/session_manager.dart';
import 'package:envoy/ui/migrations/migration_manager.dart';
import 'package:envoy/ui/onboard/prime/firmware_update/prime_firmware_reboot_dialog.dart';
import 'package:envoy/ui/onboard/prime/firmware_update/prime_fw_update_state.dart';
import 'package:envoy/ui/onboard/prime/prime_routes.dart';
import 'package:envoy/ui/onboard/prime/state/ble_onboarding_state.dart';
import 'package:envoy/ui/routes/accounts_router.dart';
import 'package:envoy/ui/routes/route_state.dart';
import 'package:envoy/ui/onboard/prime/prime_routes.dart'
    show ONBOARD_PRIME_FIRMWARE_UPDATE;
import 'package:envoy/ui/shield.dart';
import 'package:envoy/ui/state/accounts_state.dart';
import 'package:envoy/ui/state/home_page_state.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/tor_warning.dart';
import 'package:envoy/ui/widgets/blur_dialog.dart';
import 'package:envoy/ui/widgets/toast/envoy_toast.dart';
import 'package:envoy/ui/widgets/tutorial_page.dart';
import 'package:envoy/util/amount.dart';
import 'package:envoy/util/app_store_url.dart';
import 'package:envoy/util/console.dart';
import 'package:envoy/util/easing.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/ui/routes/routes.dart';

final _fullScreenProvider = Provider((ref) {
  bool fullScreen = ref.watch(hideBottomNavProvider);
  Set selections = ref.watch(coinSelectionStateProvider);
  return fullScreen || selections.isNotEmpty;
});

//called once and result will be cached.
final currentVersionDeprecatedProvider = FutureProvider<bool>((ref) {
  return Server().checkForForceUpdate();
});

bool isCurrentlyOnboarding = false;

class HomePageNotification extends Notification {
  final String? title;
  final Function()? leftFunction;
  final Function()? rightFunction;

  final IconData? rightFunctionIcon;

  final Widget? optionsWidget;

  final bool modal;
  final bool showOptions;

  const HomePageNotification({
    this.title,
    this.leftFunction,
    this.rightFunction,
    this.optionsWidget,
    this.rightFunctionIcon,
    this.modal = false,
    this.showOptions = false,
  });
}

class HomePage extends ConsumerStatefulWidget {
  final StatefulNavigationShell mainNavigationShell;

  const HomePage({super.key, required this.mainNavigationShell});

  @override
  ConsumerState<HomePage> createState() => HomePageState();
}

class HomePageState extends ConsumerState<HomePage>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  final Map<String, bool> transactionIdExpandedState = {};
  bool _backgroundShown = false;
  final bool _modalShown = false;
  final List<StreamSubscription> _subscriptions = [];
  double _cachedBottomInset = 0;
  int _bottomInsetRetries = 0;
  final int _maxBottomInsetRetries = 3;

  final _optionsKey = GlobalKey();
  final bool _optionsShown = false;
  double _optionsHeight = 0;
  final backButtonDispatcher = RootBackButtonDispatcher();

  Function()? _rightAction;

  IconData? _rightActionIcon;

  final _animationsDuration = const Duration(milliseconds: 350);

  Timer? _torWarningTimer;
  bool _torWarningDisplayedMoreThan5minAgo = true;

  bool _navBarSuppressed = false;
  double _navBarFadeOpacity = 1.0;

  Timer? _serverDownWarningTimer;
  bool _serverDownWarningDisplayedMoreThan5minAgo = true;
  Timer? _backupWarningTimer;
  bool _backupWarningDisplayedMoreThan2minAgo = true;
  PrimeFirmwareHomeAction? _primeFirmwareHomeAction;

  void _resetTorWarningTimer() async {
    _torWarningTimer = Timer.periodic(const Duration(minutes: 5), (_) async {
      _torWarningDisplayedMoreThan5minAgo = true;
    });
  }

  void _resetServerDownWarningTimer() {
    _serverDownWarningTimer = Timer.periodic(const Duration(minutes: 5), (
      _,
    ) async {
      _serverDownWarningDisplayedMoreThan5minAgo = true;
    });
  }

  void _resetBackupWarningTimer() {
    _backupWarningTimer = Timer.periodic(const Duration(minutes: 2), (_) {
      _backupWarningDisplayedMoreThan2minAgo = true;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkPrimeFirmwareRebootAction();

    /// env-2049-shield-does-not-return-to-original-place

    // If already cached, do nothing
    if (_cachedBottomInset > 0) return;

    final bottomInset = MediaQuery.of(context).viewPadding.bottom;

    if (bottomInset > 0) {
      _cachedBottomInset = bottomInset; // 3-button nav
    } else if (_bottomInsetRetries < _maxBottomInsetRetries) {
      _bottomInsetRetries++;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {}); // trigger another didChangeDependencies
        }
      });
    } else {
      _cachedBottomInset = 12; // Gesture-based nav bar
    }
  }

  void _checkPrimeFirmwareRebootAction() {
    final state = GoRouterState.of(context);
    final action = switch (state.extra) {
      final PrimeFirmwareHomeAction action
          when state.uri.path == ROUTE_ACCOUNTS_HOME =>
        action,
      _ => null,
    };
    if (action == _primeFirmwareHomeAction) return;
    _primeFirmwareHomeAction = action;
    if (action == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _primeFirmwareHomeAction == action) {
        unawaited(showPrimeFirmwareRebootDialog(context, ref, action));
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    MigrationManager().resetMigrationPrefs();
    _resetTorWarningTimer();
    _resetServerDownWarningTimer();
    _resetBackupWarningTimer();

    final isNewExpiredBuyTxAvailableSub = isNewExpiredBuyTxAvailable.stream
        .listen((List<EnvoyTransaction> expiredBuyTx) {
      if (mounted && expiredBuyTx.isNotEmpty) {
        _notifyAboutRemovedRampTx(expiredBuyTx, context);
      }
    });
    _subscriptions.add(isNewExpiredBuyTxAvailableSub);

    Future.delayed(const Duration(milliseconds: 10), () {
      ///register for back button press
      backButtonDispatcher.takePriority();
      backButtonDispatcher.addCallback(_handleHomePageBackPress);
    });

    SyncManager().onFullScanFinished((account, success) {
      if (!mounted) return;
      _notifyAboutAccRescanFinishedToast(account, success: success);
    });

    // Home is there for the lifetime of the app so no need to dispose stream
    final connectivitySub = ConnectivityManager().events.stream.listen((event) {
      // If Tor is broken surface a warning
      if (event == ConnectivityManagerEvent.torConnectedDoesntWork ||
          event == ConnectivityManagerEvent.foundationServerDown) {
        bool isOnboarded =
            LocalStorage().prefs.getBool(PREFS_ONBOARDED) ?? false;
        if (_torWarningDisplayedMoreThan5minAgo &&
            Settings().usingTor &&
            ConnectivityManager().torEnabled &&
            isOnboarded &&
            !isCurrentlyOnboarding &&
            mounted) {
          _notifyAboutTor();
          _torWarningDisplayedMoreThan5minAgo = false;
        }
      }

      if (event == ConnectivityManagerEvent.foundationServerDown &&
          _serverDownWarningDisplayedMoreThan5minAgo &&
          mounted) {
        _notifyAboutFoundationServerDown();
        _serverDownWarningDisplayedMoreThan5minAgo = false;
      }
    });
    _subscriptions.add(connectivitySub);

    final secureWalletPromptSub = EnvoyStorage()
        .isPromptDismissed(DismissiblePrompt.secureWallet)
        .listen((dismissed) {
      // if is not dismissed listen balance
      if (!dismissed) {
        NgAccountManager()
            .isAccountBalanceHigherThanUsd1000Stream
            .stream
            .listen((event) {
          if (ref.read(homePageTabProvider) != HomePageTabState.accounts) {
            return;
          }

          final currentAccount =
              ref.read(homePageAccountsProvider).currentAccount;

          if (currentAccount != null &&
              currentAccount.wallet.hot &&
              currentAccount.wallet.network == WalletNetwork.Mainnet) {
            _notifyAboutHighBalance();
          }
        });
      }
    });
    _subscriptions.add(secureWalletPromptSub);

    final backupCompletedSub = EnvoySeed().backupCompletedStream.stream.listen((
      bool success,
    ) {
      if (_backupWarningDisplayedMoreThan2minAgo && mounted) {
        _displayBackupToast(success);
        _backupWarningDisplayedMoreThan2minAgo = false;
      }
    });
    _subscriptions.add(backupCompletedSub);
    //fixme: use a provider to check the status
    final newAppVersionAvailableSub = isNewAppVersionAvailable.stream
        .asBroadcastStream()
        .listen((String newVersion) {
      if (mounted) {
        _notifyAboutNewAppVersion(newVersion);
      }
    });
    _subscriptions.add(newAppVersionAvailableSub);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final router = Navigator.of(context);
      SessionManager().bind(router);
      notifyAboutNetworkMigrationDialog(context);
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          _showTutorialIfNeeded(context);
        }
      });
    });
  }

  void _checkUpdatesAndNotify() {
    ref.listen(currentVersionDeprecatedProvider, (previous, next) {
      if (next.hasValue && next.value == true) {
        showForceUpdateDialog();
      }
    });
  }

  void _notifyAboutRemovedRampTx(
    List<EnvoyTransaction> expiredTransactions,
    context,
  ) async {
    bool dismissed = await EnvoyStorage().checkPromptDismissed(
      DismissiblePrompt.buyTxWarning,
    );

    if (!dismissed && context.mounted) {
      showEnvoyPopUp(
        context,
        title: S().replaceByFee_modal_deletedInactiveTX_ramp_heading,
        S().replaceByFee_modal_deletedInactiveTX_ramp_subheading,
        S().send_keyboard_address_confirm,
        customWidget: RemovedBuyTransactionsList(
          expiredTransactions: expiredTransactions,
          transactionIdExpandedState: transactionIdExpandedState,
        ),
        (BuildContext context) {
          Navigator.pop(context);
          isNewExpiredBuyTxAvailable.add([]); // reset stream after pop
        },
        learnMoreText: S().contactRampForSupport,
        onLearnMore: () {
          launchUrl(
            Uri.parse(
              "https://support.ramp.network/en/collections/6690-customer-support-help-center",
            ),
          );
        },
        icon: EnvoyIcons.info,
        checkBoxText: S().component_dontShowAgain,
        checkedValue: dismissed,
        onCheckBoxChanged: (checkedValue) {
          if (checkedValue) {
            EnvoyStorage().addPromptState(DismissiblePrompt.buyTxWarning);
          } else {
            EnvoyStorage().removePromptState(DismissiblePrompt.buyTxWarning);
          }
        },
      );
    }
  }

  void _notifyAboutNewAppVersion(String newVersion) {
    if (context.mounted) {
      EnvoyToast(
        backgroundColor: Colors.lightBlue,
        replaceExisting: true,
        message: S().toast_newEnvoyUpdateAvailable,
        icon: const EnvoyIcon(
          EnvoyIcons.info,
          color: EnvoyColors.accentPrimary,
        ),
        actionButtonText: S().component_update,
        onActionTap: () {
          EnvoyToast.dismissPreviousToasts(context);
          launchUrlString(getAppStoreUrl());
        },
      ).show(context);
    }
    isNewAppVersionAvailable.close();
  }

  void _notifyAboutTor() {
    if (context.mounted) {
      EnvoyToast(
        backgroundColor: Colors.lightBlue,
        replaceExisting: true,
        message: S().tor_connectivity_toast_warning,
        icon: const EnvoyIcon(
          EnvoyIcons.info,
          color: EnvoyColors.accentPrimary,
        ),
        actionButtonText: S().component_learnMore,
        onActionTap: () {
          EnvoyToast.dismissPreviousToasts(context);
          showEnvoyDialog(dialog: const TorWarning(), context: context);
        },
      ).show(context);
    }
  }

  void _notifyAboutAccRescanFinishedToast(EnvoyAccount account,
      {required bool success}) {
    if (context.mounted) {
      EnvoyToast(
        backgroundColor: Colors.lightBlue,
        replaceExisting: true,
        duration: const Duration(seconds: 3),
        message: success
            ? S().rescanAccount_toast_rescanningSuccessful(account.name)
            : S().rescanAccount_toast_rescanningFailed(account.name),
        icon: EnvoyIcon(
          success ? EnvoyIcons.info : EnvoyIcons.alert,
          color:
              success ? EnvoyColors.accentPrimary : EnvoyColors.accentSecondary,
        ),
      ).show(context);
    }
  }

  void _notifyAboutFoundationServerDown() {
    const isMaestroTest =
        bool.fromEnvironment('IS_MAESTRO_TEST', defaultValue: false);
    if (isMaestroTest) return;
    if (context.mounted) {
      EnvoyToast(
        backgroundColor: Colors.lightBlue,
        replaceExisting: true,
        message: S().toast_foundationServersDown,
        icon: const EnvoyIcon(
          EnvoyIcons.info,
          color: EnvoyColors.accentPrimary,
        ),
        actionButtonText: S().component_retry,
        onActionTap: () {
          EnvoyToast.dismissPreviousToasts(context);
          Settings().switchToNextDefaultServer();
        },
      ).show(context);
    }
  }

  void _displayBackupToast(bool success) {
    if (context.mounted) {
      EnvoyToast(
        backgroundColor: Colors.lightBlue,
        replaceExisting: true,
        duration:
            success ? const Duration(seconds: 4) : const Duration(seconds: 3),
        message: success
            ? S().manual_toggle_on_seed_backup_in_progress_toast_heading
            : S().manualToggleOnSeed_toastHeading_failedText,
        icon: success
            ? const EnvoyIcon(EnvoyIcons.info, color: EnvoyColors.accentPrimary)
            : const EnvoyIcon(
                EnvoyIcons.alert,
                color: EnvoyColors.accentSecondary,
              ),
      ).show(context);
    }
  }

  /// Handle the back button press behavior
  /// true means the back button press is handled and shouldn't be propagated
  Future<bool> _handleHomePageBackPress() async {
    HomePageBackgroundState hpState = ref.read(homePageBackgroundProvider);
    bool optionsVisible = ref.read(homePageOptionsVisibilityProvider);
    if (optionsVisible) {
      return true;
    }
    if (hpState == HomePageBackgroundState.hidden) {
      if (widget.mainNavigationShell.currentIndex != 2) {
        /// navigate to accounts home and consume backpress event
        widget.mainNavigationShell.goBranch(2);
        return true;
      }

      ///if menu is hidden don't do anything, let the back button press propagate
      return false;
    } else {
      ///if sub-menu is shown, go back to main menu otherwise hide menu
      if (hpState != HomePageBackgroundState.menu) {
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.menu;
      } else {
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.hidden;
      }
      return true;
    }
  }

  Future<bool> handleBackgroundBackPressed() async {
    final currentState = ref.read(homePageBackgroundProvider);

    switch (currentState) {
      case HomePageBackgroundState.fiatChooser:
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.settings;
        return false;
      case HomePageBackgroundState.logs:
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.settings;
        return false;
      case HomePageBackgroundState.licence:
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.about;
        return false;
      case HomePageBackgroundState.settings:
      case HomePageBackgroundState.backups:
      case HomePageBackgroundState.support:
      case HomePageBackgroundState.about:
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.menu;

        ref.read(backupPageProvider.notifier).state = false;
        return false;

      case HomePageBackgroundState.menu:
        ref.read(homePageBackgroundProvider.notifier).state =
            HomePageBackgroundState.hidden;
        return false;

      case HomePageBackgroundState.hidden:
        return false;
    }
  }

  void _notifyAboutHighBalance() {
    NgAccountManager().isAccountBalanceHigherThanUsd1000Stream.close();
    showSecurityDialog(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ConnectivityManager().resetFailureCounters();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    SessionManager().remove();
    _torWarningTimer?.cancel();
    _serverDownWarningTimer?.cancel();
    _backupWarningTimer?.cancel();
    isNewExpiredBuyTxAvailable.close();
    backButtonDispatcher.removeCallback(_handleHomePageBackPress);
    for (var subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  void toggleSettings() {
    final background = ref.read(homePageBackgroundProvider.notifier);
    _backgroundShown = !_backgroundShown;
    if (_backgroundShown) {
      background.state = HomePageBackgroundState.menu;
    } else {
      background.state = HomePageBackgroundState.hidden;
    }
  }

  void toggleOptions() {
    ref.read(homePageOptionsVisibilityProvider.notifier).state = !ref.read(
      homePageOptionsVisibilityProvider,
    );
  }

  void showForceUpdateDialog() {
    showEnvoyPopUp(
      context,
      S().accounts_forceUpdate_subheading,
      S().accounts_forceUpdate_cta,
      (context) {
        launchUrlString(getAppStoreUrl());
      },
      title: S().accounts_forceUpdate_heading,
      icon: EnvoyIcons.download,
      dismissible: false,
      showCloseButton: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    _checkUpdatesAndNotify();
    listenForPrimeUnpair(context, ref);

    bool optionsShown = ref.watch(homePageOptionsVisibilityProvider);

    double screenHeight = MediaQuery.of(context).size.height;
    // ignore: unused_local_variable
    double screenWidth = MediaQuery.of(context).size.width;

    double topOffset = MediaQuery.of(context).padding.top;
    double bottomOffset = _cachedBottomInset - 12; // Bottom shield offset
    //double _totalOffset = _topOffset + _bottomOffset;

    double appBarHeight = AppBar().preferredSize.height;
    double topAppBarOffset = appBarHeight + 10;
    double shieldTop = topOffset + topAppBarOffset;
    double shieldTopOptionsShown =
        shieldTop + _optionsHeight; // TODO: This needs to be programmatic

    // With OS navigation buttons (3-button / 2-button, _cachedBottomInset > 40)
    // the shield needs more room at the bottom to clear the button bar.
    // With gesture-only navigation the system inset is much smaller so the
    // shield can extend lower, closing the visible gap below it.
    final bool hasNavButtons = _cachedBottomInset > 40.0;
    double bottomTabBarShieldOffset =
        hasNavButtons ? 15 : (Platform.isAndroid ? 5 : -10);
    double shieldHeight = screenHeight -
        kBottomNavigationBarHeight -
        _cachedBottomInset -
        shieldTop -
        bottomTabBarShieldOffset;

    double shieldHeightModalShown = screenHeight * 0.85 - bottomOffset;
    double shieldHeightOptionsShown = screenHeight * 0.76 - bottomOffset;

    // ignore: unused_local_variable
    double shieldGlowOffset = 30;

    bool modalShown = ref.watch(_fullScreenProvider);
    bool fullScreen = ref.watch(fullscreenHomePageProvider);

    HomePageBackgroundState homepageBackDropState = ref.watch(
      homePageBackgroundProvider,
    );

    _backgroundShown = homepageBackDropState != HomePageBackgroundState.hidden;
    Widget background = ref.watch(backdropWidgetProvider);

    HomeShellOptions? homeShellOptions = ref.watch(homeShellOptionsProvider);

    Widget? optionsWidget = homeShellOptions?.optionsWidget;

    Widget options = Container(key: _optionsKey, child: optionsWidget);

    ref.listen(homeShellOptionsProvider, (previous, next) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        setState(() {
          _optionsHeight = _optionsKey.currentContext?.size!.height ?? 0;
        });
      });
    });

    ref.listen(homePageBackgroundProvider, (previous, next) {
      if (next == HomePageBackgroundState.hidden &&
          previous != HomePageBackgroundState.hidden) {
        // Menu closing — insert the nav bar at opacity 0 immediately …
        setState(() {
          _navBarSuppressed = false;
        });
        // … then animate to opacity 1 on the next frame.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _navBarFadeOpacity = 1.0;
            });
          }
        });
      } else if (next != HomePageBackgroundState.hidden &&
          previous == HomePageBackgroundState.hidden) {
        // Menu opening — remove the nav bar immediately and reset opacity for
        // the next fade-in.
        setState(() {
          _navBarSuppressed = true;
          _navBarFadeOpacity = 0.0;
        });
      }
    });

    ref.listen(primeOnboardingStepProvider, (previous, next) {
      _showTutorialIfNeeded(context);
    });

    ref.listen(settingsUpdateConnectionProvider, (previous, next) {
      kPrint(
        "[PrimeFirmwareNavigation] provider state changed "
        "loading=${next.isLoading} hasValue=${next.hasValue} "
        "hasError=${next.hasError}",
      );
      if (next.hasError) {
        kPrint(
          "[PrimeFirmwareNavigation] provider error=${next.error}",
          stackTrace: next.stackTrace,
        );
      }
      next.whenData((connection) async {
        try {
          final currentPath = ref.read(routePathProvider);
          final savedDevice = connection.getDevice();
          kPrint(
            "[PrimeFirmwareNavigation] received update event "
            "deviceId=${connection.deviceId} currentPath=$currentPath "
            "mounted=$mounted savedDevice=${savedDevice != null} "
            "onboardingComplete=${savedDevice?.onboardingComplete} "
            "protocol=${savedDevice?.protocol} "
            "hasQlv2Handler=${connection.v2Handler != null}",
          );
          if (currentPath.contains(ONBOARD_PRIME_FIRMWARE_UPDATE)) {
            kPrint(
              "[PrimeFirmwareNavigation] update page is already visible; "
              "ignoring duplicate event",
            );
            return;
          }
          final container = ProviderScope.containerOf(context);
          if (savedDevice?.protocol == PrimeConnectionProtocol.qlV2) {
            final handler = connection.v2Handler;
            if (handler == null) {
              kPrint(
                "[PrimeFirmwareNavigation] cannot open update page because "
                "the QL v2 handler is unavailable",
              );
              return;
            }
            kPrint(
              "[PrimeFirmwareNavigation] preparing QL v2 settings update session",
            );
            await setOnboardingPrimeQlv2Session(
              container: container,
              device: connection,
              handler: handler,
              isSettingsUpdate: true,
            );
            kPrint(
              "[PrimeFirmwareNavigation] QL v2 settings update session ready",
            );
          } else {
            kPrint(
              "[PrimeFirmwareNavigation] preparing QL v1 settings update session",
            );
            await setOnboardingPrimeQlv1Session(
              container: container,
              device: connection,
              isSettingsUpdate: true,
            );
            kPrint(
              "[PrimeFirmwareNavigation] QL v1 settings update session ready",
            );
          }
          if (context.mounted) {
            kPrint(
              "[PrimeFirmwareNavigation] opening firmware update page "
              "route=$ONBOARD_PRIME_FIRMWARE_UPDATE",
            );
            context.goNamed(ONBOARD_PRIME_FIRMWARE_UPDATE);
            kPrint(
              "[PrimeFirmwareNavigation] navigation command dispatched",
            );
          } else {
            kPrint(
              "[PrimeFirmwareNavigation] home page was disposed before navigation",
            );
          }
        } catch (error, stackTrace) {
          kPrint(
            "[PrimeFirmwareNavigation] failed to prepare or open update page: "
            "$error",
            stackTrace: stackTrace,
          );
        }
      });
    });

    double shieldTotalTop = _backgroundShown
        ? screenHeight + 20
        : optionsShown
            ? shieldTopOptionsShown
            : shieldTop;

    double shieldTotalHeight = modalShown
        ? shieldHeightModalShown
        : optionsShown
            ? shieldHeightOptionsShown
            : shieldHeight;

    if (fullScreen) {
      shieldTotalTop = AppBarTheme.of(context).toolbarHeight ?? kToolbarHeight;
      shieldTotalHeight = MediaQuery.of(context).size.height * 0.88;
    }

    Widget mainWidget = Material(
      type: MaterialType.transparency,
      child: Shield(child: widget.mainNavigationShell),
    );
    return CoinSelectionOverlay(
      key: coinSelectionOverlayKey,
      child: Scaffold(
          extendBodyBehindAppBar: true,
          resizeToAvoidBottomInset: false,
          appBar: PreferredSize(
              preferredSize: Size.fromHeight(
                  AppBarTheme.of(context).toolbarHeight ?? kToolbarHeight),
              child: IgnorePointer(
                ignoring: fullScreen,
                child: AnimatedOpacity(
                    opacity: fullScreen ? 0.0 : 1.0,
                    duration: _animationsDuration,
                    child: const HomeAppBar(backGroundShown: false)),
              )),
          body: // Something behind
              Stack(
            children: [
              // Main background
              AnimatedPositioned(
                  top: 0,
                  height: screenHeight,
                  left: 0,
                  right: 0,
                  curve: Curves.easeIn,
                  duration: Duration(
                      milliseconds: _animationsDuration.inMilliseconds - 50),
                  child: AppBackground(
                    showRadialGradient: !_backgroundShown,
                  )),
              // Shield
              AnimatedPositioned(
                duration: _animationsDuration,
                top: shieldTotalTop,
                height: shieldTotalHeight,
                left: 5,
                right: 5,
                curve: EnvoyEasing.defaultEasing,
                child: Stack(
                  children: [
                    Hero(
                      tag: "shield",
                      child:
                          Shield(child: Container(color: Colors.transparent)),
                    ),
                    mainWidget,
                  ],
                ),
              ),
              // Tab bar - positioned AFTER Shield so it renders on top
              _navBarSuppressed || (modalShown || optionsShown || fullScreen)
                  ? SizedBox.shrink()
                  : Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: AnimatedOpacity(
                        opacity: _navBarFadeOpacity,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInQuart,
                        child: EnvoyBottomNavigation(
                          onIndexChanged: (selectedIndex) {
                            // ENV-2064: Prevents clunky animation when switching tabs from nested routes.
                            widget.mainNavigationShell.goBranch(
                                widget.mainNavigationShell.currentIndex,
                                initialLocation: true);

                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              widget.mainNavigationShell.goBranch(selectedIndex,
                                  initialLocation: true);
                            });
                          },
                        ),
                      ),
                    ),
              // Options menu - positioned AFTER Shield so it renders on top
              Positioned(
                  top: shieldTop - 20,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                      ignoring: !optionsShown,
                      child: AnimatedOpacity(
                          opacity: optionsShown ? 1.0 : 0.0,
                          duration: _animationsDuration,
                          child: AnimatedSwitcher(
                              duration: _animationsDuration, child: options)))),
              // Variable background (settings menu) - positioned AFTER Shield so it renders on top
              IgnorePointer(
                ignoring: !_backgroundShown,
                child: SafeArea(
                  child: AnimatedSwitcher(
                      duration: _animationsDuration,
                      child: _backgroundShown
                          ? BackButtonListener(
                              key: const ValueKey('settings_menu'),
                              onBackButtonPressed: () {
                                return handleBackgroundBackPressed();
                              },
                              child: background)
                          : Container(key: const ValueKey('empty'))),
                ),
              ),
            ],
          )),
    );
  }

  AbsorbPointer buildRightAction() {
    return AbsorbPointer(
      absorbing: _backgroundShown || _modalShown,
      child: AnimatedOpacity(
        opacity: _backgroundShown || _modalShown ? 0.0 : 1.0,
        duration: _animationsDuration,
        child: AnimatedSwitcher(
          duration: _animationsDuration,
          child: _optionsShown
              ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: toggleOptions,
                )
              : IconButton(
                  icon: Icon(_rightActionIcon, color: Colors.white),
                  onPressed: _rightAction,
                ),
        ),
      ),
    );
  }

  static HomePageState? of(BuildContext context) {
    return context.findAncestorStateOfType<HomePageState>();
  }

  bool _tutorialIsInProgress = false;

  //Show tutorial if needed
  //overlay will be shown only when there are two wallets (hot and prime)
  //and the bluetooth onboarding step 'walletConnected' is completed
  void _showTutorialIfNeeded(BuildContext context) async {
    if (_tutorialIsInProgress) {
      return;
    }
    //wait for user to land on home screen. before showing tutorial
    await Future.delayed(Duration(milliseconds: 600));
    final route = ref.read(routePathProvider);
    //if user moved to diffrent screen, do
    if (route != ROUTE_ACCOUNTS_HOME) {
      return;
    }
    final dismissed = await EnvoyStorage().checkPromptDismissed(
      DismissiblePrompt.primeAccountTutorial,
    );
    if (dismissed) {
      return;
    }
    final accounts = ref
        .read(accountsProvider)
        .where((account) => account.network == Network.bitcoin);

    final hasPrimeAccount = accounts.any((account) {
      final device = Devices().getDeviceBySerial(account.deviceSerial ?? "");
      return device?.type == DeviceType.passportPrime;
    });

    if (accounts.length == 2 && hasPrimeAccount) {
      // make sure there are two wallets hot and prime
      final hasHotWallet = accounts.any((account) => account.isHot);
      if (hasHotWallet) {
        if (context.mounted) {
          _tutorialIsInProgress = true;
          await Navigator.of(context, rootNavigator: true).push(
            PageRouteBuilder(
              opaque: false,
              fullscreenDialog: true,
              pageBuilder: (context, animation, secondaryAnimation) =>
                  AccountTutorialOverlay(accounts: accounts.toList()),
            ),
          );
          _tutorialIsInProgress = false;
        }
      }
    }
  }
}

class ShieldFadeInAnimationCurve extends Curve {
  @override
  double transformInternal(double t) {
    if (t < 0.5) {
      return 0.0;
    } else {
      return (t - 0.5) * 2 * t;
    }
  }
}

class RemovedBuyTransactionsList extends StatefulWidget {
  final List<EnvoyTransaction> expiredTransactions;
  final Map<String, bool> transactionIdExpandedState;

  const RemovedBuyTransactionsList({
    super.key,
    required this.expiredTransactions,
    required this.transactionIdExpandedState,
  });

  @override
  State<RemovedBuyTransactionsList> createState() =>
      _RemovedBuyTransactionsListState();
}

class _RemovedBuyTransactionsListState
    extends State<RemovedBuyTransactionsList> {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 60.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: widget.expiredTransactions.map((tx) {
            bool showTxIdExpanded =
                widget.transactionIdExpandedState[tx.txId] ?? false;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onLongPress: () {
                if (tx is RampTransaction) {
                  copyTxId(context, tx.txId, tx);
                }
              },
              onTap: () {
                if (tx is RampTransaction) {
                  setState(() {
                    widget.transactionIdExpandedState[tx.txId] =
                        !showTxIdExpanded;
                  });
                }
              },
              child: TweenAnimationBuilder<double>(
                curve: EnvoyEasing.easeInOut,
                tween: Tween<double>(begin: 0, end: showTxIdExpanded ? 1 : 0),
                duration: const Duration(milliseconds: 200),
                builder: (context, value, child) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: EnvoySpacing.xs),
                    child: Text(
                      truncateWithEllipsisInCenter(
                        tx.txId,
                        lerpDouble(16, tx.txId.length, value)!.toInt(),
                      ),
                      style: EnvoyTypography.body.copyWith(
                        color: EnvoyColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
