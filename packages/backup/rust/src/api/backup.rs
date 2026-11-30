// SPDX-FileCopyrightText: 2025 Foundation Devices Inc
//
// SPDX-License-Identifier: GPL-3.0-or-later

use backup_client::CryptoProvider;
use bdk::bitcoin;
use bdk::bitcoin::hashes::hex::FromHex;
use bdk::bitcoin::hashes::Hash;
use bdk::keys::bip39;
use bdk::keys::bip39::Mnemonic;
use curve25519_parser::StaticSecret;
use flutter_rust_bridge::for_generated::anyhow;
use flutter_rust_bridge::for_generated::anyhow::{anyhow, Context};
use flutter_rust_bridge::frb;
use lazy_static::lazy_static;
use libcrux_ml_dsa::ml_dsa_44;
use mla::config::{ArchiveReaderConfig, ArchiveWriterConfig};
use mla::{ArchiveReader, ArchiveWriter};
use reqwest::Response;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use std::collections::HashMap;
use std::io::Read;
use std::time::Duration;
use std::{fs, io};
use tokio::runtime::{Builder, Runtime};
use tokio::sync::broadcast::{Receiver, Sender};

#[derive(Deserialize)]
#[frb(ignore)]
pub struct ChallengeResponse {
    pub challenge: effort::Challenge,
    pub(crate) timestamp: u64,
    pub(crate) signature: String,
}

#[repr(C)]
pub struct BackupPayload {
    pub(crate) keys_nr: u8,
    pub(crate) data: Vec<String>,
}

#[derive(Serialize)]
pub struct BackupRequest {
    pub(crate) challenge: effort::Challenge,
    pub(crate) solution: effort::Solution,
    pub(crate) timestamp: u64,
    pub(crate) signature: String,
    pub(crate) hash: String,
    pub(crate) backup: String,
}

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    // Default utilities - feel free to customize
    flutter_rust_bridge::setup_default_user_utils();
}

lazy_static! {
    static ref RUNTIME: io::Result<Runtime> = Builder::new_multi_thread().enable_all().build();
}
pub enum GetBackupException {
    ServerUnreachable,
    SeedNotFound,
    BackupNotFound,
    InvalidSeed,
    InvalidServer,
    InvalidBackupFile,
    /// Server returned 401 — backup exists but is missing its sibling pubkey
    /// and the client could not heal it. Caller should consider falling back
    /// to the v1 server.
    Unauthorized,
}

pub struct Backup {}

/// Not derived from any seed; only used to check that an archive is bound to one.
const UNRELATED_KEY: [u8; 32] = [1; 32];

// Implementations moved into associated/static functions on `Backup`.
impl Backup {
    pub fn get_reqwest_client(proxy_port: i32) -> reqwest::Client {
        if proxy_port > 0 {
            let proxy =
                reqwest::Proxy::all("socks5h://127.0.0.1:".to_owned() + &proxy_port.to_string())
                    .unwrap();
            reqwest::Client::builder()
                .proxy(proxy)
                .timeout(Duration::from_secs(30))
                .connect_timeout(Duration::from_secs(30))
                .build()
                .unwrap()
        } else {
            reqwest::Client::builder()
                .timeout(Duration::from_secs(30))
                .connect_timeout(Duration::from_secs(30))
                .build()
                .unwrap()
        }
    }

    pub async fn delete(
        seed_words: &str,
        server_url: &str,
        proxy_port: i32,
    ) -> anyhow::Result<u16> {
        if seed_words.is_empty() {
            anyhow::bail!("Seed words cannot be empty");
        }

        if server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }

        let hash = bitcoin::hashes::sha256::Hash::hash(seed_words.as_bytes());

        let response = Self::delete_backup_async(server_url, proxy_port, hash.to_string()).await;
        if response.is_err() {
            anyhow::bail!("Failed to delete backup: {}", response.err().unwrap());
        }
        Ok(response?.status().as_u16())
    }

    pub async fn delete_backup_async(
        server_url: &str,
        proxy_port: i32,
        hash: String,
    ) -> Result<Response, reqwest::Error> {
        let client = Self::get_reqwest_client(proxy_port);
        let response = client
            .delete(server_url.to_owned() + "/backup?key=" + &*hash)
            .send()
            .await?;

        Ok(response)
    }

    pub async fn perform_backup(
        payload: HashMap<String, String>,
        seed_words: &str,
        server_url: &str,
        local_backup: &str,
        proxy_port: i32,
        perform_cloud: bool,
    ) -> anyhow::Result<bool> {
        let (tx, mut _rx): (Sender<u128>, Receiver<u128>) = tokio::sync::broadcast::channel(4);

        let backup_payload = BackupPayload {
            keys_nr: payload.len() as u8,
            data: payload.into_iter().flat_map(|(k, v)| vec![k, v]).collect(),
        };
        let backup_data =
            Self::extract_backup_data(backup_payload).context("invalid backup payload")?;
        let hash = bitcoin::hashes::sha256::Hash::hash(seed_words.as_bytes());

        if seed_words.is_empty() {
            anyhow::bail!("Seed words cannot be empty");
        }
        if server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }

        let password = Self::get_static_secret(seed_words).context("invalid password")?;
        let encrypted = Self::encrypt_backup(backup_data, &password);

        // Save local backup
        fs::write(local_backup, &encrypted).context("failed to write local backup")?;
        if !perform_cloud {
            return Ok(true);
        }

        let challenge = match Self::get_challenge_async(server_url, proxy_port).await {
            None => {
                anyhow::bail!("Unable to get challenge from server");
            }
            Some(c) => c,
        };
        let solution = effort::solve_challenge(&challenge.challenge, &tx).await;
        let post_success = Self::post_backup_async(
            server_url,
            proxy_port,
            challenge,
            solution,
            hash.to_string(),
            encrypted,
        )
        .await;
        match post_success {
            Ok(success) => Ok(success),
            Err(e) => Err(anyhow!("Failed to post backup: {}", e)),
        }
    }

    pub async fn perform_prime_backup(
        server_url: &str,
        proxy_port: i32,
        seed_hash: Vec<u8>,
        payload: Vec<u8>,
    ) -> anyhow::Result<bool> {
        let (tx, mut _rx): (Sender<u128>, Receiver<u128>) = tokio::sync::broadcast::channel(4);

        if server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }
        let challenge = match Self::get_challenge_async(server_url, proxy_port).await {
            None => {
                anyhow::bail!("Unable to get challenge from server");
            }
            Some(c) => c,
        };
        let solution = effort::solve_challenge(&challenge.challenge, &tx).await;

        let hash: String = hex::encode(&seed_hash);

        let post_success =
            Self::post_backup_async(server_url, proxy_port, challenge, solution, hash, payload)
                .await;
        match post_success {
            Ok(success) => Ok(success),
            Err(e) => Err(anyhow!("Failed to post backup: {}", e)),
        }
    }

    pub async fn get_prime_backup(
        hash: Vec<u8>,
        server_url: &str,
        proxy_port: i32,
    ) -> Result<Vec<u8>, GetBackupException> {
        if server_url.is_empty() {
            return Err(GetBackupException::InvalidServer);
        }
        let client = Self::get_reqwest_client(proxy_port);

        let hash_string: String = hex::encode(&hash);
        let url = server_url.to_owned() + "/backup?key=" + &hash_string;
        // Send request and map network errors
        let res = match client.get(url).send().await {
            Ok(r) => r,
            Err(_) => return Err(GetBackupException::ServerUnreachable),
        };

        let status = res.status();

        if status.as_u16() == 404 {
            return Err(GetBackupException::BackupNotFound);
        }
        if !status.is_success() {
            return Err(GetBackupException::ServerUnreachable);
        }
        // Parse response JSON
        let response: backup_client::BackupResponse = match res.json().await {
            Ok(r) => r,
            Err(_) => return Err(GetBackupException::ServerUnreachable),
        };

        // Decode hex and decrypt backup, mapping failures to BackupNotFound
        let parsed: Vec<u8> = FromHex::from_hex(&response.backup).unwrap_or_default();

        Ok(parsed)
    }

    pub fn get_backup_offline(
        seed_words: &str,
        file_path: &str,
    ) -> anyhow::Result<Vec<(String, String)>, GetBackupException> {
        let file_data = match fs::read(file_path) {
            Ok(s) => s,
            Err(_) => return Err(GetBackupException::InvalidBackupFile),
        };
        let password = match Backup::get_static_secret(seed_words) {
            Ok(s) => s,
            Err(_) => return Err(GetBackupException::InvalidSeed),
        };
        match Backup::decrypt_backup(file_data, password) {
            Ok(d) => Ok(d),
            Err(_) => Err(GetBackupException::BackupNotFound),
        }
    }

    #[frb(ignore)]
    pub async fn get_challenge_async(
        server_url: &str,
        proxy_port: i32,
    ) -> Option<ChallengeResponse> {
        let client = Self::get_reqwest_client(proxy_port);
        let response = client
            .get(server_url.to_owned() + "/backup/challenge")
            .send()
            .await;

        match response {
            Ok(r) => r.json::<ChallengeResponse>().await.ok(),
            Err(_) => None,
        }
    }

    pub fn decrypt_backup(
        data: Vec<u8>,
        secret: StaticSecret,
    ) -> anyhow::Result<Vec<(String, String)>> {
        // MLA takes the layers and the ECIES ephemeral key from the archive's own header.
        // An unencrypted archive, or one whose ephemeral key is a low-order point, opens
        // under any private key, so refuse an archive that a key unrelated to this seed opens.
        let mut unrelated = ArchiveReaderConfig::new();
        unrelated.add_private_keys(&[StaticSecret::from(UNRELATED_KEY)]);
        if ArchiveReader::from_config(io::Cursor::new(data.as_slice()), unrelated).is_ok() {
            return Err(anyhow!("Backup archive isn't bound to this seed"));
        }

        // Specify the key for the Reader
        let mut config = ArchiveReaderConfig::new();
        config.add_private_keys(&[secret]);

        // Read from buf, which needs Read + Seek
        let buf = io::Cursor::new(data);

        let mut mla_read = ArchiveReader::from_config(buf, config)?;
        let files: Vec<String> = mla_read.list_files()?.cloned().collect();

        Ok(files
            .iter()
            .map(|name| {
                let mut file = mla_read.get_file(name.clone()).unwrap().unwrap().data;
                let mut content = String::new();

                file.read_to_string(&mut content).unwrap();
                (name.to_owned(), content)
            })
            .collect())
    }

    pub async fn perform_backup_offline(
        payload: BackupPayload,
        seed_words: &str,
        path: &str,
    ) -> anyhow::Result<bool> {
        let backup_data = Self::extract_backup_data(payload);

        if backup_data.is_err() {
            return Err(backup_data.err().unwrap());
        }
        let password = Self::get_static_secret(seed_words).context("invalid seed words")?;
        let encrypted = Self::encrypt_backup(backup_data?, &password);
        fs::write(path, encrypted)?;
        Ok(true)
    }

    pub fn extract_backup_data(payload: BackupPayload) -> anyhow::Result<Vec<(String, String)>> {
        if payload.keys_nr == 0 {
            Err(anyhow!("invalid keys_nr"))
        } else {
            let keys_nr = payload.keys_nr as usize;

            if keys_nr == 0 {
                return Err(anyhow!("invalid keys_nr"));
            }

            if payload.data.is_empty() {
                return Err(anyhow::anyhow!("payload.data is empty"));
            }

            let mut backup_data = Vec::new();

            for pair in payload.data.chunks(2) {
                let key = &pair[0];
                let value = &pair[1];
                backup_data.push((key.clone(), value.clone()));
            }
            Ok(backup_data)
        }
    }

    pub async fn get_backup(
        seed_words: &str,
        server_url: &str,
        proxy_port: i32,
    ) -> Result<Vec<(String, String)>, GetBackupException> {
        // Validate inputs
        if seed_words.is_empty() {
            return Err(GetBackupException::InvalidSeed);
        }
        if server_url.is_empty() {
            return Err(GetBackupException::InvalidServer);
        }

        let password = match Self::get_static_secret(seed_words) {
            Ok(s) => s,
            Err(_) => return Err(GetBackupException::InvalidSeed),
        };

        // Build client & request
        let client = Self::get_reqwest_client(proxy_port);
        let hash = bitcoin::hashes::sha256::Hash::hash(seed_words.as_bytes()).to_string();
        let url = server_url.to_owned() + "/backup?key=" + &*hash;

        // Send request and map network errors
        let res = match client.get(url).send().await {
            Ok(r) => r,
            Err(_) => return Err(GetBackupException::ServerUnreachable),
        };

        let status = res.status();
        if status.as_u16() == 400 {
            return Err(GetBackupException::SeedNotFound);
        }
        if status.as_u16() == 404 {
            return Err(GetBackupException::BackupNotFound);
        }
        if !status.is_success() {
            return Err(GetBackupException::ServerUnreachable);
        }
        // Parse response JSON
        let response: backup_client::BackupResponse = match res.json().await {
            Ok(r) => r,
            Err(_) => return Err(GetBackupException::ServerUnreachable),
        };

        // Decode hex and decrypt backup, mapping failures to BackupNotFound
        let parsed = match FromHex::from_hex(&response.backup) {
            Ok(p) => p,
            Err(_) => return Err(GetBackupException::BackupNotFound),
        };

        let data = match Self::decrypt_backup(parsed, password) {
            Ok(d) => d,
            Err(_) => return Err(GetBackupException::BackupNotFound),
        };

        Ok(data)
    }

    pub fn encrypt_backup(files: Vec<(String, String)>, secret: &StaticSecret) -> Vec<u8> {
        // Create an MLA Archive - Output only needs the Write trait
        let mut buf = Vec::new();
        // Default is Compression + Encryption, to avoid mistakes
        let mut config = ArchiveWriterConfig::default();
        // The use of multiple public keys is supported
        config.add_public_keys(&[secret.into()]);
        {
            // Create the Writer
            let mut mla = ArchiveWriter::from_config(&mut buf, config).unwrap();

            // Add a file
            for (name, data) in files {
                mla.add_file(&name, data.len() as u64, data.as_bytes())
                    .context("failed to add file to archive")
                    .unwrap();
            }

            // Complete the archive
            mla.finalize().unwrap();
        }

        buf
    }

    pub fn get_static_secret(seed_words: &str) -> Result<StaticSecret, bip39::Error> {
        let mnemonic = Mnemonic::parse(seed_words)?;
        let entropy = mnemonic.to_entropy_array().0;
        let entropy_32: [u8; 32] = entropy[0..32].try_into().unwrap();
        Ok(StaticSecret::from(entropy_32))
    }

    #[frb(ignore)]
    pub async fn post_backup_async(
        server_url: &str,
        proxy_port: i32,
        server_response: ChallengeResponse,
        solution: effort::Solution,
        hash: String,
        payload: Vec<u8>,
    ) -> anyhow::Result<bool> {
        let client = Self::get_reqwest_client(proxy_port);
        println!("Posting backup to {}", server_url);
        let r = client
            .post(server_url.to_owned() + "/backup")
            .json(&BackupRequest {
                challenge: server_response.challenge,
                solution,
                timestamp: server_response.timestamp,
                signature: server_response.signature,
                hash: hash.parse()?,
                backup: hex::encode(&payload),
            })
            .send()
            .await;
        match r {
            Ok(response) => {
                if response.status().is_success() {
                    Ok(true)
                } else {
                    Err(anyhow!(
                        "Server returned error status: {}",
                        response.status()
                    ))
                }
            }
            Err(e) => Err(anyhow!("Failed to send backup: {}", e)),
        }
    }

    // ── V2 helpers (ML-DSA-44) ──────────────────────────────────────────

    /// Derive a deterministic ML-DSA-44 keypair from BIP-39 seed words.
    ///
    /// seed = SHA256(entropy[0..32] || b"backup_signing")
    #[frb(ignore)]
    fn derive_mldsa_keypair(seed_words: &str) -> anyhow::Result<ml_dsa_44::MLDSA44KeyPair> {
        let mnemonic = Mnemonic::parse(seed_words).map_err(|e| anyhow!("invalid mnemonic: {e}"))?;
        let entropy = mnemonic.to_entropy_array().0;

        let mut hasher = Sha256::new();
        hasher.update(&entropy[0..32]);
        hasher.update(b"backup_signing");
        let seed: [u8; 32] = hasher.finalize().into();

        Ok(ml_dsa_44::generate_key_pair(seed))
    }

    /// SHA256(verification_key_bytes) → hex string (64 chars).
    #[frb(ignore)]
    fn compute_backup_hash(vk: &ml_dsa_44::MLDSA44VerificationKey) -> String {
        let digest = Sha256::digest(vk.as_ref());
        hex::encode(digest)
    }

    // ── Prime relay v2 (Envoy is a dumb proxy) ─────────────────────────

    /// Upload a pre-signed Prime backup to the v2 server.
    pub async fn perform_prime_backup_v2(
        v2_server_url: &str,
        proxy_port: i32,
        timestamp: u64,
        hash: Vec<u8>,
        pubkey: Vec<u8>,
        data: Vec<u8>,
        client_signature: Vec<u8>,
    ) -> anyhow::Result<bool> {
        if v2_server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }

        let body = backup_client::BackupRequest {
            timestamp,
            hash: hex::encode(&hash),
            pubkey: hex::encode(&pubkey),
            backup: hex::encode(&data),
            client_signature: hex::encode(&client_signature),
        };

        let client = Self::get_reqwest_client(proxy_port);
        let res = client
            .post(format!("{v2_server_url}/backup"))
            .json(&body)
            .send()
            .await
            .map_err(|e| anyhow!("Failed to send v2 backup: {e}"))?;

        if res.status().is_success() {
            Ok(true)
        } else {
            Err(anyhow!("v2 server returned status {}", res.status()))
        }
    }

    /// Retrieve a Prime backup from the v2 server using pre-signed auth.
    pub async fn get_prime_backup_v2(
        v2_server_url: &str,
        proxy_port: i32,
        key: Vec<u8>,
        timestamp: u64,
        signature: Vec<u8>,
    ) -> Result<Vec<u8>, GetBackupException> {
        if v2_server_url.is_empty() {
            return Err(GetBackupException::InvalidServer);
        }

        let url = format!(
            "{}/backup?key={}&ts={}&sig={}",
            v2_server_url,
            hex::encode(&key),
            timestamp,
            hex::encode(&signature),
        );

        let client = Self::get_reqwest_client(proxy_port);
        let res = match client.get(&url).send().await {
            Ok(r) => r,
            Err(_) => return Err(GetBackupException::ServerUnreachable),
        };

        let status = res.status();
        if status.as_u16() == 404 {
            return Err(GetBackupException::BackupNotFound);
        }
        if !status.is_success() {
            return Err(GetBackupException::ServerUnreachable);
        }

        let response: backup_client::BackupResponse = match res.json().await {
            Ok(r) => r,
            Err(_) => return Err(GetBackupException::ServerUnreachable),
        };

        let parsed: Vec<u8> = FromHex::from_hex(&response.backup).unwrap_or_default();
        Ok(parsed)
    }

    /// Delete a Prime backup from the v2 server using pre-signed auth.
    pub async fn delete_prime_backup_v2(
        v2_server_url: &str,
        proxy_port: i32,
        key: Vec<u8>,
        timestamp: u64,
        signature: Vec<u8>,
    ) -> anyhow::Result<u16> {
        if v2_server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }

        let url = format!(
            "{}/backup?key={}&ts={}&sig={}",
            v2_server_url,
            hex::encode(&key),
            timestamp,
            hex::encode(&signature),
        );

        let client = Self::get_reqwest_client(proxy_port);
        let res = client
            .delete(&url)
            .send()
            .await
            .map_err(|e| anyhow!("Failed to delete v2 backup: {e}"))?;

        Ok(res.status().as_u16())
    }

    // ── Envoy's own v2 backup ───────────────────────────────────────────

    /// Encrypt and upload Envoy's own backup to the v2 server.
    pub async fn perform_backup_v2(
        payload: HashMap<String, String>,
        seed_words: &str,
        v2_server_url: &str,
        local_backup: &str,
        proxy_port: i32,
        perform_cloud: bool,
    ) -> anyhow::Result<bool> {
        let backup_payload = BackupPayload {
            keys_nr: payload.len() as u8,
            data: payload.into_iter().flat_map(|(k, v)| vec![k, v]).collect(),
        };
        let backup_data =
            Self::extract_backup_data(backup_payload).context("invalid backup payload")?;

        if seed_words.is_empty() {
            anyhow::bail!("Seed words cannot be empty");
        }
        if v2_server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }

        let password = Self::get_static_secret(seed_words).context("invalid password")?;
        let encrypted = Self::encrypt_backup(backup_data, &password);

        // Save local backup
        fs::write(local_backup, &encrypted).context("failed to write local backup")?;
        if !perform_cloud {
            return Ok(true);
        }

        let kp = Self::derive_mldsa_keypair(seed_words)?;
        let backup_hash = Self::compute_backup_hash(&kp.verification_key);
        let provider = backup_client::LibcruxProvider;
        let keys = provider
            .keypair_from_bytes(kp.signing_key.as_ref(), kp.verification_key.as_ref())
            .map_err(|e| anyhow!("keypair conversion failed: {e}"))?;
        let body = backup_client::prepare_post_backup(
            &provider,
            &keys,
            &backup_hash,
            &hex::encode(&encrypted),
        )
        .map_err(|e| anyhow!("failed to prepare backup request: {e}"))?;

        let client = Self::get_reqwest_client(proxy_port);
        let res = client
            .post(format!("{v2_server_url}/backup"))
            .json(&body)
            .send()
            .await
            .map_err(|e| anyhow!("Failed to send v2 backup: {e}"))?;

        if res.status().is_success() {
            Ok(true)
        } else {
            Err(anyhow!("v2 server returned status {}", res.status()))
        }
    }

    /// Retrieve Envoy's own backup from the v2 server.
    pub async fn get_backup_v2(
        seed_words: &str,
        v2_server_url: &str,
        proxy_port: i32,
    ) -> Result<Vec<(String, String)>, GetBackupException> {
        if seed_words.is_empty() {
            return Err(GetBackupException::InvalidSeed);
        }
        if v2_server_url.is_empty() {
            return Err(GetBackupException::InvalidServer);
        }

        let kp =
            Self::derive_mldsa_keypair(seed_words).map_err(|_| GetBackupException::InvalidSeed)?;
        let backup_hash = Self::compute_backup_hash(&kp.verification_key);
        let provider = backup_client::LibcruxProvider;
        let keys = provider
            .keypair_from_bytes(kp.signing_key.as_ref(), kp.verification_key.as_ref())
            .map_err(|_| GetBackupException::InvalidSeed)?;
        let req = backup_client::prepare_get_backup(&provider, &keys, &backup_hash)
            .map_err(|_| GetBackupException::InvalidSeed)?;

        // Include our pubkey as a query param so the server can heal legacy
        // backups that were stored before sibling `<hash>.pubkey` files were
        // required. The server only uses this when no pubkey is currently
        // stored, and verifies SHA256(pubkey) == key.
        let pubkey_hex = hex::encode(kp.verification_key.as_ref());
        let url = format!(
            "{}/backup?key={}&ts={}&sig={}&pubkey={}",
            v2_server_url, req.key, req.ts, req.sig, pubkey_hex,
        );

        let client = Self::get_reqwest_client(proxy_port);
        let res = match client.get(&url).send().await {
            Ok(r) => r,
            Err(e) => {
                log::warn!("get_backup_v2 transport error: {e}");
                return Err(GetBackupException::ServerUnreachable);
            }
        };

        let status = res.status();
        if status.as_u16() == 400 {
            return Err(GetBackupException::SeedNotFound);
        }
        if status.as_u16() == 401 {
            log::warn!("get_backup_v2: v2 server returned 401 (missing/invalid pubkey)");
            return Err(GetBackupException::Unauthorized);
        }
        if status.as_u16() == 404 {
            return Err(GetBackupException::BackupNotFound);
        }
        if !status.is_success() {
            let body = res.text().await.unwrap_or_default();
            log::warn!(
                "get_backup_v2: unexpected status {} body={}",
                status.as_u16(),
                body
            );
            return Err(GetBackupException::ServerUnreachable);
        }

        let response: backup_client::BackupResponse = match res.json().await {
            Ok(r) => r,
            Err(e) => {
                log::warn!("get_backup_v2: json parse failed: {e}");
                return Err(GetBackupException::ServerUnreachable);
            }
        };

        let parsed = match FromHex::from_hex(&response.backup) {
            Ok(p) => p,
            Err(_) => return Err(GetBackupException::BackupNotFound),
        };

        let password = match Self::get_static_secret(seed_words) {
            Ok(s) => s,
            Err(_) => return Err(GetBackupException::InvalidSeed),
        };

        match Self::decrypt_backup(parsed, password) {
            Ok(d) => Ok(d),
            Err(_) => Err(GetBackupException::BackupNotFound),
        }
    }

    /// Delete Envoy's own backup from the v2 server.
    pub async fn delete_v2(
        seed_words: &str,
        v2_server_url: &str,
        proxy_port: i32,
    ) -> anyhow::Result<u16> {
        if seed_words.is_empty() {
            anyhow::bail!("Seed words cannot be empty");
        }
        if v2_server_url.is_empty() {
            anyhow::bail!("Server URL cannot be empty");
        }

        let kp = Self::derive_mldsa_keypair(seed_words)?;
        let backup_hash = Self::compute_backup_hash(&kp.verification_key);
        let provider = backup_client::LibcruxProvider;
        let keys = provider
            .keypair_from_bytes(kp.signing_key.as_ref(), kp.verification_key.as_ref())
            .map_err(|e| anyhow!("keypair conversion failed: {e}"))?;
        let req = backup_client::prepare_delete_backup(&provider, &keys, &backup_hash)
            .map_err(|e| anyhow!("failed to prepare delete request: {e}"))?;

        // Include our pubkey so the server can heal legacy backups during
        // delete (same flow as get_backup_v2).
        let pubkey_hex = hex::encode(kp.verification_key.as_ref());
        let url = format!(
            "{}/backup?key={}&ts={}&sig={}&pubkey={}",
            v2_server_url, req.key, req.ts, req.sig, pubkey_hex,
        );

        let client = Self::get_reqwest_client(proxy_port);
        let res = client
            .delete(&url)
            .send()
            .await
            .map_err(|e| anyhow!("Failed to delete v2 backup: {e}"))?;

        Ok(res.status().as_u16())
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use curve25519_parser::PublicKey;
    use mla::Layers;

    const SEED: &str =
        "abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about";
    const OTHER_SEED: &str = "zoo zoo zoo zoo zoo zoo zoo zoo zoo zoo zoo wrong";

    fn files() -> Vec<(String, String)> {
        vec![("accounts".to_string(), "[]".to_string())]
    }

    fn unencrypted_archive(files: Vec<(String, String)>) -> Vec<u8> {
        let mut config = ArchiveWriterConfig::default();
        config.disable_layer(Layers::ENCRYPT);
        let mut archive = Vec::new();
        {
            let mut mla = ArchiveWriter::from_config(&mut archive, config).unwrap();
            for (name, data) in files {
                mla.add_file(&name, data.len() as u64, data.as_bytes())
                    .unwrap();
            }
            mla.finalize().unwrap();
        }
        archive
    }

    /// Encrypted, but with the ECIES ephemeral key set to a low-order point, so the
    /// shared secret is zero and the archive opens under every private key.
    fn archive_any_key_opens(files: Vec<(String, String)>) -> Vec<u8> {
        let mut config = ArchiveWriterConfig::default();
        config.add_public_keys(&[PublicKey::from([0u8; 32])]);
        let mut archive = Vec::new();
        {
            let mut mla = ArchiveWriter::from_config(&mut archive, config).unwrap();
            for (name, data) in files {
                mla.add_file(&name, data.len() as u64, data.as_bytes())
                    .unwrap();
            }
            mla.finalize().unwrap();
        }
        // Header: "MLA", format version (u32), layers (u8), `Some` tag, ephemeral key.
        archive[9..41].fill(0);
        archive
    }

    #[test]
    fn decrypts_a_backup_for_its_seed() {
        let secret = Backup::get_static_secret(SEED).unwrap();
        let archive = Backup::encrypt_backup(files(), &secret);

        assert_eq!(Backup::decrypt_backup(archive, secret).unwrap(), files());
    }

    #[test]
    fn rejects_an_unencrypted_archive() {
        let secret = Backup::get_static_secret(SEED).unwrap();

        assert!(Backup::decrypt_backup(unencrypted_archive(files()), secret).is_err());
    }

    #[test]
    fn rejects_a_backup_for_another_seed() {
        let other = Backup::get_static_secret(OTHER_SEED).unwrap();
        let archive = Backup::encrypt_backup(files(), &other);
        let secret = Backup::get_static_secret(SEED).unwrap();

        assert!(Backup::decrypt_backup(archive, secret).is_err());
    }

    #[test]
    fn rejects_an_archive_that_opens_under_any_key() {
        let archive = archive_any_key_opens(files());
        // MLA itself opens it with an arbitrary key, so the archive is what the test claims.
        let mut arbitrary = ArchiveReaderConfig::new();
        arbitrary.add_private_keys(&[StaticSecret::from([7; 32])]);
        assert!(ArchiveReader::from_config(io::Cursor::new(archive.as_slice()), arbitrary).is_ok());

        let secret = Backup::get_static_secret(SEED).unwrap();
        assert!(Backup::decrypt_backup(archive, secret).is_err());
    }
}
