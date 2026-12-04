// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use crate::api::bip39::EnvoyBip39;
use crate::api::envoy_account::EnvoyAccount;
use crate::api::errors::{BroadcastError, RBFBumpFeeError, TxComposeError};
use crate::api::migration::get_last_used_index;
use crate::broadcast_history::{has_broadcast_txid, record_broadcast_txid};
use crate::frb_generated::StreamSink;
use chrono::Utc;
use flutter_rust_bridge::frb;
use log::{error, info};
use ngwallet::account::{Descriptor, NgAccount};
use ngwallet::bdk_electrum::electrum_client::{Client, ConfigBuilder, ElectrumApi, Socks5Config};
use ngwallet::bdk_wallet::bitcoin::{Address, Transaction, Txid};
pub use ngwallet::bdk_wallet::bitcoin::{Network, Psbt, ScriptBuf};
use ngwallet::bdk_wallet::chain::spk_client::{FullScanRequest, SyncRequest};
use ngwallet::bdk_wallet::rusqlite::Connection;
use ngwallet::bdk_wallet::{KeychainKind, Update};
use ngwallet::config::{
    AddressType, NgAccountBackup, NgAccountBuilder, NgAccountConfig, NgDescriptor,
};
use ngwallet::fee_rate::{FeeRateSatPerKvb, FeeRateSatPerKwu};
use ngwallet::ngwallet::NgWallet;
use ngwallet::send::{DraftTransaction, TransactionFeeResult, TransactionParams};
use ngwallet::transaction;
use ngwallet::transaction::Output;

use anyhow::anyhow;
use ngwallet::db::RedbMetaStorage;
use std::collections::{HashMap, HashSet};
use std::path::{Path, PathBuf};
use std::str::FromStr;
use std::sync::{Arc, Mutex};
use std::time::{Duration, SystemTime, UNIX_EPOCH};

#[frb(init)]
pub fn init_app() {
    setup_log_to_console();
}

fn setup_log_to_console() {
    #[cfg(target_os = "android")]
    let _ = android_logger::init_once(
        android_logger::Config::default().with_max_level(log::LevelFilter::Info),
    );

    #[cfg(target_os = "ios")]
    let _ = oslog::OsLogger::new("frb_user")
        .level_filter(log::LevelFilter::Info)
        .init();

    #[cfg(target_family = "wasm")]
    let _ = crate::misc::web_utils::WebConsoleLogger::init();
}

#[derive(Clone)]
pub struct EnvoyAccountHandler {
    pub stream_sink: Option<StreamSink<EnvoyAccount>>,
    pub ng_account: Arc<Mutex<NgAccount<Connection>>>,
    //temporary list of transactions,which are not yet in the wallet yet
    mempool_txs: Vec<transaction::BitcoinTransaction>,
    //account to access handler, lifting id from ng_account
    id: String,
    last_event: Option<EnvoyAccount>,
    directory_path: String,
}

#[frb(external)]
impl transaction::Output {
    #[frb(sync)]
    pub fn get_id(&self) -> String {}
}

#[frb(
    mirror(Network),
    dart_code = "
    @override
  String toString() {
    switch (this) {
      case Network.bitcoin:
        return \"mainnet\";
      case Network.testnet:
        return \"testnet\";
      case Network.testnet4:
        return \"testnet\";
      case Network.signet:
        return \"signet\";
      case Network.regtest:
        return \"regtest\";
    }
  }
"
)]
pub enum _Network {
    /// Mainnet Bitcoin.
    Bitcoin,
    /// Bitcoin's testnet network. (In future versions this will be combined
    /// into a single variant containing the version)
    Testnet,
    /// Bitcoin's testnet4 network. (In future versions this will be combined
    /// into a single variant containing the version)
    Testnet4,
    /// Bitcoin's signet network.
    Signet,
    /// Bitcoin's regtest network.
    Regtest,
}

// Envoy Wallet is a wrapper around NgWallet for Envoy app specific functionalities
impl EnvoyAccountHandler {
    #[allow(clippy::too_many_arguments)]
    pub fn new_from_descriptor(
        name: String,
        device_serial: Option<String>,
        date_added: Option<String>,
        address_type: AddressType,
        color: String,
        index: u32,
        descriptors: Vec<NgDescriptor>,
        db_path: String,
        network: Network,
        id: String,
        seed_has_passphrase: bool,
    ) -> anyhow::Result<EnvoyAccountHandler> {
        let descriptors = Self::get_descriptors(&descriptors, db_path.clone());

        let ng_account = NgAccountBuilder::default()
            .name(name.clone())
            .color(color.clone())
            .descriptors(descriptors)
            .device_serial(device_serial)
            .date_added(date_added)
            .date_synced(None)
            .account_path(Some(db_path.clone()))
            .network(network)
            .id(id.clone())
            .preferred_address_type(address_type)
            .index(index)
            .seed_has_passphrase(seed_has_passphrase)
            .build_from_file(Some(db_path.clone()));
        match ng_account {
            Ok(ng_account) => match ng_account.persist() {
                Ok(_) => Ok(EnvoyAccountHandler {
                    stream_sink: None,
                    mempool_txs: vec![],
                    id: id.clone(),
                    ng_account: Arc::new(Mutex::new(ng_account)),
                    directory_path: db_path.clone(),
                    last_event: None,
                }),
                Err(_) => Err(anyhow!("Failed to persist account")),
            },
            Err(e) => Err(anyhow!("Failed to create account : {}", e)),
        }
    }

    #[allow(clippy::too_many_arguments)]
    pub fn migrate(
        name: String,
        id: String,
        device_serial: Option<String>,
        date_added: Option<String>,
        address_type: AddressType,
        color: String,
        index: u32,
        descriptors: Vec<NgDescriptor>,
        db_path: String,
        legacy_sled_db_path: Vec<String>,
        network: Network,
    ) -> anyhow::Result<EnvoyAccountHandler> {
        let descriptors = Self::get_descriptors(&descriptors, db_path.clone());

        let ng_account = NgAccountBuilder::default()
            .name(name.clone())
            .color(color.clone())
            .descriptors(descriptors)
            .device_serial(device_serial)
            .date_added(date_added)
            .date_synced(None)
            .account_path(Some(db_path.clone()))
            .network(network)
            .id(id.clone())
            .preferred_address_type(address_type)
            .index(index)
            .build_from_file(Some(db_path.clone()));

        match ng_account {
            Ok(ng_account) => {
                let account = EnvoyAccountHandler {
                    stream_sink: None,
                    mempool_txs: vec![],
                    id: id.clone(),
                    ng_account: Arc::new(Mutex::new(ng_account)),
                    directory_path: db_path.clone(),
                    last_event: None,
                };

                for (index, sled_path) in legacy_sled_db_path.iter().enumerate() {
                    let sled_db_path = Path::new(&sled_path).to_path_buf();
                    let indexes = get_last_used_index(&sled_db_path, name.clone());
                    info!(
                        "Opening sled database at: {} {:?}",
                        sled_db_path.clone().display(),
                        indexes.clone()
                    );
                    let account = account.ng_account.lock().unwrap();
                    let ngwallet = &mut account.wallets.write().unwrap()[index];
                    match ngwallet.reveal_addresses_up_to(
                        KeychainKind::Internal,
                        *indexes.get(&KeychainKind::Internal).unwrap_or(&0),
                    ) {
                        Ok(_) => {
                            info!("Revealed addresses up to index Internal: {:?}", indexes);
                        }
                        Err(e) => {
                            info!("Error  up to index Internal: {:?}", e);
                        }
                    };

                    match ngwallet.reveal_addresses_up_to(
                        KeychainKind::External,
                        *indexes.get(&KeychainKind::External).unwrap_or(&0),
                    ) {
                        Ok(_) => {
                            info!("Revealed addresses up to index External: {:?}", indexes);
                        }
                        Err(e) => {
                            info!("Error  up to index External: {:?}", e);
                        }
                    };
                }

                Ok(account)
            }
            Err(er) => Err(anyhow::anyhow!("Failed to create account: {}", er)),
        }
    }

    pub fn stream(&mut self, stream_sink: StreamSink<EnvoyAccount>) {
        self.stream_sink = Some(stream_sink);
    }

    pub fn open_account(db_path: String) -> anyhow::Result<EnvoyAccountHandler> {
        let config = NgAccountConfig::from_file(Some(db_path.clone()));
        let Some(config) = config else {
            return Err(anyhow::anyhow!("Failed to read config"));
        };
        match Self::from_config(db_path, config) {
            Ok(account) => Ok(account),
            Err(err) => Err(anyhow!("Failed to load account: {}", err)),
        }
    }

    pub fn deserialize_backup(backup_json: &str) -> anyhow::Result<NgAccountBackup> {
        match NgAccountBackup::deserialize(backup_json) {
            Ok(backup) => Ok(backup),
            Err(er) => Err(anyhow::anyhow!(
                "Failed to deserialize backup json: {:?}",
                er
            )),
        }
    }

    pub fn from_config(
        db_path: String,
        config: NgAccountConfig,
    ) -> anyhow::Result<EnvoyAccountHandler> {
        let descriptors = config
            .descriptors
            .iter()
            .enumerate()
            .map(|(index, descriptor)| {
                let internal = descriptor.clone().internal;
                let external = descriptor.clone().external;
                let bdk_db_path = Path::new(&db_path.clone()).join(format!(
                    "wallet_{}_{:?}.sqlite",
                    index, descriptor.address_type
                ));
                Descriptor {
                    internal: internal.clone(),
                    external,
                    bdk_persister: Arc::new(Mutex::new(Connection::open(bdk_db_path).unwrap())),
                }
            })
            .collect();

        let ng_account = NgAccount::open_account_from_file(descriptors, Some(db_path.clone()));
        match ng_account {
            Ok(ng_account) => {
                let account = EnvoyAccountHandler {
                    stream_sink: None,
                    mempool_txs: vec![],
                    id: ng_account.config.clone().read().unwrap().clone().id,
                    ng_account: Arc::new(Mutex::new(ng_account)),
                    directory_path: db_path.clone(),
                    last_event: None,
                };

                Ok(account)
            }
            Err(e) => Err(anyhow::anyhow!("Failed to open account: {}", e)),
        }
    }

    pub fn rename_account(&mut self, name: &str) -> anyhow::Result<()> {
        {
            let account = self.ng_account.lock().unwrap();
            account.rename(name).unwrap();
        }
        self.send_update();
        Ok(())
    }

    pub fn set_archived(&mut self, archived: bool) -> anyhow::Result<()> {
        {
            let account = self.ng_account.lock().unwrap();
            account.config.write().unwrap().archived = archived;
        }
        self.send_update();
        Ok(())
    }

    pub fn set_color(&mut self, color: String) -> anyhow::Result<()> {
        {
            let account = self.ng_account.lock().unwrap();
            account.config.write().unwrap().color = color;
            account.persist()?;
        }
        self.send_update();
        Ok(())
    }

    #[frb(sync)]
    pub fn get_directory_path(&self) -> String {
        self.directory_path.clone()
    }

    pub fn set_preferred_address_type(&mut self, address_type: AddressType) -> anyhow::Result<()> {
        {
            let account = self.ng_account.lock().unwrap();
            account.set_preferred_address_type(address_type).unwrap();
        }
        self.send_update();
        Ok(())
    }

    pub fn state(&mut self) -> anyhow::Result<EnvoyAccount> {
        match self.ng_account.lock() {
            Ok(account) => {
                let config = account.config.read().unwrap().clone();
                let balance = account.balance().unwrap_or_default().total().to_sat();
                let wallet_transactions = account.transactions().unwrap_or_default();
                let mut utxo = account.utxos().unwrap_or_default();
                let tags = account.list_tags().unwrap_or_default();
                for u in utxo.iter_mut() {
                    if let Some(ref t) = u.tag {
                        if !t.is_empty() && !tags.iter().any(|reg| reg.eq_ignore_ascii_case(t)) {
                            u.tag = None;
                        }
                    }
                }
                let mut transactions = vec![];

                wallet_transactions.clone().iter().for_each(|tx| {
                    transactions.push(tx.clone());
                });

                for (index, tx) in self.mempool_txs.clone().iter().enumerate() {
                    let tx_id = tx.tx_id.to_string();
                    let mut found = false;
                    for wallet_tx in wallet_transactions.clone().iter() {
                        if wallet_tx.tx_id == tx_id {
                            found = true;
                            self.mempool_txs.remove(index);
                            break;
                        }
                    }
                    if !found {
                        transactions.push(tx.clone());
                    }
                }
                let next_address = account
                    .next_address()
                    .unwrap_or_default()
                    .iter()
                    .map(|(address, address_type)| (address.to_string(), *address_type))
                    .collect::<Vec<(String, AddressType)>>();

                let mut external_public_descriptors = account.get_external_public_descriptors();
                external_public_descriptors.retain(|(address_type, _)| {
                    *address_type == AddressType::P2tr || *address_type == AddressType::P2wpkh
                });

                Ok(EnvoyAccount {
                    name: config.name.clone(),
                    color: config.color.clone(),
                    device_serial: config.device_serial.clone(),
                    date_added: config.date_added.clone(),
                    preferred_address_type: config.preferred_address_type,
                    index: config.index,
                    descriptors: config.descriptors.clone(),
                    date_synced: config.date_synced.clone(),
                    network: config.network,
                    id: config.id.clone(),
                    is_hot: account.is_hot(),
                    seed_has_passphrase: config.seed_has_passphrase,
                    next_address,
                    balance,
                    transactions,
                    unlocked_balance: 0,
                    utxo: utxo.clone(),
                    tags,
                    xfp: account.get_xfp().to_lowercase(),
                    external_public_descriptors,
                    archived: config.archived,
                })
            }
            Err(error) => Err(anyhow!("Failed to lock account: {}", error)),
        }
    }

    pub fn next_address(&mut self) -> Vec<(String, AddressType)> {
        self.ng_account
            .lock()
            .unwrap()
            .next_address()
            .unwrap()
            .iter()
            .map(|(address_info, address_type)| (address_info.address.to_string(), *address_type))
            .collect::<Vec<(String, AddressType)>>()
    }

    /// Get addresses for the given index range without revealing them.
    /// Set `is_change` to true for change addresses, false for receive addresses.
    pub fn peek_addresses(
        &self,
        address_type: AddressType,
        from_index: u32,
        to_index: u32,
        is_change: bool,
    ) -> Vec<(u32, String)> {
        let account = self.ng_account.lock().unwrap();
        let wallets = account.wallets.read().unwrap();

        // Find wallet matching address_type
        let wallet = wallets.iter().find(|w| w.address_type == address_type);
        let keychain = if is_change {
            KeychainKind::Internal
        } else {
            KeychainKind::External
        };

        if let Some(ng_wallet) = wallet {
            let bdk_wallet = ng_wallet.bdk_wallet.lock().unwrap();
            (from_index..to_index)
                .filter_map(|idx| {
                    bdk_wallet
                        .peek_address(keychain, idx)
                        .address
                        .to_string()
                        .into()
                })
                .enumerate()
                .map(|(i, addr)| (from_index + i as u32, addr))
                .collect()
        } else {
            vec![]
        }
    }

    pub fn request_full_scan(
        &mut self,
        address_type: AddressType,
    ) -> Arc<Mutex<Option<FullScanRequest<KeychainKind>>>> {
        let scan_request_result = self
            .ng_account
            .lock()
            .unwrap()
            .full_scan_request(address_type);
        match scan_request_result {
            Ok((_, request)) => Arc::new(Mutex::new(Some(request))),
            Err(_) => Arc::new(Mutex::new(None)),
        }
    }

    pub fn update_broadcast_state(&mut self, draft_transaction: DraftTransaction) {
        let transaction = Self::extract_broadcast_transaction(&draft_transaction.psbt)
            .expect("Failed to extract already-broadcast transaction");
        let txid = transaction.compute_txid();
        let draft = draft_transaction.transaction;
        {
            let account = self.ng_account.lock().unwrap();
            if let Some(note) = draft.note {
                account
                    .set_note_unchecked(&txid.to_string(), &note)
                    .unwrap();
            }
            for output in draft.outputs {
                if let Some(tag) = output.tag {
                    account
                        .set_tag(&format!("{txid}:{}", output.vout), &tag)
                        .unwrap();
                }
            }
            let std_time = SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .unwrap_or(Duration::from_secs(0))
                .as_secs();

            account
                .get_coordinator_wallet()
                .insert_tx(transaction.clone(), std_time + 1000);
            account.mark_utxo_as_used(transaction);
            account
                .persist()
                .expect("Failed to persist account after broadcast");
        }
        self.send_update();
    }

    #[allow(clippy::type_complexity)]
    pub async fn sync_request(
        &mut self,
        address_type: AddressType,
    ) -> Arc<Mutex<Option<SyncRequest<(KeychainKind, u32)>>>> {
        let sync_req = self.ng_account.lock().unwrap().sync_request(address_type);
        match sync_req {
            Ok((_, request)) => Arc::new(Mutex::new(Some(request))),
            Err(_) => Arc::new(Mutex::new(None)),
        }
    }

    #[allow(clippy::type_complexity)]
    pub async fn fetch_electrum_fee(
        txid: &str,
        electrum_server: &str,
        tor_port: Option<u16>,
        validate_domain: Option<bool>,
    ) -> Option<u64> {
        let socks_proxy = tor_port.map(|port| format!("127.0.0.1:{}", port));
        let socks_proxy = socks_proxy.as_deref();
        NgAccount::<Connection>::fetch_fee_from_electrum(
            txid,
            electrum_server,
            socks_proxy,
            validate_domain,
        )
    }

    pub fn update_tx_fee(
        &mut self,
        transaction: transaction::BitcoinTransaction,
        fee: u64,
    ) -> anyhow::Result<()> {
        {
            let account = self
                .ng_account
                .lock()
                .expect("Unable to lock account,failed to update tx fee");
            account.update_fee(&transaction.tx_id, fee)?;
            account.persist()?;
        }
        self.send_update();
        Ok(())
    }

    #[allow(clippy::type_complexity)]
    pub async fn sync_wallet(
        sync_request: Arc<Mutex<Option<SyncRequest<(KeychainKind, u32)>>>>,
        electrum_server: &str,
        tor_port: Option<u16>,
        validate_domain: Option<bool>,
    ) -> anyhow::Result<Arc<Mutex<Update>>> {
        info!(
            "Current Thread request: {:?}, {:?}",
            std::thread::current().name(),
            std::thread::current().id()
        );
        let socks_proxy = tor_port.map(|port| format!("127.0.0.1:{}", port));
        let socks_proxy = socks_proxy.as_deref();
        let mut scan_request_guard = sync_request
            .lock()
            .map_err(|e| anyhow!("Failed to lock sync request mutex: {}", e))?;
        if let Some(sync_request) = scan_request_guard.take() {
            let update = NgWallet::<Connection>::sync(
                sync_request,
                electrum_server,
                socks_proxy,
                validate_domain,
            )
            .map_err(|e| anyhow!("Electrum sync failed: {}", e))?;
            Ok(Arc::new(Mutex::new(Update::from(update))))
        } else {
            Err(anyhow!("No sync request found"))
        }
    }

    pub async fn scan_wallet(
        scan_request: Arc<Mutex<Option<FullScanRequest<KeychainKind>>>>,
        electrum_server: &str,
        tor_port: Option<u16>,
        stop_gap: Option<u16>,
        validate_domain: Option<bool>,
    ) -> anyhow::Result<Arc<Mutex<Update>>> {
        let stop_gap_usize = stop_gap.map(|v| v as usize);
        let socks_proxy = tor_port.map(|port| format!("127.0.0.1:{}", port));
        let socks_proxy = socks_proxy.as_deref();
        let mut scan_request_guard = scan_request
            .lock()
            .map_err(|e| anyhow!("Failed to lock scan request mutex: {}", e))?;
        if let Some(scan_request) = scan_request_guard.take() {
            let res = NgWallet::<Connection>::scan(
                scan_request,
                electrum_server,
                socks_proxy,
                stop_gap_usize,
                validate_domain,
            );
            match res {
                Ok(update) => Ok(Arc::new(Mutex::new(Update::from(update)))),
                Err(er) => Err(anyhow!("Error during scan: {}", er)),
            }
        } else {
            Err(anyhow!("No Scan request found"))
        }
    }

    pub async fn apply_update(&mut self, update: Arc<Mutex<Update>>, address_type: AddressType) {
        let scan_request_guard = update.lock().unwrap();
        {
            let account = self.ng_account.lock().unwrap();
            account
                .apply((address_type, scan_request_guard.to_owned()))
                .unwrap();
            account.config.write().unwrap().date_synced = Some(format!("{:?}", Utc::now()));
            account
                .persist()
                .expect("Failed to persist account after scan");
        }
        self.send_update();
    }

    pub fn send_update(&mut self) {
        if let Some(sink) = self.stream_sink.clone() {
            let current_state = self.state().unwrap();
            self.last_event = Some(current_state.clone());
            sink.add(current_state).unwrap();
        };
    }

    #[frb(sync)]
    pub fn balance(&mut self) -> u64 {
        self.ng_account
            .lock()
            .unwrap()
            .balance()
            .unwrap()
            .total()
            .to_sat()
    }
    pub fn utxo(&mut self) -> Vec<transaction::Output> {
        self.ng_account.lock().unwrap().utxos().unwrap_or_default()
    }
    pub fn transactions(&mut self) -> Vec<transaction::BitcoinTransaction> {
        self.ng_account.lock().unwrap().transactions().unwrap()
    }
    pub fn set_tag(&mut self, utxo: &transaction::Output, tag: &str) -> anyhow::Result<bool> {
        let status = self
            .ng_account
            .lock()
            .unwrap()
            .set_tag(utxo.get_id().as_str(), tag);
        self.send_update();
        status
    }
    pub fn set_do_not_spend(&mut self, utxo: &Output, do_not_spend: bool) -> anyhow::Result<()> {
        {
            if self.last_event.is_some() {
                let current_state = self.last_event.as_ref().unwrap();
                let mut current_state = current_state.clone();
                current_state.utxo.iter_mut().for_each(|x| {
                    if x.get_id() == utxo.get_id() {
                        x.do_not_spend = do_not_spend;
                    }
                });
                if let Some(sink) = self.stream_sink.clone() {
                    sink.add(current_state).unwrap();
                };
            } else {
                info!("No last event to update");
            }
        }
        let result = self
            .ng_account
            .lock()
            .unwrap()
            .set_do_not_spend(utxo.get_id().as_str(), do_not_spend);
        self.send_update();
        result
    }

    pub fn set_do_not_spend_multiple(
        &mut self,
        utxo: &[Output],
        do_not_spend: bool,
    ) -> anyhow::Result<()> {
        let utxo_ids: HashSet<String> = utxo.iter().map(|u| u.get_id()).collect();
        {
            //for immediate UI feedback, update the last event with the new do_not_spend status
            if self.last_event.is_some() {
                let current_state = self.last_event.as_ref().unwrap();
                let mut current_state = current_state.clone();
                current_state.utxo.iter_mut().for_each(|x| {
                    if utxo_ids.contains(&x.get_id()) {
                        x.do_not_spend = do_not_spend;
                    }
                });
                if let Some(sink) = self.stream_sink.clone() {
                    sink.add(current_state).unwrap();
                };
            }
        }
        utxo.iter().for_each(|output| {
            self.ng_account
                .lock()
                .unwrap()
                .set_do_not_spend(output.get_id().as_str(), do_not_spend)
                .unwrap();
        });
        self.send_update();
        Ok(())
    }
    pub fn set_tags(&mut self, utxos: Vec<Output>, tag: &str) -> anyhow::Result<()> {
        {
            //for immediate UI feedback, update the last event with the new do_not_spend status
            if self.last_event.is_some() {
                let current_state = self.last_event.as_ref().unwrap();
                let mut current_state = current_state.clone();
                current_state.utxo.iter_mut().for_each(|x| {
                    if utxos.iter().any(|u| u.get_id() == x.get_id()) {
                        x.tag = if tag.is_empty() {
                            None
                        } else {
                            Some(tag.to_string())
                        };
                    }
                });
                if let Some(sink) = self.stream_sink.clone() {
                    sink.add(current_state).unwrap();
                };
            }
        }
        // Collect old tag names before clearing, so we can clean TAGS_LIST if needed.
        let unique_old_tags: std::collections::HashSet<String> = utxos
            .iter()
            .filter_map(|u| u.tag.clone())
            .filter(|t| !t.is_empty())
            .collect();

        utxos.iter().for_each(|output| {
            self.ng_account
                .lock()
                .unwrap()
                .set_tag(output.get_id().as_str(), tag)
                .unwrap();
        });

        if tag.is_empty() {
            let all_utxos = self.ng_account.lock().unwrap().utxos().unwrap();
            for old_tag in &unique_old_tags {
                let still_used = all_utxos.iter().any(|u| {
                    u.tag
                        .as_ref()
                        .map(|t| !t.is_empty() && t.to_lowercase() == old_tag.to_lowercase())
                        .unwrap_or(false)
                });
                if !still_used {
                    self.ng_account
                        .lock()
                        .unwrap()
                        .remove_tag(old_tag.as_str(), None)
                        .unwrap();
                }
            }
        }
        self.send_update();
        Ok(())
    }
    pub fn rename_tag(
        &mut self,
        existing_tag: &str,
        new_tag: Option<String>,
    ) -> anyhow::Result<()> {
        //update tag listing table with new tag
        let new_tag_ref = new_tag.as_deref();
        self.ng_account
            .lock()
            .unwrap()
            .remove_tag(existing_tag, new_tag_ref)
            .unwrap();
        self.send_update();
        Ok(())
    }
    pub fn set_note(&mut self, tx_id: &str, note: &str) -> anyhow::Result<bool> {
        let result = self.ng_account.lock().unwrap().set_note(tx_id, note);
        self.send_update();
        result
    }
    #[frb(sync)]
    pub fn is_hot(&self) -> bool {
        self.ng_account.lock().unwrap().is_hot()
    }
    #[frb(sync)]
    pub fn config(&self) -> NgAccountConfig {
        self.ng_account
            .lock()
            .unwrap()
            .config
            .read()
            .unwrap()
            .clone()
    }
    #[frb(sync)]
    pub fn id(&self) -> String {
        self.id.clone()
    }

    pub fn get_max_fee(
        &mut self,
        transaction_params: TransactionParams,
    ) -> Result<TransactionFeeResult, TxComposeError> {
        self.ng_account
            .lock()
            .unwrap()
            .get_max_fee(transaction_params)
            .map_err(TxComposeError::map_err)
    }

    pub fn compose_psbt(
        &mut self,
        transaction_params: TransactionParams,
    ) -> Result<DraftTransaction, TxComposeError> {
        self.ng_account
            .lock()
            .unwrap()
            .compose_psbt(transaction_params)
            .map_err(TxComposeError::map_err)
    }

    pub fn compose_cancellation_tx(
        &mut self,
        bitcoin_transaction: transaction::BitcoinTransaction,
    ) -> Result<DraftTransaction, RBFBumpFeeError> {
        self.require_recorded_broadcast(&bitcoin_transaction.tx_id)?;
        self.ng_account
            .lock()
            .unwrap()
            .compose_cancellation_tx(bitcoin_transaction)
            .map_err(RBFBumpFeeError::from)
    }

    fn require_recorded_broadcast(&self, txid: &str) -> Result<(), RBFBumpFeeError> {
        // shortcut: Only local sends are eligible until ngwallet verifies unconfirmed spends.
        let txid = Txid::from_str(txid).map_err(|_| RBFBumpFeeError::UnrecordedTransaction)?;
        match has_broadcast_txid(Path::new(&self.directory_path), txid) {
            Ok(true) => Ok(()),
            Ok(false) => Err(RBFBumpFeeError::UnrecordedTransaction),
            Err(error) => {
                error!("Failed to read broadcast history: {error}");
                Err(RBFBumpFeeError::UnrecordedTransaction)
            }
        }
    }

    pub fn get_max_bump_fee_rates(
        &mut self,
        selected_outputs: Vec<transaction::Output>,
        bitcoin_transaction: transaction::BitcoinTransaction,
    ) -> Result<TransactionFeeResult, RBFBumpFeeError> {
        self.require_recorded_broadcast(&bitcoin_transaction.tx_id)?;
        self.ng_account
            .lock()
            .unwrap()
            .get_max_bump_fee(selected_outputs, bitcoin_transaction)
            .map_err(RBFBumpFeeError::from)
    }

    pub fn compose_rbf_psbt(
        &mut self,
        selected_outputs: Vec<transaction::Output>,
        fee_rate: u64,
        bitcoin_transaction: transaction::BitcoinTransaction,
        note: Option<String>,
        tag: Option<String>,
    ) -> Result<DraftTransaction, RBFBumpFeeError> {
        self.require_recorded_broadcast(&bitcoin_transaction.tx_id)?;
        self.ng_account
            .lock()
            .map_err(|_| RBFBumpFeeError::WalletNotAvailable)?
            .get_rbf_draft_tx(
                selected_outputs,
                bitcoin_transaction,
                FeeRateSatPerKwu::from(FeeRateSatPerKvb(fee_rate)),
                None,
                None,
                note,
                tag,
            )
            .map_err(RBFBumpFeeError::from)
    }

    pub fn decode_psbt(
        draft_transaction: DraftTransaction,
        psbt: &[u8],
    ) -> anyhow::Result<DraftTransaction> {
        NgAccount::<Connection>::decode_psbt(draft_transaction, psbt)
    }

    pub fn broadcast(
        account_directory: &str,
        psbt: &[u8],
        electrum_server: &str,
        tor_port: Option<u16>,
        validate_domain: Option<bool>,
    ) -> Result<String, BroadcastError> {
        let transaction = Self::extract_broadcast_transaction(psbt)?;
        let txid = transaction.compute_txid();
        if let Err(error) = record_broadcast_txid(Path::new(account_directory), txid) {
            error!("Failed to record broadcast history: {error}");
        }
        let socks_proxy = tor_port.map(|port| format!("127.0.0.1:{port}"));
        let config = ConfigBuilder::new()
            .timeout(Some(30))
            .retry(3)
            .socks5(socks_proxy.as_deref().map(Socks5Config::new))
            .validate_domain(validate_domain.unwrap_or(true))
            .build();
        let client = Client::from_config(electrum_server, config).map_err(BroadcastError::from)?;
        let reported_txid = client
            .transaction_broadcast(&transaction)
            .map_err(BroadcastError::from)?;
        if reported_txid != txid {
            return Err(BroadcastError::NetworkError(
                "Electrum returned an unexpected transaction ID".to_string(),
            ));
        }
        Ok(txid.to_string())
    }

    fn extract_broadcast_transaction(psbt: &[u8]) -> Result<Transaction, BroadcastError> {
        let psbt = Psbt::deserialize(psbt).map_err(|error| {
            BroadcastError::Message(format!("Failed to deserialize PSBT: {error}"))
        })?;
        psbt.extract_tx().map_err(|error| {
            BroadcastError::Message(format!("Failed to extract transaction from PSBT: {error}"))
        })
    }
    pub fn validate_address(address: &str, network: Option<Network>) -> bool {
        match Address::from_str(address) {
            Ok(address) => match network {
                None => true,
                Some(network) => address.require_network(network).is_ok(),
            },
            Err(_) => false,
        }
    }

    pub fn add_descriptor(&mut self, ng_descriptor: NgDescriptor) -> anyhow::Result<()> {
        let result = {
            let account = self.ng_account.lock().unwrap_or_else(|poisoned| {
                log::warn!("Mutex was poisoned, recovering...");
                poisoned.into_inner()
            });
            let path = Self::bdk_db_path(
                &self.directory_path,
                account.config.read().unwrap().descriptors.len(),
                &ng_descriptor,
            );
            if path.exists() {
                return Err(anyhow!("Descriptor already exists"));
            }
            let descriptor = Self::get_descriptor(&ng_descriptor, path);
            account.add_new_descriptor(&descriptor, None)
        };
        match result {
            Ok(_) => {
                self.send_update();
                Ok(())
            }
            Err(err) => Err(anyhow!("Failed to add descriptor : {:?}", err)),
        }
    }

    fn get_descriptors(
        descriptors: &[NgDescriptor],
        db_path: String,
    ) -> Vec<Descriptor<Connection>> {
        descriptors
            .iter()
            .enumerate()
            .map(|(index, descriptor)| {
                Self::get_descriptor(descriptor, Self::bdk_db_path(&db_path, index, descriptor))
            })
            .collect::<Vec<Descriptor<Connection>>>()
    }

    fn get_descriptor(descriptor: &NgDescriptor, bdk_db_path: PathBuf) -> Descriptor<Connection> {
        let internal = descriptor.clone().internal;
        let external = descriptor.clone().external;
        let connection = Connection::open(bdk_db_path).unwrap();
        Descriptor {
            internal: internal.clone(),
            external,
            bdk_persister: Arc::new(Mutex::new(connection)),
        }
    }

    fn bdk_db_path(db_path: &str, index: usize, descriptor: &NgDescriptor) -> PathBuf {
        let bdk_db_path = Path::new(&db_path.to_owned()).join(format!(
            "wallet_{}_{:?}.sqlite",
            index, descriptor.address_type
        ));
        bdk_db_path
    }

    pub fn get_account_backup(&mut self) -> anyhow::Result<String> {
        let account = self.ng_account.lock().unwrap_or_else(|poisoned| {
            log::warn!("Mutex was poisoned, recovering...");
            poisoned.into_inner()
        });

        match account.get_backup_json() {
            Ok(json) => Ok(json),
            Err(er) => Err(anyhow!("Failed to get backup {:?}", er)),
        }
    }

    pub fn restore_from_backup(
        backup: NgAccountBackup,
        db_path: String,
        seed: Option<String>,
        passphrase: Option<String>,
    ) -> anyhow::Result<EnvoyAccountHandler> {
        let config = backup.ng_account_config;
        let indexes = backup.last_used_index;
        if config.descriptors.is_empty() && seed.is_none() {
            return Err(anyhow!("No descriptors or seed required for restore"));
        }
        let descriptors = {
            if config.descriptors.is_empty() {
                match EnvoyBip39::derive_descriptor_from_seed(
                    seed.unwrap().as_str(),
                    config.network,
                    passphrase,
                ) {
                    Ok(descriptors) => {
                        let ng_descriptors = descriptors
                            .iter()
                            .filter(|descriptor| {
                                //envoy hot wallets only support  P2wpkh, P2tr
                                descriptor.address_type == AddressType::P2tr
                                    || descriptor.address_type == AddressType::P2wpkh
                            })
                            .map(|descriptor| NgDescriptor {
                                internal: descriptor.internal_descriptor.clone(),
                                external: Some(descriptor.external_descriptor.clone()),
                                address_type: descriptor.address_type,
                                export_addr_hint: None,
                            })
                            .collect::<Vec<NgDescriptor>>();
                        Self::get_descriptors(&ng_descriptors, db_path.clone())
                    }
                    Err(err) => {
                        return Err(anyhow!("Failed to derive descriptor from seed: {:?}", err));
                    }
                }
            } else {
                Self::get_descriptors(&config.descriptors, db_path.clone())
            }
        };

        let ng_account = NgAccountBuilder::default()
            .name(config.name.clone())
            .color(config.color.clone())
            .descriptors(descriptors)
            .device_serial(config.device_serial)
            .date_added(config.date_added)
            .date_synced(config.date_synced)
            .account_path(Some(db_path.clone()))
            .network(config.network)
            .id(config.id.clone())
            .seed_has_passphrase(config.seed_has_passphrase)
            .preferred_address_type(config.preferred_address_type)
            .index(config.index)
            .build_from_file(Some(db_path.clone()));

        match ng_account {
            Ok(account) => {
                // Reveal addresses up to the last used index
                for wallet in &mut *account.wallets.write().unwrap() {
                    let address_type = wallet.address_type;
                    for index in &indexes {
                        if index.0 == address_type {
                            info!("Revealing addresses up to index: {:?}", index);
                            wallet
                                .reveal_addresses_up_to(index.1, index.2)
                                .unwrap_or_default();
                        }
                    }
                }
                let mut handler = EnvoyAccountHandler {
                    stream_sink: None,
                    mempool_txs: vec![],
                    id: config.id.clone(),
                    ng_account: Arc::new(Mutex::new(account)),
                    directory_path: db_path.clone(),
                    last_event: None,
                };
                handler.migrate_meta(backup.notes, backup.tags, backup.do_not_spend);
                Ok(handler)
            }
            Err(err) => Err(anyhow!("Failed to create account: {:?}", err)),
        }
    }

    pub fn migrate_meta(
        &mut self,
        notes: HashMap<String, String>,
        tags: HashMap<String, String>,
        do_not_spend: HashMap<String, bool>,
    ) {
        notes.iter().for_each(|(tx_id, note)| {
            info!("Migrating transaction note");
            self.ng_account
                .lock()
                .expect("couldnt lock ngaccount")
                .set_note(tx_id, note)
                .expect("Failed to set note ");
        });
        tags.iter().for_each(|(tx_id, tag)| {
            self.ng_account
                .lock()
                .expect("couldnt lock ngaccount")
                .set_tag(tx_id, tag)
                .expect("Failed to set note ");
        });
        do_not_spend.iter().for_each(|(tx_id, spend_state)| {
            self.ng_account
                .lock()
                .expect("couldnt lock ngaccount")
                .set_do_not_spend(tx_id, *spend_state)
                .expect("Failed to set note ");
        });
    }

    #[frb(sync)]
    pub fn get_config_from_backup(backup_json: &str) -> anyhow::Result<NgAccountConfig> {
        match NgAccountBackup::deserialize(backup_json) {
            Ok(backup) => {
                let config = backup.ng_account_config;
                Ok(config)
            }
            Err(_) => {
                return Err(anyhow!("Failed to deserialize backup"));
            }
        }
    }

    pub fn delete_account(&mut self) -> anyhow::Result<()> {
        // Close database connections before removing files.
        // Open handles can prevent directory deletion on some platforms.
        self.ng_account.lock().unwrap().close();
        self.stream_sink = None;
        self.mempool_txs.clear();

        let db_path = Path::new(&self.directory_path);
        if db_path.exists() {
            std::fs::remove_dir_all(db_path)
                .map_err(|e| anyhow!("Failed to remove account directory: {}", e))?;
        }
        Ok(())
    }

    pub fn add_account_from_config(
        config: NgAccountConfig,
        db_path: String,
    ) -> anyhow::Result<EnvoyAccountHandler> {
        let descriptors = Self::get_descriptors(&config.descriptors, db_path.clone());
        let meta_storage = Arc::new(RedbMetaStorage::from_file(Some(db_path.clone()))?);
        let ng_account = NgAccount::new_from_descriptors(config.clone(), meta_storage, descriptors);

        match ng_account {
            Ok(account) => match account.persist() {
                Ok(_) => Ok(EnvoyAccountHandler {
                    stream_sink: None,
                    mempool_txs: vec![],
                    id: config.id.clone(),
                    ng_account: Arc::new(Mutex::new(account)),
                    directory_path: db_path.clone(),
                    last_event: None,
                }),
                Err(err) => Err(anyhow!("Failed to persist: {:?}", err)),
            },
            Err(err) => Err(anyhow!("Failed to create account: {:?}", err)),
        }
    }

    pub fn get_config_from_remote(remote_update: Vec<u8>) -> anyhow::Result<NgAccountConfig> {
        NgAccountConfig::from_remote(remote_update)
    }

    pub fn export_bip329_data(&self) -> anyhow::Result<Vec<String>> {
        let account = self.ng_account.lock().unwrap();
        account.get_bip329_data()
    }

    pub fn to_remote_update(&self) -> Vec<u8> {
        self.config().to_remote_update()
    }
}

#[derive(Clone, Debug)]
#[frb]
pub struct ServerFeatures {
    pub server_version: Option<String>,
    pub genesis_hash: Option<Vec<u8>>,
    pub protocol_min: Option<String>,
    pub protocol_max: Option<String>,
    pub hash_function: Option<String>,
    pub pruning: Option<i64>,
    pub cert_error: bool,
}

fn is_cert_error(msg: &str) -> bool {
    msg.to_lowercase().contains("certificate")
}

#[frb]
pub fn get_server_features(
    server: String,
    proxy: Option<String>,
    validate_domain: bool,
) -> ServerFeatures {
    let config = ConfigBuilder::new()
        .timeout(Some(30))
        .socks5(proxy.as_deref().map(Socks5Config::new))
        .validate_domain(validate_domain)
        .build();

    let client = match Client::from_config(&server, config) {
        Ok(c) => c,
        Err(e) => {
            let cert = validate_domain && is_cert_error(&e.to_string());
            error!(
                "[get_server_features] connect failed (server={server}, validate_domain={validate_domain}, cert_error={cert}): {e}"
            );
            return ServerFeatures {
                server_version: None,
                genesis_hash: None,
                protocol_min: None,
                protocol_max: None,
                hash_function: None,
                pruning: None,
                cert_error: cert,
            };
        }
    };

    match client.server_features() {
        Ok(f) => {
            info!(
                "[get_server_features] connected (server={server}, version={})",
                f.server_version
            );
            ServerFeatures {
                server_version: Some(f.server_version),
                genesis_hash: Some(f.genesis_hash.to_vec()),
                protocol_min: Some(f.protocol_min),
                protocol_max: Some(f.protocol_max),
                hash_function: f.hash_function,
                pruning: f.pruning,
                cert_error: false,
            }
        }
        Err(e) => {
            let cert = validate_domain && is_cert_error(&e.to_string());
            error!(
                "[get_server_features] server_features() failed (server={server}, validate_domain={validate_domain}, cert_error={cert}): {e}"
            );
            ServerFeatures {
                server_version: None,
                genesis_hash: None,
                protocol_min: None,
                protocol_max: None,
                hash_function: None,
                pruning: None,
                cert_error: cert,
            }
        }
    }
}

//
#[cfg(test)]
mod tests {
    use super::*;
    use ngwallet::bdk_wallet::bitcoin::{
        bip32::{Xpriv, Xpub},
        hashes::Hash,
        secp256k1::Secp256k1,
    };

    #[test]
    fn broadcast_rejects_malformed_psbt_before_network_use() {
        let result =
            EnvoyAccountHandler::broadcast("", &[0, 1, 2], "tcp://127.0.0.1:1", None, Some(false));

        assert!(matches!(result, Err(BroadcastError::Message(_))));
    }

    #[test]
    fn cancellation_requires_a_local_broadcast_record() -> anyhow::Result<()> {
        let timestamp = SystemTime::now().duration_since(UNIX_EPOCH)?.as_nanos();
        let directory = std::env::temp_dir().join(format!(
            "envoy-cancel-history-{}-{timestamp}",
            std::process::id()
        ));
        std::fs::create_dir(&directory)?;
        let key = Xpriv::new_master(Network::Regtest, &[1; 32])?;
        let xpub = Xpub::from_priv(&Secp256k1::new(), &key);
        let mut handler = EnvoyAccountHandler::new_from_descriptor(
            "Cancellation test".into(),
            None,
            None,
            AddressType::P2wpkh,
            String::new(),
            0,
            vec![NgDescriptor {
                internal: format!("wpkh({xpub}/1/*)"),
                external: Some(format!("wpkh({xpub}/0/*)")),
                address_type: AddressType::P2wpkh,
                export_addr_hint: None,
            }],
            directory.to_string_lossy().into_owned(),
            Network::Regtest,
            "cancel-test".into(),
            false,
        )?;
        let txid = Txid::from_byte_array([2; 32]);
        let transaction = transaction::BitcoinTransaction {
            tx_id: txid.to_string(),
            block_height: 0,
            confirmations: 0,
            is_confirmed: false,
            fee: 100,
            fee_rate: FeeRateSatPerKvb(1_000),
            amount: -1_000,
            inputs: vec![],
            address: String::new(),
            outputs: vec![],
            note: None,
            date: None,
            vsize: 100,
            account_id: "cancel-test".into(),
        };

        assert!(matches!(
            handler.compose_cancellation_tx(transaction.clone()),
            Err(RBFBumpFeeError::UnrecordedTransaction)
        ));
        record_broadcast_txid(&directory, txid)?;
        assert!(matches!(
            handler.compose_cancellation_tx(transaction),
            Err(RBFBumpFeeError::ComposeBumpTxError(_))
        ));
        handler.delete_account()?;
        Ok(())
    }
}

// #[cfg(test)]
// mod tests {
//     #[test]
//     fn test_get_server_features_without_proxy() {
//         let server = "tcp://electrum.blockstream.info:50001".to_string();
//         let proxy = None;
//
//         let features = get_server_features(server, proxy);
//
//         // Since this is a live server call, we only check for some basic expected structure
//         assert!(features.server_version.is_some());
//         assert!(features.genesis_hash.is_some());
//         assert!(features.protocol_min.is_some());
//         assert!(features.protocol_max.is_some());
//     }
//
//     #[test]
//     fn test_get_server_features_invalid_server() {
//         let server = "tcp://invalid.server:50001".to_string();
//         let proxy = None;
//
//         let features = get_server_features(server, proxy);
//
//         // Should all be None due to failure
//         assert!(features.server_version.is_none());
//         assert!(features.genesis_hash.is_none());
//         assert!(features.protocol_min.is_none());
//         assert!(features.protocol_max.is_none());
//         assert!(features.hash_function.is_none());
//         assert!(features.pruning.is_none());
//     }
// }
//
//
