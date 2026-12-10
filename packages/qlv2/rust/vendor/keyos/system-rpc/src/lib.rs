// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

pub mod debug;
pub mod time;

use ql_keyos::{AppId, PeerPermissions};
use ql_rpc::{Request, Subscription};

// inbound

pub const APP_ID: ql_keyos::AppId = ql_keyos::AppId::from_hex("0x00000000000000000000000000000000");

ql_keyos::app_routes! {
    crate::APP_ID => {
        RequestPassportDetails: Request = 1,
        SubscribePassportDetails: Subscription = 2,
        RequestPassportFiatPreference: Request = 3,
        SubscribePassportFiatPreference: Subscription = 4,
        SubscribeAppActivity: Subscription = 5,
        RequestPeerPermissions: Request = 6,
        RequestInstallPeerBundles: Request = 7,
        RequestAttachRouter: Request = 8,
        UpdateDeviceName: Request = 9,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct UpdateDeviceNameParams {
    pub expected_name: String,
    pub new_name: String,
}

impl Request for UpdateDeviceName {
    type Request = UpdateDeviceNameParams;
    type Response = bool;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum PassportModel {
    Gen1 = 1,
    Gen2 = 2,
    Prime = 3,
    #[codec(unknown)]
    Unknown = 0,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportFirmwareVersion(pub String);

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportSerial(pub String);

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum PassportColor {
    Light = 1,
    Dark = 2,
    #[codec(unknown)]
    Unknown = 0,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportDetailsResponse {
    pub device_name: String,
    pub model: PassportModel,
    pub firmware_version: PassportFirmwareVersion,
    pub serial: PassportSerial,
    pub color: PassportColor,
    pub onboarding_complete: bool,
}

impl Request for RequestPassportDetails {
    type Request = ();
    type Response = PassportDetailsResponse;
}

impl Subscription for SubscribePassportDetails {
    type Event = PassportDetailsResponse;
    type Request = ();
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportFiatPreferenceResponse {
    pub currency_code: String,
}

impl Request for RequestPassportFiatPreference {
    type Request = ();
    type Response = PassportFiatPreferenceResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportFiatPreferenceEvent {
    pub currency_code: String,
}

impl Subscription for SubscribePassportFiatPreference {
    type Event = PassportFiatPreferenceEvent;
    type Request = ();
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum AppActivityEvent {
    Opened(AppId) = 1,
    Closed(AppId) = 2,
    #[codec(unknown)]
    Unknown = 0,
}

impl Subscription for SubscribeAppActivity {
    type Event = AppActivityEvent;
    type Request = ();
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PeerPermissionsParams(pub PeerPermissions);

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum PeerPermissionsResponse {
    Updated = 1,
    Denied = 2,
}

impl Request for RequestPeerPermissions {
    type Request = PeerPermissionsParams;
    type Response = PeerPermissionsResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct InstallPeerBundlesParams {
    pub router: Vec<u8>,
    pub peers: Vec<Vec<u8>>,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum InstallPeerBundlesResponse {
    Installed = 1,
    Rejected = 2,
}

impl Request for RequestInstallPeerBundles {
    type Request = InstallPeerBundlesParams;
    type Response = InstallPeerBundlesResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum AttachRouterResponse {
    Started = 1,
    Rejected = 2,
}

impl Request for RequestAttachRouter {
    type Request = ();
    type Response = AttachRouterResponse;
}
