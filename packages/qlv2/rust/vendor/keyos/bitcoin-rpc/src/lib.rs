// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

pub mod exchange_rates;

use std::fmt;

use ql_rpc::{Request, Subscription};

// inbound

pub const APP_ID: ql_keyos::AppId = ql_keyos::AppId::from_hex("0x426974636f696e2057616c6c65740000");

ql_keyos::app_routes! {
    APP_ID => {
        RequestSignPsbt: Request = 1,
        SubscribeAccountUpdated: Subscription = 2,
        RequestPassportActiveSeedFingerprint: Request = 3,
        SubscribePassportActiveSeedFingerprint: Subscription = 4,
    }
}

#[derive(Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct SignPsbtParams {
    pub account_id: String,
    pub psbt: Vec<u8>,
}

impl fmt::Debug for SignPsbtParams {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("SignPsbtParams")
            .field("account_id", &self.account_id)
            .field("psbt", &"<redacted>")
            .finish()
    }
}

#[derive(Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum SignPsbtResponse {
    Signed { psbt: Vec<u8> } = 1,
    Rejected = 2,
    Error { error: String } = 3,
}

impl fmt::Debug for SignPsbtResponse {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Signed { .. } => f
                .debug_struct("Signed")
                .field("psbt", &"<redacted>")
                .finish(),
            Self::Rejected => f.write_str("Rejected"),
            Self::Error { error } => f.debug_struct("Error").field("error", error).finish(),
        }
    }
}

impl Request for RequestSignPsbt {
    type Request = SignPsbtParams;
    type Response = SignPsbtResponse;
}

#[derive(Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct AccountUpdatedEvent {
    pub account_id: String,
    pub update: Vec<u8>,
}

impl fmt::Debug for AccountUpdatedEvent {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("AccountUpdatedEvent")
            .field("account_id", &self.account_id)
            .field("update", &"<redacted>")
            .finish()
    }
}

impl Subscription for SubscribeAccountUpdated {
    type Event = AccountUpdatedEvent;
    type Request = ();
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct ActiveSeedFingerprint {
    pub fingerprint: String,
    pub has_passphrase: bool,
}

impl Request for RequestPassportActiveSeedFingerprint {
    type Request = ();
    type Response = ActiveSeedFingerprint;
}

impl Subscription for SubscribePassportActiveSeedFingerprint {
    type Event = ActiveSeedFingerprint;
    type Request = ();
}

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(3);

ql_keyos::service_routes! {
    crate::SERVICE_ID => {
        RequestBroadcastTransaction: Request = 1,
    }
}

#[derive(Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct BroadcastTransactionParams {
    pub account_id: String,
    pub psbt: Vec<u8>,
}

impl fmt::Debug for BroadcastTransactionParams {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("BroadcastTransactionParams")
            .field("account_id", &self.account_id)
            .field("psbt", &"<redacted>")
            .finish()
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum BroadcastTransactionResponse {
    Broadcast { txid: String } = 1,
    Error { error: String } = 2,
}

impl Request for RequestBroadcastTransaction {
    type Request = BroadcastTransactionParams;
    type Response = BroadcastTransactionResponse;
}
