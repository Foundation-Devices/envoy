// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:ui';

import 'package:envoy/ble/bluetooth_manager.dart';
import 'package:envoy/business/devices.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a Passport Core reports no Prime connection or QL activity', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    for (final type in [DeviceType.passportGen1, DeviceType.passportGen12]) {
      final core = Device(
        'Passport',
        type,
        'AB12-CD34',
        DateTime.utc(2026, 11, 13),
        '2.3.5',
        const Color(0xFF009DB9),
      );

      expect(container.read(primeQLActivityProvider(core)), isFalse);
      expect(container.read(isPrimeConnectedProvider(core)), isFalse);
    }
  });
}
