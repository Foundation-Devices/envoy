// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/envoy_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sembast/sembast_io.dart';

/// A Magic Backup seed that device backup restored onto a fresh install.
const _restoredSeed = 'abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon abandon about';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('envoy-seed-test-');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => directory.path,
    );
    await LocalStorage.init();
    await EnvoyStorage().init();
    final errorHandler = FlutterError.onError;
    await EnvoyReport().init();
    FlutterError.onError = errorHandler;
  });

  tearDownAll(() async {
    await databaseFactoryIo.deleteDatabase('${directory.path}/envoy.db');
    await databaseFactoryIo.deleteDatabase('${directory.path}/logs.db');
    await directory.delete(recursive: true);
  });

  test('generate keeps a stored seed that has no wallet yet', () async {
    await EnvoySeed().store(_restoredSeed);

    expect(await EnvoySeed().seedMayBeStored(), isTrue);
    expect(await EnvoySeed().generate(), isFalse);
    expect(await EnvoySeed().get(), _restoredSeed);
    expect(EnvoySeed().walletDerived(), isFalse);
  });
}
