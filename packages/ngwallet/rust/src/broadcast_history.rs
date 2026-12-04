// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

use ngwallet::bdk_wallet::bitcoin::Txid;
use std::collections::BTreeSet;
use std::fs::{self, File};
use std::io::{ErrorKind, Write};
use std::path::Path;
use std::sync::Mutex;

const HISTORY_FILE: &str = "broadcast_txids.json";
static WRITE_LOCK: Mutex<()> = Mutex::new(());

fn read_history(path: &Path) -> anyhow::Result<BTreeSet<String>> {
    match fs::read(path) {
        Ok(bytes) => Ok(serde_json::from_slice(&bytes)?),
        Err(error) if error.kind() == ErrorKind::NotFound => Ok(BTreeSet::new()),
        Err(error) => Err(error.into()),
    }
}

pub(crate) fn record_broadcast_txid(account_dir: &Path, txid: Txid) -> anyhow::Result<()> {
    let _guard = WRITE_LOCK
        .lock()
        .map_err(|_| anyhow::anyhow!("Broadcast history write lock poisoned"))?;
    let path = account_dir.join(HISTORY_FILE);
    let mut history = match read_history(&path) {
        Ok(history) => history,
        Err(error) if error.is::<serde_json::Error>() => {
            log::warn!("Resetting malformed broadcast history");
            BTreeSet::new()
        }
        Err(error) => return Err(error),
    };
    if history.insert(txid.to_string()) {
        let temporary_path = path.with_extension("tmp");
        let bytes = serde_json::to_vec(&history)?;
        let mut file = File::create(&temporary_path)?;
        file.write_all(&bytes)?;
        file.sync_all()?;
        drop(file);
        fs::rename(temporary_path, path)?;
    }
    Ok(())
}

pub(crate) fn has_broadcast_txid(account_dir: &Path, txid: Txid) -> anyhow::Result<bool> {
    Ok(read_history(&account_dir.join(HISTORY_FILE))?.contains(&txid.to_string()))
}

#[cfg(test)]
mod tests {
    use super::*;
    use ngwallet::bdk_wallet::bitcoin::hashes::Hash;
    use std::time::{SystemTime, UNIX_EPOCH};

    #[test]
    fn records_are_wallet_local_and_survive_concurrent_writes() -> anyhow::Result<()> {
        let timestamp = SystemTime::now().duration_since(UNIX_EPOCH)?.as_nanos();
        let account_dir = std::env::temp_dir().join(format!(
            "envoy-broadcast-history-{}-{timestamp}",
            std::process::id()
        ));
        fs::create_dir(&account_dir)?;

        let original = Txid::from_byte_array([1; 32]);
        let replacement = Txid::from_byte_array([2; 32]);
        let unrecorded = Txid::from_byte_array([3; 32]);
        assert!(!has_broadcast_txid(&account_dir, original)?);

        std::thread::scope(|scope| {
            let first = scope.spawn(|| record_broadcast_txid(&account_dir, original));
            let second = scope.spawn(|| record_broadcast_txid(&account_dir, replacement));
            first.join().unwrap()?;
            second.join().unwrap()
        })?;

        assert!(has_broadcast_txid(&account_dir, original)?);
        assert!(has_broadcast_txid(&account_dir, replacement)?);
        assert!(!has_broadcast_txid(&account_dir, unrecorded)?);
        assert!(!has_broadcast_txid(
            &account_dir.join("other-wallet"),
            original
        )?);

        let path = account_dir.join(HISTORY_FILE);
        fs::write(&path, b"invalid json")?;
        assert!(has_broadcast_txid(&account_dir, original).is_err());
        record_broadcast_txid(&account_dir, unrecorded)?;
        assert!(has_broadcast_txid(&account_dir, unrecorded)?);
        assert!(!has_broadcast_txid(&account_dir, original)?);
        assert!(!has_broadcast_txid(&account_dir, replacement)?);

        fs::remove_file(&path)?;
        fs::create_dir(&path)?;
        assert!(record_broadcast_txid(&account_dir, original).is_err());
        assert!(path.is_dir());
        fs::remove_dir_all(account_dir)?;
        Ok(())
    }
}
