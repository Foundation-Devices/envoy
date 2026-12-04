// SPDX-FileCopyrightText: 2025 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

library;

export 'src/rust/api/envoy_account.dart' show EnvoyAccount;
export 'src/rust/api/envoy_wallet.dart' show EnvoyAccountHandler;
export 'src/rust/api/envoy_wallet.dart' show FullScanRequest;
export 'src/rust/api/bip39.dart' show EnvoyBip39;
// export 'src/rust/api/bip39.dart' show Seed;
// export 'src/rust/api/bip39.dart' show DescriptorFromSeed;
export 'src/rust/api/envoy_wallet.dart' show Network;
export 'src/rust/api/errors.dart'
    show
        TxComposeError,
        TxComposeError_CoinSelectionError,
        TxComposeError_Error,
        TxComposeError_InsufficientFunds,
        TxComposeError_InsufficientFees,
        TxComposeError_InsufficientFeeRate,
        TxComposeError_LockedUtxoSelected;
export 'src/rust/api/errors.dart'
    show
        BroadcastError,
        BroadcastError_NetworkError,
        BroadcastError_ConsensusError,
        BroadcastError_Message;
export 'src/rust/api/errors.dart'
    show RBFBumpFeeError, RBFBumpFeeError_UnrecordedTransaction;
export 'src/rust/api/envoy_wallet.dart' show SyncRequest;
export 'src/rust/api/envoy_wallet.dart' show WalletUpdate;
export 'src/rust/api/envoy_wallet.dart' show ServerFeatures;
export 'src/rust/api/envoy_wallet.dart' show getServerFeatures;
export 'src/rust/frb_generated.dart' show RustLib;
export 'src/rust/third_party/ngwallet/config.dart' show AddressType;
export 'src/rust/third_party/ngwallet/config.dart' show NgAccountConfig;
export 'src/rust/third_party/ngwallet/config.dart' show NgAccountBackup;
export 'src/rust/third_party/ngwallet/config.dart' show NgDescriptor;
export 'src/rust/third_party/ngwallet/transaction.dart' show BitcoinTransaction;
export 'src/rust/third_party/ngwallet/transaction.dart' show Input;
export 'src/rust/third_party/ngwallet/transaction.dart' show Output;
export 'src/rust/third_party/ngwallet/transaction.dart' show KeyChain;
export 'src/rust/third_party/ngwallet/fee_rate.dart' show FeeRateSatPerKvb;
export 'src/rust/third_party/ngwallet/send.dart' show TransactionParams;
export 'src/rust/third_party/ngwallet/send.dart' show DraftTransaction;
export 'src/rust/third_party/ngwallet/send.dart' show TransactionFeeResult;
export 'src/rust/api/sign_message.dart' show EnvoySignMessage;
export 'src/rust/third_party/ngwallet/sign_message.dart' show SignedMessage;
export 'src/wallet.dart';
export 'src/exceptions.dart';
