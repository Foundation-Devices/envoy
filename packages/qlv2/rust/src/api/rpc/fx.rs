// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use bitcoin_rpc::exchange_rates::{
    ExchangeRate, ExchangeRateHistory, ExchangeRateHistoryParams, ExchangeRateParams,
    RequestExchangeRateHistory, SubscribeExchangeRate,
};
use system_rpc::{PassportFiatPreferenceEvent, SubscribePassportFiatPreference};

use crate::api::rpc_macros::{rpc_request, rpc_subscription};

rpc_subscription!(
    ExchangeRateSubscription,
    direction = inbound,
    route = SubscribeExchangeRate,
    params = ExchangeRateParams,
    event = ExchangeRate
);

rpc_request!(
    ExchangeRateHistory,
    direction = inbound,
    route = RequestExchangeRateHistory,
    params = ExchangeRateHistoryParams,
    response = ExchangeRateHistory
);

rpc_subscription!(
    PassportFiatPreference,
    direction = outbound,
    route = SubscribePassportFiatPreference,
    params = (),
    event = PassportFiatPreferenceEvent
);
