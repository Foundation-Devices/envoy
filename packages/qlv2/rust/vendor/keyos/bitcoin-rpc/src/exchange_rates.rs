// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

use ql_rpc::{Request, Subscription};

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(6);

ql_keyos::service_routes! {
    crate::exchange_rates::SERVICE_ID => {
        SubscribeExchangeRate: Subscription = 1,
        RequestExchangeRateHistory: Request = 2,
    }
}

#[derive(Debug, Clone, PartialEq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct ExchangeRate {
    pub currency_code: String,
    pub rate: f32,
    pub timestamp: u64,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct ExchangeRateParams {
    pub currency_code: String,
}

impl Subscription for SubscribeExchangeRate {
    type Event = ExchangeRate;
    type Request = ExchangeRateParams;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct ExchangeRateHistoryParams {
    pub currency_code: String,
}

#[derive(Debug, Clone, PartialEq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PricePoint {
    pub rate: f32,
    pub timestamp: u64,
}

#[derive(Debug, Clone, PartialEq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct ExchangeRateHistory {
    pub history: Vec<PricePoint>,
    pub currency_code: String,
}

impl Request for RequestExchangeRateHistory {
    type Request = ExchangeRateHistoryParams;
    type Response = ExchangeRateHistory;
}
