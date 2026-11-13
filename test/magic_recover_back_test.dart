// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/ui/onboard/magic/magic_recover_wallet.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  RecoveryBackAction back(
    MagicRecoveryWalletState state, {
    bool preserveRecoveredAccounts = false,
  }) =>
      recoveryBackAction(
        state,
        preserveRecoveredAccounts: preserveRecoveredAccounts,
      );

  test('back on a successful restore stays on the screen', () {
    expect(back(MagicRecoveryWalletState.success), RecoveryBackAction.stay);
  });

  test('retained partial-restore accounts keep back locked in every state', () {
    for (final state in MagicRecoveryWalletState.values) {
      expect(
        back(state, preserveRecoveredAccounts: true),
        RecoveryBackAction.stay,
        reason: '$state',
      );
    }
  });

  test('back leaves while a restore is in flight', () {
    expect(back(MagicRecoveryWalletState.recovering), RecoveryBackAction.leave);
    expect(
      back(MagicRecoveryWalletState.readingBackup),
      RecoveryBackAction.leave,
    );
  });

  test('back from a failed restore undoes only its local state', () {
    for (final state in [
      MagicRecoveryWalletState.backupNotFound,
      MagicRecoveryWalletState.serverNotReachable,
      MagicRecoveryWalletState.seedNotFound,
      MagicRecoveryWalletState.unableToDecryptBackup,
      MagicRecoveryWalletState.failure,
      MagicRecoveryWalletState.validSeedNoBackup,
    ]) {
      expect(
        back(state),
        RecoveryBackAction.undoLocalRestoreAndLeave,
        reason: '$state',
      );
    }
  });
}
