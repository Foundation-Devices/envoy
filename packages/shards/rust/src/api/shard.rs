// SPDX-FileCopyrightText: 2025 Foundation Devices Inc
//
// SPDX-License-Identifier: GPL-3.0-or-later

#[flutter_rust_bridge::frb(sync)]
use backup_shard::Shard;
use flutter_rust_bridge::for_generated::anyhow::{self, Context};
use minicbor::decode;
use minicbor_derive::{Decode, Encode};
use std::fs::File;

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    // Default utilities - feel free to customize
    flutter_rust_bridge::setup_default_user_utils();
}

#[derive(Encode, Decode, Default)]
pub struct ShardBackupFile {
    #[n(0)]
    pub shards: Vec<ShardBackup>,
}

impl ShardBackupFile {
    pub fn add_new_shard(shard: Vec<u8>, file_path: String) -> anyhow::Result<()> {
        if !std::path::Path::new(&file_path).exists() {
            File::create(&file_path).context("Failed to create file")?;
        }
        let new_shard = ShardBackup::from_shard(shard)?;
        let mut backup_file = Self::load(&file_path);
        backup_file.shards.retain(|s| !s.same_backup(&new_shard));
        backup_file.shards.push(new_shard);
        backup_file.save(&file_path)?;
        Ok(())
    }

    pub fn decode_bytes(data: Vec<u8>) -> anyhow::Result<Vec<ShardBackup>> {
        if let Ok(backup_file) = Self::from_bytes(&data) {
            return backup_file
                .shards
                .into_iter()
                .map(|backup| ShardBackup::from_shard(backup.shard))
                .collect();
        }

        let legacy: Vec<LegacyShardBackup> = decode(&data).context("decode legacy shard data")?;
        legacy
            .into_iter()
            .map(|backup| ShardBackup::from_shard(backup.shard))
            .collect()
    }

    pub fn get_shard(
        fingerprint: [u8; 32],
        timestamp: Option<u32>,
        file_path: String,
    ) -> Option<Vec<u8>> {
        let backup_file = Self::load(&file_path);
        backup_file
            .shards
            .iter()
            .enumerate()
            .filter(|(_, s)| s.matches(fingerprint, timestamp))
            .max_by_key(|(index, s)| (s.timestamp, *index))
            .map(|(_, s)| s.shard.clone())
    }
}

impl ShardBackupFile {
    fn load(file_path: &str) -> Self {
        (|| {
            let file_data = std::fs::read(file_path)
                .inspect_err(|e| log::warn!("failed to read shard backup file {e:?}"))
                .ok()?;
            let backup_file: ShardBackupFile = Self::from_bytes(&file_data)
                .inspect_err(|e| log::warn!("failed to decode shard data {e:?}"))
                .ok()?;
            Some(backup_file)
        })()
        .unwrap_or_default()
    }

    fn save(&self, file_path: &str) -> anyhow::Result<()> {
        let encoded_data = self.to_bytes()?;
        std::fs::write(file_path, encoded_data).context("save to file")?;
        Ok(())
    }

    fn to_bytes(&self) -> anyhow::Result<Vec<u8>> {
        minicbor::to_vec(self).context("encode ShardBackupFile")
    }

    fn from_bytes(data: &[u8]) -> Result<Self, decode::Error> {
        decode(data)
    }
}

/// single shard backup entry
#[derive(Encode, Decode, Clone)]
#[cbor(map)]
pub struct ShardBackup {
    #[n(0)]
    pub fingerprint: [u8; 32],
    #[n(1)]
    pub timestamp: u64,
    #[n(2)]
    pub shard: Vec<u8>,
}

impl ShardBackup {
    pub fn from_shard(shard: Vec<u8>) -> anyhow::Result<Self> {
        let shard = Shard::decode(&shard).context("decode shard")?;
        Ok(Self {
            fingerprint: *shard.seed_fingerprint(),
            timestamp: shard.timestamp() as u64,
            shard: shard.encode(),
        })
    }

    fn shard_timestamp(&self) -> Option<u32> {
        Shard::decode(&self.shard)
            .inspect_err(|e| log::warn!("failed to decode stored shard {e:?}"))
            .ok()
            .map(|shard| shard.timestamp())
    }

    fn same_backup(&self, other: &Self) -> bool {
        self.fingerprint == other.fingerprint
            && matches!(
                (self.shard_timestamp(), other.shard_timestamp()),
                (Some(self_timestamp), Some(other_timestamp)) if self_timestamp == other_timestamp
            )
    }

    fn matches(&self, fingerprint: [u8; 32], timestamp: Option<u32>) -> bool {
        self.fingerprint == fingerprint
            && timestamp.is_none_or(|timestamp| self.shard_timestamp() == Some(timestamp))
    }
}

#[derive(Encode, Decode)]
#[cbor(map)]
struct LegacyShardBackup {
    #[n(0)]
    #[allow(dead_code)]
    device_serial: String,
    #[n(1)]
    #[allow(dead_code)]
    shard_identifier: String,
    #[n(2)]
    #[allow(dead_code)]
    timestamp: u64,
    #[n(3)]
    shard: Vec<u8>,
}

#[test]
fn shard_backup_encode_decode() {
    let backup = ShardBackup {
        fingerprint: [
            0x41, 0x42, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43,
            0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43, 0x43,
            0x43, 0x43, 0x43, 0x43,
        ],
        timestamp: 1_714_321_234,
        shard: vec![0xDE, 0xAD, 0xBE, 0xEF],
    };

    let encoded = minicbor::to_vec(&backup).expect("Failed to encode");
    let decoded: ShardBackup = decode(&encoded).expect("Failed to decode");

    assert_eq!(decoded.fingerprint, backup.fingerprint);
    assert_eq!(decoded.timestamp, backup.timestamp);
    assert_eq!(decoded.shard, backup.shard);
}

#[test]
fn adding_shard() {
    let file_path = "adding_shard.cbor";

    let fingerprint = [2; 32];
    let mut shard1 = Shard::new([1; 32], fingerprint, vec![3; 10], 2, true);
    shard1.set_timestamp(1);
    let shard1 = shard1.encode();
    let mut shard2 = Shard::new([1; 32], fingerprint, vec![4; 10], 2, true);
    shard2.set_timestamp(2);
    let shard2 = shard2.encode();

    ShardBackupFile::add_new_shard(shard1.clone(), file_path.to_string()).unwrap();

    let shard = ShardBackupFile::get_shard(fingerprint, None, file_path.to_string());
    assert_eq!(shard, Some(shard1.clone()));

    ShardBackupFile::add_new_shard(shard2.clone(), file_path.to_string()).unwrap();

    let shard = ShardBackupFile::get_shard(fingerprint, None, file_path.to_string());
    assert_eq!(shard, Some(shard2.clone()));

    let shard = ShardBackupFile::get_shard(fingerprint, Some(1), file_path.to_string());
    assert_eq!(shard, Some(shard1));

    let shard = ShardBackupFile::get_shard(fingerprint, Some(2), file_path.to_string());
    assert_eq!(shard, Some(shard2));

    let _ = std::fs::remove_file(file_path);
}

#[test]
fn shard_metadata_is_derived_from_encoded_shard() {
    let fingerprint = [7; 32];
    let mut shard = Shard::new([1; 32], fingerprint, vec![3; 10], 2, true);
    shard.set_timestamp(42);
    let encoded = shard.encode();

    let backup = ShardBackup::from_shard(encoded.clone()).unwrap();

    assert_eq!(backup.fingerprint, fingerprint);
    assert_eq!(backup.timestamp, 42);
    assert_eq!(backup.shard, encoded);
}

#[test]
fn decode_bytes_uses_encoded_shard_metadata() {
    let fingerprint = [7; 32];
    let mut shard = Shard::new([1; 32], fingerprint, vec![3; 10], 2, true);
    shard.set_timestamp(42);
    let encoded_shard = shard.encode();
    let backup_file = ShardBackupFile {
        shards: vec![ShardBackup {
            fingerprint,
            timestamp: 1_714_321_234,
            shard: encoded_shard.clone(),
        }],
    };

    let data = backup_file.to_bytes().unwrap();
    let decoded = ShardBackupFile::decode_bytes(data).unwrap();

    assert_eq!(decoded.len(), 1);
    assert_eq!(decoded[0].fingerprint, fingerprint);
    assert_eq!(decoded[0].timestamp, 42);
    assert_eq!(decoded[0].shard, encoded_shard);
}

#[test]
fn decode_bytes_migrates_legacy_shard_file() {
    let fingerprint = [9; 32];
    let mut shard = Shard::new([1; 32], fingerprint, vec![3; 10], 2, true);
    shard.set_timestamp(73);
    let encoded_shard = shard.encode();
    let legacy = vec![LegacyShardBackup {
        device_serial: "serial".to_string(),
        shard_identifier: "identifier".to_string(),
        timestamp: 1,
        shard: encoded_shard.clone(),
    }];
    let data = minicbor::to_vec(legacy).unwrap();

    let decoded = ShardBackupFile::decode_bytes(data).unwrap();

    assert_eq!(decoded.len(), 1);
    assert_eq!(decoded[0].fingerprint, fingerprint);
    assert_eq!(decoded[0].timestamp, 73);
    assert_eq!(decoded[0].shard, encoded_shard);
}
