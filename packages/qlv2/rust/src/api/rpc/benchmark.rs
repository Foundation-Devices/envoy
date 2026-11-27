// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use system_rpc::debug::{
    DownloadBenchmark, DownloadBenchmarkHeader, DownloadBenchmarkParams, EchoParams, EchoResponse,
    RequestEcho,
};

use crate::api::rpc_macros::{rpc_download, rpc_request};

rpc_request!(
    Echo,
    direction = inbound,
    route = RequestEcho,
    params = EchoParams,
    response = EchoResponse
);

rpc_download!(
    DownloadBenchmark,
    direction = inbound,
    route = DownloadBenchmark,
    params = DownloadBenchmarkParams,
    header = DownloadBenchmarkHeader,
    part_header = ()
);
