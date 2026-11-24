// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

use ql_rpc::Request;

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(8);

ql_keyos::service_routes! {
    crate::time::SERVICE_ID => {
        RequestTimezone: Request = 1,
        RequestCurrentTime: Request = 2,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct TimezoneResponse {
    pub offset_minutes: i32,
    pub zone: String,
}

impl Request for RequestTimezone {
    type Request = ();
    type Response = TimezoneResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct CurrentTimeResponse {
    pub server_time_millis: u64,
}

impl Request for RequestCurrentTime {
    type Request = ();
    type Response = CurrentTimeResponse;
}
