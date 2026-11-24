// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use backup_rpc::{
    BackupShardParams, BackupShardResponse, DownloadMagicBackup, DownloadMagicBackupHeader,
    DownloadMagicBackupParams, MagicBackupRestoreResult, PassportMagicBackupEnabled,
    PassportMagicBackupStatusParams, PassportMagicBackupStatusResponse, RequestBackupShard,
    RequestPassportMagicBackupStatus, RequestRestoreShard, RestoreShardParams,
    RestoreShardResponse, SubscribeMagicBackupRestoreCompleted,
    SubscribePassportMagicBackupEnabled, UploadMagicBackup, UploadMagicBackupParams,
    UploadMagicBackupResponse,
};

use crate::api::rpc_macros::{rpc_download, rpc_request, rpc_subscription, rpc_upload};

rpc_request!(
    BackupShard,
    direction = inbound,
    route = RequestBackupShard,
    params = BackupShardParams,
    response = BackupShardResponse
);

rpc_request!(
    RestoreShard,
    direction = inbound,
    route = RequestRestoreShard,
    params = RestoreShardParams,
    response = RestoreShardResponse
);

rpc_subscription!(
    PassportMagicBackupEnabled,
    direction = outbound,
    route = SubscribePassportMagicBackupEnabled,
    params = (),
    event = PassportMagicBackupEnabled
);

rpc_request!(
    PassportMagicBackupStatus,
    direction = inbound,
    route = RequestPassportMagicBackupStatus,
    params = PassportMagicBackupStatusParams,
    response = PassportMagicBackupStatusResponse
);

rpc_upload!(
    UploadMagicBackup,
    direction = inbound,
    route = UploadMagicBackup,
    params = UploadMagicBackupParams,
    part_header = (),
    response = UploadMagicBackupResponse
);

rpc_download!(
    DownloadMagicBackup,
    direction = inbound,
    route = DownloadMagicBackup,
    params = DownloadMagicBackupParams,
    header = DownloadMagicBackupHeader,
    part_header = ()
);

rpc_subscription!(
    RestoreMagicBackupComplete,
    direction = outbound,
    route = SubscribeMagicBackupRestoreCompleted,
    params = (),
    event = MagicBackupRestoreResult
);
