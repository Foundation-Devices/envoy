// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

// ignore_for_file: constant_identifier_names

import 'dart:async';
import 'dart:math';
import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/business/connectivity_manager.dart';
import 'package:envoy/business/electrum_tls_policy.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/business/exchange_rate.dart';
import 'package:envoy/business/node_url.dart';
import 'package:envoy/ui/amount_entry.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/console.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:tor/tor.dart';
import 'package:ngwallet/ngwallet.dart';

// Generated
part 'settings.g.dart';

LocalStorage ls = LocalStorage();

enum Environment { local, development, staging, production }

enum DisplayUnit { btc, sat }

final settingsProvider = ChangeNotifierProvider((ref) => Settings());

final showTestnetAccountsProvider = Provider((ref) {
  return ref.watch(settingsProvider).showTestnetAccounts();
});

final showSignetAccountsProvider = Provider((ref) {
  return ref.watch(settingsProvider).showSignetAccounts();
});

final torEnabledProvider = StateProvider<bool>((ref) => Settings().usingTor);

final showTaprootAccountsProvider = Provider((ref) {
  return ref.watch(settingsProvider).taprootEnabled();
});

final devModeEnabledProvider = StateProvider<bool>((ref) {
  return false;
});

@JsonSerializable()
class Settings extends ChangeNotifier {
  @override
  // ignore: must_call_super
  void dispose({bool? force}) {
    // prevents riverpods StateNotifierProvider from disposing it
    if (force == true) {
      super.dispose();
    }
  }

  static const String SETTINGS_PREFS = "settings";

  // FD testnet4 server
  static const String TESTNET4_ONION_ELECTRUM_SERVER =
      "u2m7gb5ngutygyfe2n4xvaywf7lv573drcyzab3v7vguyu6ph7basoqd.onion:50001";

  // FD signet server
  static const String SIGNET_ONION_ELECTRUM_SERVER =
      "t2jtyafezkzamsd6vmx7enkgkmz36uzlzh77msobcw2swb2ixmvznaad.onion:50001";

  static final List<String> defaultServers = getDefaultFulcrumServers();
  static String currentDefaultServer = selectRandomServerFrom(defaultServers);

  static final List<String> defaultTorServers = [
    "z6yhif2qfxcs336bjbqvvuqid3jvffemzxlasq34zzmd3o242ndr6wqd.onion:50001",
    "wglrke3zfndeylxsmpzanbdcx26xoimektk7cb6ehemuq4gsrzh7aoid.onion:50001",
  ];
  static String currentDefaultTorServer = selectRandomServerFrom(
    defaultTorServers,
  );

  static String selectRandomServerFrom(List<String> servers) {
    return servers[Random().nextInt(servers.length)];
  }

  Future<void> switchToNextDefaultServer() async {
    if (usingTor) {
      final currentIndex = defaultTorServers.indexOf(currentDefaultTorServer);
      currentDefaultTorServer =
          defaultTorServers[(currentIndex + 1) % defaultTorServers.length];
    } else {
      final currentIndex = defaultServers.indexOf(currentDefaultServer);
      currentDefaultServer =
          defaultServers[(currentIndex + 1) % defaultServers.length];
    }
    await store();
    notifyListeners();
  }

  static List<String> getDefaultFulcrumServers({bool ssl = true}) {
    List<String> servers = [
      "mainnet-0.foundation.xyz",
      "mainnet-1.foundation.xyz",
    ];

    String protocol = ssl ? "ssl://" : "tcp://";
    String port = ssl ? ":50002" : ":50001";

    List<String> fullPaths = [];

    for (String server in servers) {
      String modifiedServer = protocol + server + port;
      fullPaths.add(modifiedServer);
    }

    return fullPaths;
  }

  // FD testnet4 server

  static const String TESTNET4_ELECTRUM_SERVER =
      "ssl://testnet4.foundation.xyz:50002";

  // MutinyNet Electrum
  static const String SIGNET_ELECTRUM_SERVER =
      "ssl://signet.foundation.xyz:50002";

  DisplayUnit displayUnit = DisplayUnit.btc;

  bool displayUnitSat() {
    return displayUnit == DisplayUnit.sat;
  }

  void setDisplayUnitSat(bool enable) {
    if (enable) {
      displayUnit = DisplayUnit.sat;
    } else {
      displayUnit = DisplayUnit.btc;
    }
    notifyListeners();
    store();
  }

  String? selectedFiat;

  String? displayFiat() => selectedFiat;

  void setDisplayFiat(String? displayFiat) {
    selectedFiat = displayFiat;
    ExchangeRate().setCurrency(selectedFiat);
    // Fiat was disabled globally: clear the send-screen fiat choice if set,
    // so send/staging fall back to the app unit.
    if (displayFiat == null && sendUnit == AmountDisplayUnit.fiat) {
      sendUnit = null;
    }
    notifyListeners();
    store();
  }

  @JsonKey(includeIfNull: false)
  AmountDisplayUnit? sendUnit;

  /// send and staging unit

  void setSendUnit(AmountDisplayUnit unit) {
    sendUnit = unit;
    notifyListeners();
    store();
  }

  Environment environment = Environment.production;

  // Electrum and Tor require additional setter logic
  // Because at this point wallets on the Rust side are most likely already initialised
  //String _electrumAddress = "ssl://electrum.blockstream.info:60002";
  String selectedElectrumAddress =
      currentDefaultServer; //servers[initialRandomIndex];

  @JsonKey(defaultValue: true)
  bool usingDefaultElectrumServer = true;

  @JsonKey(defaultValue: false)
  bool subSatFeeEnabled = false;

  String electrumAddress(Network network) {
    if (network == Network.testnet || network == Network.testnet4) {
      if (usingTor) {
        return TESTNET4_ONION_ELECTRUM_SERVER;
      } else {
        return TESTNET4_ELECTRUM_SERVER;
      }
    }

    if (network == Network.signet) {
      if (usingTor) {
        return SIGNET_ONION_ELECTRUM_SERVER;
      }
      return SIGNET_ELECTRUM_SERVER;
    }

    if (usingDefaultElectrumServer) {
      if (usingTor) {
        return currentDefaultTorServer;
      } else {
        return currentDefaultServer;
      }
    } else {
      return parseNodeUrl(selectedElectrumAddress);
    }
  }

  String customElectrumAddress() {
    return selectedElectrumAddress;
  }

  void setCustomElectrumAddress(String electrumAddress) {
    selectedElectrumAddress = electrumAddress;
    usingDefaultElectrumServer = false;
    subSatFeeEnabled = false;
    store();
  }

  void useDefaultElectrumServer(bool enabled, {bool rotateServer = true}) {
    if (rotateServer) {
      currentDefaultServer = selectRandomServerFrom(defaultServers);
    }
    usingDefaultElectrumServer = enabled;
    notifyListeners();
    store();
  }

  bool customElectrumEnabled() {
    return !usingDefaultElectrumServer;
  }

  final _electrumNodeChecks = <bool Function()>{};

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get electrumNodeCheckInProgress =>
      _electrumNodeChecks.any((isCurrent) => isCurrent());

  Future<T> duringElectrumNodeCheck<T>(
    bool Function() isCurrent,
    Future<T> Function() check,
  ) async {
    _electrumNodeChecks.add(isCurrent);
    try {
      return await check();
    } finally {
      _electrumNodeChecks.remove(isCurrent);
    }
  }

  // A new key, so restore() can tell settings saved before the Bitaroo fix.
  @JsonKey(name: certificateExceptionsKey, defaultValue: [])
  List<String> skipCertValidationServers = [];

  bool hasCertificateException(String server) {
    return hasElectrumCertificateException(
      server: server,
      exceptions: skipCertValidationServers,
    );
  }

  bool validateDomain(String server, {required bool viaTor}) {
    return shouldValidateElectrumCertificate(
      server: server,
      viaTor: viaTor,
      hasCertificateException: hasCertificateException(server),
    );
  }

  void addSkipCertValidation(String server) {
    if (!hasCertificateException(server)) {
      skipCertValidationServers.add(
        normalizeElectrumCertificateServer(server),
      );
      notifyListeners();
      store();
    }
  }

  void removeSkipCertValidation(String server) {
    final normalizedServer = normalizeElectrumCertificateServer(server);
    final oldLength = skipCertValidationServers.length;
    skipCertValidationServers.removeWhere(
      (exception) =>
          normalizeElectrumCertificateServer(exception) == normalizedServer,
    );
    if (skipCertValidationServers.length != oldLength) {
      notifyListeners();
      store();
    }
  }

  @JsonKey(defaultValue: "")
  String personalElectrumAddress = "";

  String getPersonalElectrumAddress() {
    return personalElectrumAddress;
  }

  Future<void> setPersonalElectrumAddress(String address) async {
    personalElectrumAddress = address;
    setCustomElectrumAddress(personalElectrumAddress);
    notifyListeners();
  }

  bool usingTor = false;

  bool torEnabled() {
    return usingTor;
  }

  void setTorEnabled(bool torEnabled) {
    usingTor = torEnabled;
    if (torEnabled) {
      ConnectivityManager().startTorGracePeriod();
      unawaited(Tor.instance.enable().catchError((Object e, StackTrace stack) {
        kPrint("Error enabling Tor: $e", stackTrace: stack);
        EnvoyReport()
            .log("tor", "Tor failed to enable: $e", stackTrace: stack)
            .ignore();
        unawaited(ConnectivityManager().checkTor());
      }));
    } else {
      Tor.instance.disable();
    }

    store();
  }

  bool onTorWhitelist(String address) {
    return !torEnabled() || isPrivateAddress(address);
  }

  int? getTorPort(Network network, String server) {
    int? port =
        onTorWhitelist(electrumAddress(network)) ? -1 : Tor.instance.port;
    if (port == -1) {
      port = null;
    }
    if (isPrivateAddress(server)) {
      port = null;
    }
    return port;
  }

  String get envoyServerAddress {
    switch (environment) {
      case Environment.local:
        return "http://127.0.0.1:8000";
      case Environment.development:
        return "https://development.envoy.foundation.xyz";
      case Environment.staging:
        return "https://staging.envoy.foundation.xyz";
      case Environment.production:
        return usingTor
            ? "http://fgkicj7w3crfvmtrqssfjeixelrdarbzcofxhaffqce42gu2cqhea7ad.onion"
            : "https://envoy.foundation.xyz";
    }
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get primeFirmwareServerAddress {
    return usingTor
        ? "http://bdaflgz3cpxttbpoflx66srrlrgyfrtwxouly3ulgjrd6cbla5yun3id.onion"
        : "https://firmware.foundation.xyz";
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get backupServerV2Address {
    switch (environment) {
      case Environment.local:
        return "http://127.0.0.1:8001";
      case Environment.development:
        return "https://development.backup.foundation.xyz";
      case Environment.staging:
        return "https://staging.backup.foundation.xyz";
      case Environment.production:
        return usingTor
            ? "http://ba4zofa5gj4a7rofj6q5viu4xs7kzwfcvo3o3nrwu3kfb2fwwcyld6ad.onion"
            : "https://backup.foundation.xyz";
    }
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  String get nguServerAddress {
    return usingTor
        ? "http://jx5qk3ryqh2u3logjmmkixhcmc4hypyxynnh5ft7voi57sysqna6x3qd.onion"
        : "https://ngu.foundation.xyz";
  }

  @JsonKey(defaultValue: true)
  bool syncToCloudSetting = true;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get syncToCloud => syncToCloudSetting;

  set syncToCloud(bool syncToCloud) {
    syncToCloudSetting = syncToCloud;
  }

  Future setSyncToCloud(bool syncToCloud) async {
    syncToCloudSetting = syncToCloud;
    await store();
    notifyListeners();
  }

  @JsonKey(defaultValue: false)
  bool allowScreenshotsSetting = false;

  bool allowScreenshots() {
    return allowScreenshotsSetting;
  }

  void setAllowScreenshots(bool allowScreenshots) {
    allowScreenshotsSetting = allowScreenshots;
    store();
  }

  // Dev option - not persisted
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool skipPrimeSecurityCheck = false;

  // Dev option - not persisted. When non-null, prime firmware update checks
  // ask the server for the chain on the given beta channel.
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? selectedBetaChannel;

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get useBetaFwUpdate => selectedBetaChannel != null;

  void setSelectedBetaChannel(String? channel) {
    selectedBetaChannel = channel;
    notifyListeners();
  }

  @JsonKey(defaultValue: false)
  bool showTestnetAccountsSetting = false;

  bool showTestnetAccounts() {
    return showTestnetAccountsSetting;
  }

  void setShowTestnetAccounts(bool showTestnetAccounts) {
    showTestnetAccountsSetting = showTestnetAccounts;
    notifyListeners();
    store();
  }

  @JsonKey(defaultValue: false)
  bool showSignetAccountsSetting = false;

  bool showSignetAccounts() {
    return showSignetAccountsSetting;
  }

  Future<void> setShowSignetAccounts(bool showSignetAccounts) async {
    showSignetAccountsSetting = showSignetAccounts;

    // if a other hot wallet exists and no signet then add one
    if (showSignetAccounts &&
        NgAccountManager().hotAccountsExist() &&
        !NgAccountManager().hotSignetAccountExist()) {
      await EnvoySeed().deriveAndAddWalletsFromCurrentSeed(
        network: Network.signet,
      );
    }

    notifyListeners();
    store();
  }

  @JsonKey(defaultValue: false)
  bool enableTaprootSetting = false;

  bool taprootEnabled() {
    return enableTaprootSetting;
  }

  Future<void> setTaprootEnabled(bool taprootEnabled) async {
    enableTaprootSetting = taprootEnabled;

    // If wpkh is derived but no taproot then do it
    //TODO: add taproot derive on ngwallet
    // if (taprootEnabled &&
    //     EnvoySeed().walletDerived(type: WalletType.witnessPublicKeyHash) &&
    //     !EnvoySeed().walletDerived(type: WalletType.taproot)) {
    //   await EnvoySeed()
    //       .deriveAndAddWalletsFromCurrentSeed(type: WalletType.taproot);
    // }
    NgAccountManager().setTaprootEnabled(taprootEnabled);

    notifyListeners();
    store();
  }

  @JsonKey(defaultValue: true)
  bool usingDefaultBlockExplorer = true;

  @JsonKey(defaultValue: "")
  String personalBlockExplorerAddress = "";

  bool isUsingDefaultBlockExplorer() {
    return usingDefaultBlockExplorer;
  }

  void setUsingDefaultBlockExplorer(bool enabled) {
    usingDefaultBlockExplorer = enabled;
    notifyListeners();
    store();
  }

  String getPersonalBlockExplorerAddress() {
    return personalBlockExplorerAddress;
  }

  Future<void> setPersonalBlockExplorerAddress(String address) async {
    personalBlockExplorerAddress = address;
    usingDefaultBlockExplorer = false;
    notifyListeners();
    store();
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool nodeChangedInAdvanced = false;
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool torChangedInAdvanced = false;

  // ENV-989: Trigger settings to show all restored accounts.
  void updateAccountsViewSettings() {
    setShowTestnetAccounts(showTestnetAccountsSetting);
    setTaprootEnabled(enableTaprootSetting);
    setShowSignetAccounts(showSignetAccountsSetting);
  }

  static final Settings _instance = Settings._internal();

  factory Settings() {
    return _instance;
  }

  static Future<Settings> init() async {
    var singleton = Settings._instance;

    //ENV-2474 fix for issue due to new personalElectrumAddress field
    //introduced in 2.1.1, 2.2.0 will be using defaultTorServers array,
    //ENV-2474 only affects 2.1.0 users only
    final mainnetOnionElectrumServer =
        "mocmguuik7rws4bclpcoz2ldfzesjolatrzggaxfl37hjpreap777yqd.onion:50001";
    if (singleton.personalElectrumAddress.isEmpty) {
      final currentNode = singleton.selectedElectrumAddress;
      final isDiyNodes = PublicServer.diyNodes.address == currentNode;
      final isBlockstreamNodes =
          PublicServer.blockstream.address == currentNode;
      final isBitarooNodes = PublicServer.bitaroo.address == currentNode;
      final isFoundationNodes = [
            ...getDefaultFulcrumServers(),
            getDefaultFulcrumServers(ssl: true),
          ].contains(currentNode) ||
          currentNode == mainnetOnionElectrumServer;

      if (!isDiyNodes &&
          !isBlockstreamNodes &&
          !isBitarooNodes &&
          !isFoundationNodes) {
        singleton.personalElectrumAddress = currentNode;
        singleton.usingDefaultElectrumServer = false;
        await singleton.store();
      }
    }
    //if the personalElectrumAddress is set to default onion server,
    //this is probably due to 2.1.0 bug, so reset it to selectedElectrumAddress
    else if (singleton.personalElectrumAddress == mainnetOnionElectrumServer) {
      if (singleton.selectedElectrumAddress != mainnetOnionElectrumServer) {
        singleton.personalElectrumAddress = singleton.selectedElectrumAddress;
        singleton.usingDefaultElectrumServer = false;
        await singleton.store();
      }
    }

    return singleton;
  }

  Settings._internal() {
    kPrint("Instance of Settings created!");
  }

  static String getFiatFromLocale() {
    String? currencyCode = NumberFormat.simpleCurrency(
      locale: Intl.getCurrentLocale(),
    ).currencyName;
    if (currencyCode == null) {
      return "USD";
    }

    if (ExchangeRate().supportedFiat.contains(
          FiatCurrency(code: currencyCode, title: "", flag: "", symbol: ""),
        )) {
      return currencyCode;
    }

    return "USD";
  }

  static Future<void> restore({bool fromBackup = false}) async {
    if (ls.prefs.containsKey(SETTINGS_PREFS)) {
      var json = jsonDecode(ls.prefs.getString(SETTINGS_PREFS)!);

      // Migration: fix outdated default server.
      final selected = json["selectedElectrumAddress"] as String?;
      final usingDefault = json["usingDefaultElectrumServer"] as bool? ?? true;
      final allowedDefaults = <String>{
        ...getDefaultFulcrumServers(ssl: true),
        ...getDefaultFulcrumServers(ssl: false),
      };
      final shouldFixDefault = usingDefault &&
          selected != null &&
          !allowedDefaults.contains(selected);
      if (shouldFixDefault) {
        json["selectedElectrumAddress"] = selectRandomServerFrom(
          getDefaultFulcrumServers(ssl: true),
        );
        json["usingDefaultElectrumServer"] = true;
      }

      final keepCurrentNode = fromBackup &&
          (Settings().nodeChangedInAdvanced || Settings().torChangedInAdvanced);

      // Older versions exempted Bitaroo without asking. A node kept from
      // Advanced settings keeps the exception the user accepted for it.
      migrateCertificateExceptions(
        json,
        implicitException: PublicServer.bitaroo.address,
        keep: keepCurrentNode ? Settings().skipCertValidationServers : const [],
      );

      if (keepCurrentNode) {
        json["usingTor"] = Settings().usingTor;
        json["usingDefaultElectrumServer"] =
            Settings().usingDefaultElectrumServer;
        json["selectedElectrumAddress"] = Settings().selectedElectrumAddress;
        json["personalElectrumAddress"] = Settings().personalElectrumAddress;
      }
      Settings.fromJson(json);
    }

    await Settings.init();
  }

  Future store() async {
    String json = jsonEncode(this);
    await ls.prefs.setString(SETTINGS_PREFS, json);
  }

  // Generated
  factory Settings.fromJson(Map<String, dynamic> json) =>
      _$SettingsFromJson(json);

  Map<String, dynamic> toJson() => _$SettingsToJson(this);
}
