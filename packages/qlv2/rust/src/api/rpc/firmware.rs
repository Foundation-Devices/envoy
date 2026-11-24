// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use update_rpc::{
    DownloadFirmware, DownloadFirmwareHeader, DownloadFirmwareParams, DownloadFirmwarePartHeader,
    FirmwareInstallEvent, FirmwareUpdateCheckParams, FirmwareUpdateCheckResponse,
    RequestCheckFirmwareUpdate, SubscribeFirmwareInstallStatus,
};

use crate::api::rpc_macros::{rpc_download, rpc_request, rpc_subscription};

rpc_request!(
    FirmwareUpdateCheck,
    direction = inbound,
    route = RequestCheckFirmwareUpdate,
    params = FirmwareUpdateCheckParams,
    response = FirmwareUpdateCheckResponse
);

rpc_download!(
    FirmwareDownload,
    direction = inbound,
    route = DownloadFirmware,
    params = DownloadFirmwareParams,
    header = DownloadFirmwareHeader,
    part_header = DownloadFirmwarePartHeader
);

rpc_subscription!(
    FirmwareInstallStatus,
    direction = outbound,
    route = SubscribeFirmwareInstallStatus,
    params = (),
    event = FirmwareInstallEvent
);
