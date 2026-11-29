// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/onboard/magic/magic_recover_wallet.dart';
import 'package:envoy/ui/onboard/onboarding_page.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';


void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final seedStorage = EnvoySeed();
  const storedSeed = 'test seed';
  late Directory directory;

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('envoy-recovery-test-');
    const pathChannel = MethodChannel('plugins.flutter.io/path_provider');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        pathChannel, (_) async => directory.path);
    addTearDown(() async {
      messenger.setMockMethodCallHandler(pathChannel, null);
      await directory.delete(recursive: true);
    });
    await LocalStorage.init();
    await EnvoyStorage().init();
    Settings().syncToCloud = false;
  });

  setUp(() async {
    await seedStorage.store(storedSeed);
  });

  Future<GoRouter> showRecovery(
    WidgetTester tester,
    MagicRecoverWallet screen,
  ) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const Text('Welcome')),
        GoRoute(
          path: '/recover',
          builder: (context, state) => screen,
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          theme: ThemeData(platform: TargetPlatform.android),
          localizationsDelegates: const [S.delegate],
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    router.push<void>('/recover');
    await tester.pumpAndSettle();

    return router;
  }

  testWidgets('Back from a failed scan preserves and skips its seed', (
    tester,
  ) async {
    final router = await showRecovery(
      tester,
      const MagicRecoverWallet.failedScan(storedSeed),
    );
    final retry = find.widgetWithText(OnboardingButton, S().component_retry);
    final retryAction = tester.widget<OnboardingButton>(retry).onTap;
    expect(await tester.runAsync(seedStorage.getAutomaticRecoverySeed),
        storedSeed);

    expect(router.canPop(), isTrue);
    await tester.runAsync(() async {
      await tester.binding.handlePopRoute();
      // Invoke the callback from the old frame before the buttons are hidden.
      retryAction();
      final deadline = DateTime.now().add(const Duration(seconds: 5));
      while (await seedStorage.getAutomaticRecoverySeed() != null) {
        if (DateTime.now().isAfter(deadline)) {
          fail('Back did not finish marking the scanned seed as abandoned');
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();

    expect(find.text('Welcome'), findsOneWidget);
    expect(await tester.runAsync(seedStorage.get), storedSeed);
    expect(await tester.runAsync(seedStorage.getAutomaticRecoverySeed), isNull);

    const replacement = 'replacement seed';
    await tester.runAsync(() => seedStorage.store(replacement));
    expect(await tester.runAsync(seedStorage.getAutomaticRecoverySeed),
        replacement);
  });

  testWidgets('Android Back keeps the restored wallet screen and seed', (
    tester,
  ) async {
    final router =
        await showRecovery(tester, const MagicRecoverWallet.restored());
    expect(await tester.runAsync(seedStorage.get), storedSeed);

    final heading = find.text(S().onboarding_magicUserMobileSuccess_header);
    expect(heading, findsOneWidget);
    expect(router.canPop(), isTrue);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(heading, findsOneWidget);
    expect(await tester.runAsync(seedStorage.get), storedSeed);
  });
}
