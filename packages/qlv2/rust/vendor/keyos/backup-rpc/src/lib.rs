// SPDX-FileCopyrightText: 2026 Foundation Devices, Inc. <hello@foundation.xyz>
// SPDX-License-Identifier: MIT OR Apache-2.0

use ql_rpc::{Download, Request, Subscription, Upload};

// inbound

pub const APP_ID: ql_keyos::AppId = ql_keyos::AppId::from_hex("0xe19f16fcd9610bca7d026b4673f1cb06");

ql_keyos::app_routes! {
    crate::APP_ID => {
        SubscribePassportMagicBackupEnabled: Subscription = 1,
        SubscribeMagicBackupRestoreCompleted: Subscription = 2,
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportMagicBackupEnabled {
    pub enabled: bool,
    pub seed_fingerprint: SeedFingerprint,
}

impl Subscription for SubscribePassportMagicBackupEnabled {
    type Event = PassportMagicBackupEnabled;
    type Request = ();
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum MagicBackupRestoreResult {
    Success = 1,
    Error { error: String } = 2,
}

impl Subscription for SubscribeMagicBackupRestoreCompleted {
    type Event = MagicBackupRestoreResult;
    type Request = ();
}

// outbound

pub const SERVICE_ID: ql_keyos::ServiceId = ql_keyos::ServiceId(2);

ql_keyos::service_routes! {
    crate::SERVICE_ID => {
        RequestBackupShard: Request = 1,
        RequestRestoreShard: Request = 2,
        RequestPassportMagicBackupStatus: Request = 3,
        UploadMagicBackup: Upload = 4,
        DownloadMagicBackup: Download = 5,
    }
}

#[derive(Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct Shard(pub Vec<u8>);

impl std::fmt::Debug for Shard {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.debug_tuple("Shard").field(&"<redacted>").finish()
    }
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct BackupShardParams {
    pub shard: Shard,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum BackupShardResponse {
    Success = 1,
    Error { error: String } = 2,
}

impl Request for RequestBackupShard {
    type Request = BackupShardParams;
    type Response = BackupShardResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct RestoreShardParams {
    pub seed_fingerprint: SeedFingerprint,
    pub timestamp: Option<u32>,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum RestoreShardResponse {
    Success { shard: Shard } = 1,
    Error { error: String } = 2,
    NotFound = 3,
}

impl Request for RequestRestoreShard {
    type Request = RestoreShardParams;
    type Response = RestoreShardResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportMagicBackupStatusParams {
    pub seed_fingerprint: SeedFingerprint,
    pub timestamp: Option<u32>,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct PassportMagicBackupStatusResponse {
    pub shard_backup_found: bool,
}

impl Request for RequestPassportMagicBackupStatus {
    type Request = PassportMagicBackupStatusParams;
    type Response = PassportMagicBackupStatusResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct UploadMagicBackupParams {
    pub seed_fingerprint: SeedFingerprint,
    pub total_size: Option<u64>,
    pub hash: [u8; 32],
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum UploadMagicBackupResponse {
    Success = 1,
    Error { error: String } = 2,
}

impl Upload for UploadMagicBackup {
    type PartHeader = ();
    type Request = UploadMagicBackupParams;
    type Response = UploadMagicBackupResponse;
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct DownloadMagicBackupParams {
    pub seed_fingerprint: SeedFingerprint,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct BackupMetadata {
    pub total_size: Option<u64>,
}

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[repr(u32)]
#[flutter_rust_bridge::frb(non_opaque)]
pub enum DownloadMagicBackupHeader {
    Found(BackupMetadata) = 1,
    NotFound = 2,
    Error { error: String } = 3,
}

impl Download for DownloadMagicBackup {
    type PartHeader = ();
    type Request = DownloadMagicBackupParams;
    type ResponseHeader = DownloadMagicBackupHeader;
}

// shared

#[derive(Debug, Clone, PartialEq, Eq, ql_codec::Codec)]
#[flutter_rust_bridge::frb(non_opaque)]
pub struct SeedFingerprint(pub [u8; 32]);
