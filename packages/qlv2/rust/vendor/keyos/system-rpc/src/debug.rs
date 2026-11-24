// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

use ql_rpc::{request::Request, Download};

// inbound

pub const APP_ID: ql_keyos::AppId = ql_keyos::AppId::from_hex("0x8ec0b4ea99704f9f973f5d7b7a3294b2");

ql_keyos::app_routes! {
    crate::debug::APP_ID => {
        RequestPassportEcho: Request = 1,
        DownloadPassportBenchmark: Download = 2,
    }
}

impl Request for RequestPassportEcho {
    type Request = EchoParams;
    type Response = EchoResponse;
}

impl Download for DownloadPassportBenchmark {
    type PartHeader = ();
    type Request = DownloadBenchmarkParams;
    type ResponseHeader = DownloadBenchmarkHeader;
}

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(4);

ql_keyos::service_routes! {
    crate::debug::SERVICE_ID => {
        RequestEcho: Request = 1,
        DownloadBenchmark: Download = 3,
    }
}

impl Request for RequestEcho {
    type Request = EchoParams;
    type Response = EchoResponse;
}

impl Download for DownloadBenchmark {
    type PartHeader = ();
    type Request = DownloadBenchmarkParams;
    type ResponseHeader = DownloadBenchmarkHeader;
}

// shared

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct EchoParams {
    pub message: String,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct EchoResponse {
    pub message: String,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct DownloadBenchmarkParams {
    pub length: u64,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct DownloadBenchmarkHeader {
    pub hash: Vec<u8>,
}
