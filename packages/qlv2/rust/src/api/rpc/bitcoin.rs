// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use bitcoin_rpc::{
    AccountUpdatedEvent, ActiveSeedFingerprint, BroadcastTransactionParams,
    BroadcastTransactionResponse, RequestBroadcastTransaction,
    RequestPassportActiveSeedFingerprint, RequestSignPsbt, SignPsbtParams, SignPsbtResponse,
    SubscribeAccountUpdated, SubscribePassportActiveSeedFingerprint,
};

use crate::api::rpc_macros::{rpc_request, rpc_subscription};

rpc_request!(
    SignPsbt,
    direction = outbound,
    route = RequestSignPsbt,
    params = SignPsbtParams,
    response = SignPsbtResponse
);

rpc_request!(
    BroadcastTransaction,
    direction = inbound,
    route = RequestBroadcastTransaction,
    params = BroadcastTransactionParams,
    response = BroadcastTransactionResponse
);

rpc_subscription!(
    AccountUpdate,
    direction = outbound,
    route = SubscribeAccountUpdated,
    params = (),
    event = AccountUpdatedEvent
);

rpc_subscription!(
    PassportActiveSeedFingerprint,
    direction = outbound,
    route = SubscribePassportActiveSeedFingerprint,
    params = (),
    event = ActiveSeedFingerprint
);

rpc_request!(
    GetPassportActiveSeedFingerprint,
    direction = outbound,
    route = RequestPassportActiveSeedFingerprint,
    params = (),
    response = ActiveSeedFingerprint
);
