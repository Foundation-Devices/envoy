// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

use std::fmt;

use ql_rpc::Duplex;

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(7);

ql_keyos::service_routes! {
    crate::scv::SERVICE_ID => {
        RunSecurityCheck: Duplex = 1,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct ChallengeRequest {
    pub data: Vec<u8>,
}

#[derive(Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum ChallengeResponseResult {
    Success { data: Vec<u8> } = 1,
    Error { error: String } = 2,
}

impl fmt::Debug for ChallengeResponseResult {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Success { .. } => f
                .debug_struct("Success")
                .field("data", &"<redacted>")
                .finish(),
            Self::Error { error } => f.debug_struct("Error").field("error", error).finish(),
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum VerificationResult {
    Success = 1,
    Error { error: String } = 2,
    Failure = 3,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum RunSecurityCheckResponderEvent {
    ChallengeRequest(ChallengeRequest) = 1,
    VerificationResult(VerificationResult) = 2,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum RunSecurityCheckInitiatorEvent {
    Start = 1,
    ChallengeResponse(ChallengeResponseResult) = 2,
}

impl Duplex for RunSecurityCheck {
    type InitiatorEvent = RunSecurityCheckInitiatorEvent;
    type ResponderEvent = RunSecurityCheckResponderEvent;
}
