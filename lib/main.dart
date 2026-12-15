// ignore_for_file: missing_provider_scope
// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/ble/bluetooth_manager.dart';
import 'package:envoy/business/connectivity_manager.dart';
import 'package:envoy/business/devices.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/exchange_rate.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/business/notifications.dart';
import 'package:envoy/business/prime_shard.dart';
import 'package:envoy/business/scheduler.dart';
import 'package:envoy/business/server.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/business/updates_manager.dart';
import 'package:envoy/ui/home/settings/dev_options_page.dart';
import 'package:envoy/ui/lock/authenticate_page.dart';
import 'package:envoy/ui/migrations/migration_app.dart';
import 'package:envoy/ui/migrations/migration_manager.dart';
import 'package:envoy/ui/routes/route_state.dart';
import 'package:envoy/ui/routes/routes.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/widgets/app_scale_clamp.dart';
import 'package:envoy/ui/widgets/envoy_page_transition.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/console.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http_tor/http_tor.dart';
import 'package:qlv2/qlv2.dart' as qlv2;
import 'package:rive/rive.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:tor/tor.dart';
import 'package:envoy/business/feed_manager.dart';
import 'package:envoy/business/fees.dart';
import 'package:envoy/business/scv_server.dart';
import 'package:ur/ur.dart';
import 'generated/l10n.dart';
import 'package:tor/util.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await initSingletons();
    unawaited(Devices().connect());
  } catch (e, stack) {
    EnvoyReport().log("Envoy init", stack.toString());
  }
  if (await MigrationManager().isMigrationRequired()) {
    runApp(MigrationApp());
  } else if (LocalStorage().prefs.getBool("useLocalAuth") == true) {
    runApp(const AuthenticateApp());
  } else {
    //fresh install,already passed migration check
    EnvoyStorage().setNoBackUpPreference(
      MigrationManager.migrationPrefs,
      MigrationManager.migrationVersion,
    );
    runApp(const EnvoyApp());
  }

  listenToRouteChanges();
}

Future<void> initSingletons({bool integrationTestsRunning = false}) async {
  await EnvoyStorage().init();

  if (!integrationTestsRunning) {
    try {
      await BluetoothManager.init();
    } catch (e, stack) {
      kPrint("Error initializing BluetoothManager: $e", stackTrace: stack);
    }
  }
  // This is notoriously low on iOS and GrapheneOS,
  // causing 'too many open files' errors
  kPrint("Process nofile_limit: ${await getNofileLimit()}");

  // Requesting a high number. The API will return the best we can get
  // ~10k on iPhone 11 which is much better than the default 256
  kPrint("Process nofile_limit bumped to: ${await setNofileLimit(16384)}");

  await LocalStorage.init();
  await RiveNative.init();
  await Ur.init();
  await qlv2.Qlv2.init();
  NgAccountManager.init();
  await Settings.restore();

  if (!(await MigrationManager().isMigrationRequired())) {
    kPrint("Restoring accounts");
    await NgAccountManager().restore();
  }
  await EnvoyScheduler.init();
  await ExchangeRate.init();

  await EnvoyReport().init();
  unawaited(Server.cleanupStalePrimePatchFiles());
  await Tor.init(enabled: Settings().torEnabled());
  await HttpTor.init(Tor.instance, EnvoyScheduler().parallel);
  UpdatesManager.init();
  ScvServer.init();
  await EnvoySeed.init();
  await PrimeShard.init();

  // Install the native proxy-failure listener before starting Tor so an early
  // proxy exit cannot fall into a gap with no recovery owner.
  final connectivityManager = await ConnectivityManager.init();

  // start() fails asynchronously, so a try/catch around the call can never
  // see bootstrap errors; observe them on the future instead.
  unawaited(Tor.instance.start().catchError((Object e, StackTrace stack) {
    kPrint("Error starting Tor: $e", stackTrace: stack);
    EnvoyReport()
        .log("tor", "Tor failed to start: $e", stackTrace: stack)
        .ignore();
    connectivityManager.handleTorStartFailure(e);
  }));

  Fees.restore();
  Notifications.init();
  FeedManager.init();
}

class EnvoyApp extends StatefulWidget {
  final Uri? deepLinkUri;

  const EnvoyApp({super.key, this.deepLinkUri});

  @override
  State<EnvoyApp> createState() => _EnvoyAppState();
}

class _EnvoyAppState extends State<EnvoyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(BluetoothManager());

    // Handle deep link after app initialization if provided,
    // this is primarily used for biometric authentication flow.
    if (widget.deepLinkUri != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        mainRouter.go(widget.deepLinkUri.toString());
      });
    }
  }

  @override
  dispose() {
    WidgetsBinding.instance.removeObserver(BluetoothManager());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Portrait mode only outside of video player
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemStatusBarContrastEnforced: false,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    const envoyAccentColor = EnvoyColors.accentPrimary;
    const envoyBaseColor = Colors.transparent;
    final envoyTextTheme = GoogleFonts.montserratTextTheme(
      Theme.of(context).textTheme,
    );

    // timeago requires this for any language that's not english or spanish
    timeago.setLocaleMessages('ca', timeago.CaMessages());
    timeago.setLocaleMessages('pt', timeago.PtBrMessages());
    timeago.setLocaleMessages('fr', timeago.FrMessages());
    timeago.setLocaleMessages('ko', timeago.KoMessages());

    return ProviderScope(
      child: DevBannerWrapper(
        child: MaterialApp.router(
          // ignore: deprecated_member_use
          builder: (context, child) => MaterialUiCompatibilityBridge(
            child: AppScaleClamp(child: child ?? const SizedBox.shrink()),
          ),
          localizationsDelegates: [
            S.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: S.delegate.supportedLocales,
          debugShowCheckedModeBanner: false,
          title: 'Envoy',
          themeMode: ThemeMode.light,
          theme: ThemeData(
            textTheme: envoyTextTheme,
            bottomSheetTheme: const BottomSheetThemeData(
              constraints: BoxConstraints(maxWidth: 480),
            ),
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android:
                    EnvoyOpenUpwardsPageTransitionsBuilder(),
                TargetPlatform.iOS: EnvoyOpenUpwardsPageTransitionsBuilder(),
                TargetPlatform.linux: EnvoyOpenUpwardsPageTransitionsBuilder(),
                TargetPlatform.macOS: EnvoyOpenUpwardsPageTransitionsBuilder(),
                TargetPlatform.windows:
                    EnvoyOpenUpwardsPageTransitionsBuilder(),
              },
            ),
            primaryColor: envoyAccentColor,
            brightness: Brightness.light,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.black,
              elevation: 0,
              centerTitle: true,
            ),
            scaffoldBackgroundColor: envoyBaseColor,
            useMaterial3: false,
          ),
          routerConfig: mainRouter,
          scrollBehavior: GlobalScrollBehavior(),
        ),
      ),
    );
  }
}

class GlobalScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return GlowingOverscrollIndicator(
      axisDirection: AxisDirection.right,
      color: EnvoyColors.textPrimaryInverse,
      showLeading: false,
      child: child, // Turn off overscroll indicator
    );
  }
}
