// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

pub mod scv;

use ql_rpc::Subscription;

// inbound

pub const APP_ID: ql_keyos::AppId = ql_keyos::AppId::from_hex("0xdac5321775d449c11bc9c90f38067f8f");

ql_keyos::app_routes! {
    crate::APP_ID => {
        SubscribeOnboardingStatus: Subscription = 1,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum OnboardingState {
    FirmwareUpdateScreen = 1,
    SecuringDevice = 2,
    DeviceSecured = 3,
    WalletCreationScreen = 4,
    CreatingWallet = 5,
    WalletCreated = 6,
    MagicBackupScreen = 7,
    CreatingMagicBackup = 8,
    MagicBackupCreated = 9,
    CreatingManualBackup = 10,
    CreatingKeycardBackup = 11,
    WritingDownSeedWords = 12,
    Completed = 13,
    #[codec(unknown)]
    Unknown = 0,
}

impl Subscription for SubscribeOnboardingStatus {
    type Event = OnboardingState;
    type Request = ();
}
