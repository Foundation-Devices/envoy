// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use bitcoin_rpc::APP_ID as BITCOIN_APP_ID;
use flutter_rust_bridge::frb;
use system_rpc::{
    AppActivityEvent, PassportDetailsResponse, RequestPassportDetails, SubscribeAppActivity,
    SubscribePassportDetails, UpdateDeviceName,
};

use crate::api::rpc_macros::{rpc_request, rpc_subscription};

#[frb(non_opaque)]
pub enum AppActivityEventKind {
    BitcoinOpened,
    BitcoinClosed,
}

#[frb(sync)]
pub fn app_activity_event_kind(event: AppActivityEvent) -> AppActivityEventKind {
    if event.app_ids.contains(&BITCOIN_APP_ID) {
        AppActivityEventKind::BitcoinOpened
    } else {
        AppActivityEventKind::BitcoinClosed
    }
}

rpc_request!(
    PassportDetails,
    direction = outbound,
    route = RequestPassportDetails,
    params = (),
    response = PassportDetailsResponse
);

rpc_request!(
    DeviceNameUpdate,
    direction = outbound,
    route = UpdateDeviceName,
    params = String,
    response = bool
);

rpc_subscription!(
    PassportDetailsUpdated,
    direction = outbound,
    route = SubscribePassportDetails,
    params = (),
    event = PassportDetailsResponse
);

rpc_subscription!(
    AppActivity,
    direction = outbound,
    route = SubscribeAppActivity,
    params = (),
    event = AppActivityEvent
);

#[cfg(test)]
mod tests {
    use super::*;
    use ql_codec::Decode;

    #[test]
    fn classifies_keyos_activity_snapshots() {
        // KeyOS encodes the payload length, app count, then 16 bytes per app ID.
        let without_bitcoin = b"\x21\x02gui-app-launcher0123456789abcdef";
        let with_bitcoin = b"\x31\x03gui-app-launcher0123456789abcdefBitcoin Wallet\0\0";
        assert!(matches!(
            app_activity_event_kind(AppActivityEvent::decode_bytes(&without_bitcoin[..]).unwrap()),
            AppActivityEventKind::BitcoinClosed,
        ));
        assert!(matches!(
            app_activity_event_kind(AppActivityEvent::decode_bytes(&with_bitcoin[..]).unwrap()),
            AppActivityEventKind::BitcoinOpened,
        ));
        assert!(matches!(
            app_activity_event_kind(AppActivityEvent { app_ids: vec![] }),
            AppActivityEventKind::BitcoinClosed,
        ));
    }
}
