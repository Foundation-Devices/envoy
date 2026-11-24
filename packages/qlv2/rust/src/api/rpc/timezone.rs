// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use system_rpc::time::{
    CurrentTimeResponse, RequestCurrentTime, RequestTimezone, TimezoneResponse,
};

use crate::api::rpc_macros::rpc_request;

rpc_request!(
    Timezone,
    direction = inbound,
    route = RequestTimezone,
    params = (),
    response = TimezoneResponse
);

rpc_request!(
    CurrentTime,
    direction = inbound,
    route = RequestCurrentTime,
    params = (),
    response = CurrentTimeResponse
);
