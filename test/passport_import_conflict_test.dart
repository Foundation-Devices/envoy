// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/account/device_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngwallet/ngwallet.dart';

// One Passport export, from pairing_test.dart.
const _xfp = 808196535;
const _bip84Xpub =
    'xpub6DSVbgAYYafWnxj7S58sdcuqLDiDtD3sWTN1eWgH8J3V11BajGSDWr1mHY7Cw1LNLCz8WAW16L1SZ3hJs45CvB31RjkNa7XrK8SpeEYSNKZ';
const _bip86Xpub =
    'xpub6Bn4NJb2qKkQUfHhWkRkvfVxDLxfcBcBBqBM4inCyt6tjH7iFmWcAcyDi4GC9ppYPvWPfppYTwQ9pJieVrd6NL27tHXprXeNSuWDdS7XovD';

Future<NgDescriptor> _descriptor(String derivation, String xpub) =>
    getWalletFromJson({"derivation": derivation, "xpub": xpub, "xfp": _xfp});

void main() {
  test('re-pairing the same export does not conflict', () async {
    final account = [
      await _descriptor("m/84'/0'/0'", _bip84Xpub),
      await _descriptor("m/86'/0'/0'", _bip86Xpub),
    ];
    final export = [
      await _descriptor("m/84'/0'/0'", _bip84Xpub),
      await _descriptor("m/86'/0'/0'", _bip86Xpub),
    ];

    expect(descriptorsConflict(account, export), isFalse);
  });

  test('adding Taproot to a Segwit-only account does not conflict', () async {
    final account = [await _descriptor("m/84'/0'/0'", _bip84Xpub)];
    final export = [
      await _descriptor("m/84'/0'/0'", _bip84Xpub),
      await _descriptor("m/86'/0'/0'", _bip86Xpub),
    ];

    expect(descriptorsConflict(account, export), isFalse);
  });

  test('another key under the same origin conflicts', () async {
    final account = [await _descriptor("m/84'/0'/0'", _bip84Xpub)];
    final export = [
      // A key from elsewhere, claiming this account's Segwit origin.
      await _descriptor("m/84'/0'/0'", _bip86Xpub),
      await _descriptor("m/86'/0'/0'", _bip86Xpub),
    ];

    expect(descriptorsConflict(account, export), isTrue);
  });

  test('stored notation differences do not conflict', () async {
    final imported = await _descriptor("m/84'/0'/0'", _bip84Xpub);
    // Upper-case fingerprint, ' for hardened steps and a checksum.
    String older(String descriptor) {
      final reformatted = descriptor.replaceFirstMapped(RegExp(r'\[([^\]]*)\]'),
          (m) => "[${m[1]!.toUpperCase().replaceAll('H', "'")}]");
      return "$reformatted#4lfmexxq";
    }

    final account = [
      NgDescriptor(
        internal: older(imported.internal),
        external_: older(imported.external_!),
        addressType: AddressType.p2Wpkh,
      ),
    ];

    expect(descriptorsConflict(account, [imported]), isFalse);
  });

  test('a stored descriptor without an external part still matches', () async {
    final imported = await _descriptor("m/84'/0'/0'", _bip84Xpub);
    final account = [
      NgDescriptor(
          internal: imported.internal, addressType: AddressType.p2Wpkh),
    ];

    expect(descriptorsConflict(account, [imported]), isFalse);
  });

  test('another address type under the same origin conflicts', () async {
    final account = [await _descriptor("m/84'/0'/0'", _bip84Xpub)];
    final sameOrigin = account.single;
    final export = [
      NgDescriptor(
        internal: sameOrigin.internal.replaceFirst('wpkh(', 'tr('),
        external_: sameOrigin.external_!.replaceFirst('wpkh(', 'tr('),
        addressType: AddressType.p2Tr,
      ),
    ];

    expect(descriptorsConflict(account, export), isTrue);
  });

  test('the script type comes from the purpose, not the whole path', () async {
    final account86 = await _descriptor("m/84'/0'/86'", _bip84Xpub);

    expect(account86.addressType, AddressType.p2Wpkh);
    expect(account86.external_, startsWith('wpkh('));
  });

  test('a derivation Passport would not export is refused', () async {
    for (final derivation in [
      "m/84'/0'/0']86",
      "m/84'/0'/0'/0",
      "m/44'/0'/0'",
      "m/84'/0'",
    ]) {
      await expectLater(_descriptor(derivation, _bip84Xpub),
          throwsA(isA<RejectedPassportImport>()),
          reason: derivation);
    }
    await expectLater(_descriptor("m/84'/0'/0'", '$_bip84Xpub)'),
        throwsA(isA<RejectedPassportImport>()));
  });

  test('an unreadable stored descriptor conflicts', () async {
    final account = [
      NgDescriptor(
        internal: 'wpkh(unknown)',
        external_: 'wpkh(unknown)',
        addressType: AddressType.p2Wpkh,
      ),
    ];
    final export = [await _descriptor("m/84'/0'/0'", _bip84Xpub)];

    expect(descriptorsConflict(account, export), isTrue);
  });
}
