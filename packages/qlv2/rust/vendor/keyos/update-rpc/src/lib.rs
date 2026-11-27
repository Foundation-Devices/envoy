// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

use ql_rpc::{Download, Request, Subscription};

// inbound

pub const APP_ID: ql_keyos::AppId = ql_keyos::AppId::from_hex("0x6F732F75706461746500000000000000");

ql_keyos::app_routes! {
    crate::APP_ID => {
        SubscribeFirmwareInstallStatus: Subscription = 1,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum InstallErrorStage {
    Download = 1,
    Verify = 2,
    Install = 3,
    #[codec(unknown)]
    Unknown = 0,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum FirmwareInstallEvent {
    Installing = 1,
    Rebooting = 2,
    Success {
        installed_version: String,
    } = 3,
    Error {
        error: String,
        stage: InstallErrorStage,
    } = 4,
    #[codec(unknown)]
    Unknown = 0,
}

impl Subscription for SubscribeFirmwareInstallStatus {
    type Event = FirmwareInstallEvent;
    type Request = ();
}

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(5);

ql_keyos::service_routes! {
    crate::SERVICE_ID => {
        RequestCheckFirmwareUpdate: Request = 1,
        DownloadFirmware: Download = 2,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct FirmwareUpdateAvailable {
    pub version: String,
    pub changelog: String,
    pub timestamp: u32,
    pub total_size: u32,
    pub patch_count: u8,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct FirmwareUpdateCheckParams {
    pub current_version: String,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum FirmwareUpdateCheckResponse {
    Available(FirmwareUpdateAvailable) = 1,
    NotAvailable = 2,
}

impl Request for RequestCheckFirmwareUpdate {
    type Request = FirmwareUpdateCheckParams;
    type Response = FirmwareUpdateCheckResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct DownloadFirmwareParams {
    pub current_version: String,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum DownloadFirmwareHeader {
    Available(FirmwareUpdateAvailable) = 1,
    NotAvailable = 2,
    Error { error: String } = 3,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct DownloadFirmwarePartHeader {
    pub patch_name: String,
    pub size_bytes: u64,
}

impl Download for DownloadFirmware {
    type PartHeader = DownloadFirmwarePartHeader;
    type Request = DownloadFirmwareParams;
    type ResponseHeader = DownloadFirmwareHeader;
}
