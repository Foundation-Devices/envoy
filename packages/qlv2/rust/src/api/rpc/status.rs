// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use bitcoin_rpc::APP_ID as BITCOIN_APP_ID;
use flutter_rust_bridge::frb;
use system_rpc::{
    AppActivityEvent, PassportDetailsResponse, RequestPassportDetails, SubscribeAppActivity,
    SubscribePassportDetails, UpdateDeviceName, UpdateDeviceNameParams,
};

use crate::api::rpc_macros::{rpc_request, rpc_subscription};

#[frb(non_opaque)]
pub enum AppActivityEventKind {
    BitcoinOpened,
    BitcoinClosed,
    Other,
}

#[frb(sync)]
pub fn app_activity_event_kind(event: AppActivityEvent) -> AppActivityEventKind {
    match event {
        AppActivityEvent::Opened(app_id) if app_id == BITCOIN_APP_ID => {
            AppActivityEventKind::BitcoinOpened
        }
        AppActivityEvent::Closed(app_id) if app_id == BITCOIN_APP_ID => {
            AppActivityEventKind::BitcoinClosed
        }
        _ => AppActivityEventKind::Other,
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
    params = UpdateDeviceNameParams,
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

    #[test]
    fn classifies_bitcoin_app_activity() {
        assert!(matches!(
            app_activity_event_kind(AppActivityEvent::Opened(BITCOIN_APP_ID)),
            AppActivityEventKind::BitcoinOpened,
        ));
        assert!(matches!(
            app_activity_event_kind(AppActivityEvent::Closed(BITCOIN_APP_ID)),
            AppActivityEventKind::BitcoinClosed,
        ));
        assert!(matches!(
            app_activity_event_kind(AppActivityEvent::Opened(system_rpc::APP_ID)),
            AppActivityEventKind::Other,
        ));
    }
}
