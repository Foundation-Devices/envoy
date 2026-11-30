// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/onboard/magic/magic_recover_wallet.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoNavigationBarBackButton;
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

  for (final useBackButton in [false, true]) {
    final action = useBackButton ? 'Back button' : 'Android Back';
    testWidgets('$action leaves failed recovery and keeps the seed', (
      tester,
    ) async {
      await showRecovery(
          tester, const MagicRecoverWallet.failedScan(storedSeed));

      if (useBackButton) {
        await tester.tap(find.byType(CupertinoNavigationBarBackButton));
      } else {
        await tester.binding.handlePopRoute();
      }
      await tester.pumpAndSettle();

      expect(find.text('Welcome'), findsOneWidget);
      expect(await tester.runAsync(seedStorage.get), storedSeed);
    });
  }

  testWidgets('Android Back keeps the restored wallet screen and seed', (
    tester,
  ) async {
    final router =
        await showRecovery(tester, const MagicRecoverWallet.restored());
    expect(await tester.runAsync(seedStorage.get), storedSeed);

    final heading = find.text(S().onboarding_magicUserMobileSuccess_header);
    expect(heading, findsOneWidget);
    expect(router.canPop(), isTrue);
    expect(find.byType(CupertinoNavigationBarBackButton), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(heading, findsOneWidget);
    expect(await tester.runAsync(seedStorage.get), storedSeed);
  });
}
