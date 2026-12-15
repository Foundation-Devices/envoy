// SPDX-FileCopyrightText: 2023 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rive/rive.dart';

// Rive's GL renderer blocked Android's main thread waiting for a surface
// buffer during navigation. Use Flutter's canvas to avoid that extra surface.
Factory get navigationRiveFactory =>
    defaultTargetPlatform == TargetPlatform.android
        ? Factory.flutter
        : Factory.rive;

/// Cache rive file to avoid loading it multiple times
final riveLoaderProvider = FutureProvider.family<File?, String>(
    (ref, asset) async => File.asset(asset, riveFactory: Factory.rive));

final coinLockRiveProvider = Provider<File?>((ref) {
  return ref.watch(riveLoaderProvider('assets/coin_lock.riv')).value;
});

final animatedQrScannerRiveProvider = Provider<File?>((ref) {
  return ref.watch(riveLoaderProvider('assets/anim/qr_info_anim.riv')).value;
});
