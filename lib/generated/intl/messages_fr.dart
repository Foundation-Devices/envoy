// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'fr';

  static String m0(MB_name) => "Magic Backup de Passport Prime\n« ${MB_name} »";

  static String m1(period) =>
      "Ce bon a expiré le ${period}.\n\n\nPour toute question concernant ce bon, veuillez contacter son émetteur.";

  static String m2(AccountName) =>
      "Dans Passport, accédez à ${AccountName}, choisissez « Account Tools » > « Verify Address », puis scannez le code QR ci-dessous.";

  static String m3(number) => "Frais : ${number} % du montant total";

  static String m4(tagName) =>
      "Votre étiquette ${tagName} est vide. Souhaitez-vous la supprimer ?";

  static String m5(number) => "ADRESSE #${number}";

  static String m6(searchSpace) =>
      "Adresse introuvable parmi les ${searchSpace} premières adresses.";

  static String m7(time_remaining) => "Il reste ${time_remaining}";

  static String m8(current_keyOS_version) =>
      "Votre Passport Prime fonctionne actuellement sous ${current_keyOS_version}.\n\nMettez-le à jour dès maintenant pour profiter des derniers correctifs et des nouvelles fonctionnalités.";

  static String m9(est_upd_time) =>
      "Durée de Mise à Jour Estimée : ${est_upd_time}";

  static String m10(new_keyOS_version) => "Nouveautés de ${new_keyOS_version}";

  static String m11(new_keyOS_version) =>
      "Passport Prime a été mis à jour\navec succès vers ${new_keyOS_version}";

  static String m12(amount, total_amount) =>
      "Migration en cours.\nVeuillez ne pas fermer Envoy.\n\n${amount} sur ${total_amount} traités.";

  static String m13(passport_color) => "Couleur : ${passport_color}";

  static String m14(firmware_version) => "Micrologiciel : ${firmware_version}";

  static String m15(serial_number) => "Numéro de Série : ${serial_number}";

  static String m16(AccountName) =>
      "Sur Passport, accédez à ${AccountName}, choisissez « Account Tools » puis « Verify Address », et scannez le code QR ci-dessous.";

  static String m17(AccountName) =>
      "Sur Passport, appuyez sur ${AccountName} puis « Verify Address » et scannez ce code QR.";

  static String m18(accoutname) =>
      "Échec de la nouvelle analyse : ${accoutname}";

  static String m19(accoutname) =>
      "Nouvelle analyse réussie pour ${accoutname}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "_": MessageLookupByLibrary.simpleMessage("6:15"),
        "about_appVersion": MessageLookupByLibrary.simpleMessage(
          "Version de l’Application",
        ),
        "about_openSourceLicences": MessageLookupByLibrary.simpleMessage(
          "Licences Open Source",
        ),
        "about_privacyPolicy": MessageLookupByLibrary.simpleMessage(
          "Politique de Confidentialité",
        ),
        "about_show": MessageLookupByLibrary.simpleMessage("Afficher"),
        "about_termsOfUse": MessageLookupByLibrary.simpleMessage(
          "Conditions Générales d’Utilisation",
        ),
        "accountDetails_descriptor_legacy":
            MessageLookupByLibrary.simpleMessage(
          "Legacy",
        ),
        "accountDetails_descriptor_segwit":
            MessageLookupByLibrary.simpleMessage(
          "Segwit",
        ),
        "accountDetails_descriptor_taproot":
            MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "accountDetails_descriptor_wrappedSegwit":
            MessageLookupByLibrary.simpleMessage("Segwit Encapsulé"),
        "account_details_filter_tags_sortBy":
            MessageLookupByLibrary.simpleMessage(
          "Trier par",
        ),
        "account_details_untagged_card": MessageLookupByLibrary.simpleMessage(
          "Sans étiquette",
        ),
        "account_emptyTxHistoryTextExplainer_FilteredView":
            MessageLookupByLibrary.simpleMessage(
          "Les filtres appliqués masquent toutes les transactions.\nModifiez ou réinitialisez les filtres pour afficher les transactions.",
        ),
        "account_empty_tx_history_text_explainer":
            MessageLookupByLibrary.simpleMessage(
          "Ce compte ne contient aucune transaction.\nRecevez votre première transaction ci-dessous.",
        ),
        "account_type_label_taproot": MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "account_type_sublabel_testnet": MessageLookupByLibrary.simpleMessage(
          "Testnet",
        ),
        "accounts_empty_text_explainer": MessageLookupByLibrary.simpleMessage(
          "Créez un portefeuille mobile avec Magic Backups.",
        ),
        "accounts_empty_text_learn_more": MessageLookupByLibrary.simpleMessage(
          "Commencer",
        ),
        "accounts_forceUpdate_cta": MessageLookupByLibrary.simpleMessage(
          "Mettre à Jour Envoy",
        ),
        "accounts_forceUpdate_heading": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour d’Envoy Requise",
        ),
        "accounts_forceUpdate_subheading": MessageLookupByLibrary.simpleMessage(
          "Une nouvelle mise à jour de l’application Envoy est disponible. Elle comprend des améliorations importantes et des corrections de bugs.\n\nPour continuer à utiliser Envoy, veuillez installer la dernière version. Merci.",
        ),
        "accounts_loading_loadingAccount": MessageLookupByLibrary.simpleMessage(
          "Chargement du Compte…",
        ),
        "accounts_screen_walletType_Envoy":
            MessageLookupByLibrary.simpleMessage(
          "Envoy",
        ),
        "accounts_screen_walletType_Passport":
            MessageLookupByLibrary.simpleMessage(
          "Passport",
        ),
        "accounts_screen_walletType_defaultName":
            MessageLookupByLibrary.simpleMessage("Portefeuille Mobile"),
        "accounts_switchDefault": MessageLookupByLibrary.simpleMessage(
          "Par défaut",
        ),
        "accounts_switchPassphrase": MessageLookupByLibrary.simpleMessage(
          "Phrase secrète",
        ),
        "accounts_toastNewUpdate_content": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour – Voir les nouveautés.",
        ),
        "accounts_toast_newUpdate": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour – Voir les nouveautés.",
        ),
        "accounts_toast_paymentCopied": MessageLookupByLibrary.simpleMessage(
          "ID de paiement copié dans le presse-papiers.",
        ),
        "accounts_toast_txidCopied": MessageLookupByLibrary.simpleMessage(
          "ID de transaction copié dans le presse-papiers.",
        ),
        "accounts_upgradeBdkSignetModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy utilise désormais Global Signet à la place de Mutinynet. Vos anciens comptes Signet ont été supprimés.\n\nPour commencer à utiliser Global Signet, accédez aux Paramètres et activez l’interrupteur Signet.",
        ),
        "accounts_upgradeBdkSignetModal_header":
            MessageLookupByLibrary.simpleMessage("Global Signet"),
        "accounts_upgradeBdkTestnetModal_content":
            MessageLookupByLibrary.simpleMessage(
          "« Testnet3 » est désormais obsolète et Envoy utilise maintenant « testnet4 ». Vos anciens comptes testnet3 ont été supprimés.\n\nPour commencer à utiliser testnet4, accédez à « Paramètres » et activez l’option « Testnet ».",
        ),
        "accounts_upgradeBdkTestnetModal_header":
            MessageLookupByLibrary.simpleMessage("Présentation de testnet4"),
        "activity_boosted": MessageLookupByLibrary.simpleMessage("Accélérée"),
        "activity_canceling": MessageLookupByLibrary.simpleMessage(
          "Annulation en cours",
        ),
        "activity_emptyState_label": MessageLookupByLibrary.simpleMessage(
          "Aucune activité à afficher.",
        ),
        "activity_envoyUpdate": MessageLookupByLibrary.simpleMessage(
          "Application Envoy Mise à Jour",
        ),
        "activity_envoyUpdateAvailable": MessageLookupByLibrary.simpleMessage(
          "Mise à jour d’Envoy prête",
        ),
        "activity_firmwareUpdate": MessageLookupByLibrary.simpleMessage(
          "Mise à jour du micrologiciel disponible",
        ),
        "activity_incomingPurchase": MessageLookupByLibrary.simpleMessage(
          "Achat Entrant",
        ),
        "activity_listHeader_Today": MessageLookupByLibrary.simpleMessage(
          "Aujourd’hui",
        ),
        "activity_passportUpdate": MessageLookupByLibrary.simpleMessage(
          "Mise à jour de Passport prête",
        ),
        "activity_pending": MessageLookupByLibrary.simpleMessage("En attente"),
        "activity_received": MessageLookupByLibrary.simpleMessage("Reçue"),
        "activity_sent": MessageLookupByLibrary.simpleMessage("Envoyée"),
        "activity_sent_boosted": MessageLookupByLibrary.simpleMessage(
          "Envoyée (Accélérée)",
        ),
        "activity_sent_canceled":
            MessageLookupByLibrary.simpleMessage("Annulée"),
        "add_note_modal_heading": MessageLookupByLibrary.simpleMessage(
          "Ajouter une Note",
        ),
        "add_note_modal_ie_text_field": MessageLookupByLibrary.simpleMessage(
          "J’ai acheté un portefeuille matériel Passport",
        ),
        "add_note_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "Notez quelques détails sur cette transaction.",
        ),
        "android_backup_info_heading": MessageLookupByLibrary.simpleMessage(
          "Android Effectue une Sauvegarde Toutes les 24 Heures",
        ),
        "android_backup_info_subheading": MessageLookupByLibrary.simpleMessage(
          "Android sauvegarde automatiquement vos données Envoy toutes les 24 heures.\n\nPour vous assurer que votre première Magic Backup est complète, nous vous recommandons d’effectuer une sauvegarde manuelle dans les [[Paramètres]] de votre appareil.",
        ),
        "appstore_description": MessageLookupByLibrary.simpleMessage(
          "Envoy, portefeuille Bitcoin simple, offre une gestion des comptes et une confidentialité avancées.\n\nUtilisez Envoy avec votre portefeuille matériel Passport pour le configurer, le mettre à jour, etc.\n\nEnvoy offre les fonctionnalités suivantes :\n\n1. Magic Backups. Gérez vous-même vos bitcoins en 60 secondes via des sauvegardes automatiques chiffrées. Mots de récupération facultatifs.\n\n2. Gérez les comptes de votre portefeuille mobile et de votre Passport dans la même application.\n\n3. Envoyez et recevez du Bitcoin dans une interface zen.\n\n4. Connectez votre Passport pour le configurer, le mettre à jour et voir des vidéos d’aide. Utilisez Envoy comme portefeuille logiciel connecté à votre Passport.\n\n5. Entièrement open source et respectueux de la vie privée. Envoy peut se connecter via Tor pour une confidentialité maximale.\n\n6. Connectez au besoin votre propre nœud Bitcoin.",
        ),
        "azteco_account_tx_history_pending_voucher":
            MessageLookupByLibrary.simpleMessage("Bon Azteco en attente"),
        "azteco_connection_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage("Connexion Impossible"),
        "azteco_connection_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne parvient pas à se connecter à Azteco pour le moment.\n\nVeuillez contacter support@azte.co ou réessayer plus tard.",
        ),
        "azteco_note": MessageLookupByLibrary.simpleMessage("Bon Azteco"),
        "azteco_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Bon Azteco en Attente",
        ),
        "azteco_redeem_modal__voucher_code":
            MessageLookupByLibrary.simpleMessage(
          "CODE DU BON",
        ),
        "azteco_redeem_modal_amount": MessageLookupByLibrary.simpleMessage(
          "Montant",
        ),
        "azteco_redeem_modal_cta1": MessageLookupByLibrary.simpleMessage(
          "Utiliser",
        ),
        "azteco_redeem_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Impossible d’Utiliser le Bon",
        ),
        "azteco_redeem_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Veuillez vérifier que votre bon est toujours valide.\n\nPour toute question concernant votre bon, contactez support@azte.co.",
        ),
        "azteco_redeem_modal_heading": MessageLookupByLibrary.simpleMessage(
          "Utiliser Ce Bon ?",
        ),
        "azteco_redeem_modal_saleDate": MessageLookupByLibrary.simpleMessage(
          "Date de Vente",
        ),
        "azteco_redeem_modal_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Bon Utilisé avec Succès",
        ),
        "azteco_redeem_modal_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Une transaction créditant votre compte devrait bientôt apparaître.",
        ),
        "backup_toast_envoyBackupComplete":
            MessageLookupByLibrary.simpleMessage(
          "La sauvegarde Envoy est terminée avec succès.",
        ),
        "backups_advancedBackups": MessageLookupByLibrary.simpleMessage(
          "Sauvegardes Avancées",
        ),
        "backups_downloadBIP329BackupFile":
            MessageLookupByLibrary.simpleMessage(
          "Exporter les Étiquettes et les Libellés (BIP-329)",
        ),
        "backups_downloadSettingsDataBackupFile":
            MessageLookupByLibrary.simpleMessage(
          "Télécharger le Fichier de Sauvegarde des Paramètres et des Données",
        ),
        "backups_downloadSettingsMetadataBackupFile":
            MessageLookupByLibrary.simpleMessage(
          "Exporter le Fichier Paramètres & Métadonnées",
        ),
        "backups_erase_mobile_wallet": MessageLookupByLibrary.simpleMessage(
          "Effacer le Portefeuille Mobile",
        ),
        "backups_erase_wallets_and_backups":
            MessageLookupByLibrary.simpleMessage(
          "Tout Supprimer",
        ),
        "backups_erase_wallets_and_backups_modal_1_2_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vous allez supprimer définitivement votre portefeuille Envoy. \n\nSi vous utilisez les Magic Backups, votre phrase de récupération sera aussi retirée de la sauvegarde Android. ",
        ),
        "backups_erase_wallets_and_backups_modal_1_2_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vous êtes sur le point de supprimer définitivement votre portefeuille Envoy.\n\nSi vous utilisez les Magic Backups, votre phrase de récupération Envoy sera également supprimée du Trousseau iCloud. ",
        ),
        "backups_erase_wallets_and_backups_modal_2_2_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les comptes Passport connectés ne seront pas supprimés lors de cette opération.\n\nAvant de supprimer votre portefeuille Envoy, vérifions que votre phrase de récupération et votre fichier de sauvegarde sont bien enregistrés.\n",
        ),
        "backups_erase_wallets_and_backups_show_seed_CTA":
            MessageLookupByLibrary.simpleMessage(
          "Afficher la Phrase de Récupération",
        ),
        "backups_erase_wallets_and_backups_show_seed_heading":
            MessageLookupByLibrary.simpleMessage("Protégez Votre Phrase"),
        "backups_erase_wallets_and_backups_show_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Gardez toujours vos mots de récupération secrets. Quiconque y a accès peut dépenser vos bitcoins !",
        ),
        "backups_magicToManualErrorModal_header":
            MessageLookupByLibrary.simpleMessage("Impossible de Continuer"),
        "backups_magicToManualErrorModal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "La Magic Backup d’Envoy ne peut pas être désactivée tant qu’une Magic Backup de Passport Prime est active.\n\nPour continuer, désactivez d’abord la Magic Backup de Passport Prime sur l’appareil.",
        ),
        "backups_manualToMagicrModal_header":
            MessageLookupByLibrary.simpleMessage(
          "Activation des Magic Backups",
        ),
        "backups_manualToMagicrModal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Cette opération activera une Magic Backup de votre portefeuille Envoy. Votre phrase de récupération Envoy sera chiffrée et sauvegardée sur votre compte Apple ou Google. Les données d’Envoy seront chiffrées et envoyées au serveur de Foundation.",
        ),
        "backups_primeMagicBackups": m0,
        "backups_primeMasterKeyBackup": MessageLookupByLibrary.simpleMessage(
          "Sauvegarde de la Clé Maître (partie 1 sur 3)",
        ),
        "backups_settingsAndData": MessageLookupByLibrary.simpleMessage(
          "Paramètres et Données",
        ),
        "backups_settingsAndMetadata": MessageLookupByLibrary.simpleMessage(
          "Paramètres et Métadonnées",
        ),
        "backups_settingsAndMetadata_pendingServer":
            MessageLookupByLibrary.simpleMessage(
          "À sauvegarder sur les Serveurs de Foundation",
        ),
        "backups_toggle_envoy_magic_backups":
            MessageLookupByLibrary.simpleMessage(
          "Magic Backups Envoy",
        ),
        "backups_toggle_envoy_mobile_wallet_key":
            MessageLookupByLibrary.simpleMessage("Clé du Portefeuille Mobile"),
        "backups_viewMobileWalletSeed": MessageLookupByLibrary.simpleMessage(
          "Afficher la Phrase de Récupération du Portefeuille Mobile",
        ),
        "bottomNav_accounts": MessageLookupByLibrary.simpleMessage("Comptes"),
        "bottomNav_activity": MessageLookupByLibrary.simpleMessage("Activité"),
        "bottomNav_devices": MessageLookupByLibrary.simpleMessage("Appareils"),
        "bottomNav_learn": MessageLookupByLibrary.simpleMessage("Découvrir"),
        "bottomNav_privacy": MessageLookupByLibrary.simpleMessage(
          "Confidentialité",
        ),
        "bottomNav_transfer": MessageLookupByLibrary.simpleMessage("Transfert"),
        "btcpay_connection_modal_expired_subheading": m1,
        "btcpay_connection_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage("Bon Expiré"),
        "btcpay_connection_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne parvient pas à se connecter à la boutique BTCPay de l’émetteur.\n\nVeuillez contacter l’émetteur ou réessayer plus tard.",
        ),
        "btcpay_connection_modal_onchainOnly_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Le bon scanné n’a pas été créé avec la prise en charge des transactions sur la blockchain.\n\nVeuillez contacter la personne qui a créé le bon.",
        ),
        "btcpay_note": MessageLookupByLibrary.simpleMessage("Bon BTCPay"),
        "btcpay_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Bon BTCPay en Attente",
        ),
        "btcpay_redeem_modal_description": MessageLookupByLibrary.simpleMessage(
          "Description :",
        ),
        "btcpay_redeem_modal_name":
            MessageLookupByLibrary.simpleMessage("Nom :"),
        "btcpay_redeem_modal_wrongNetwork_heading":
            MessageLookupByLibrary.simpleMessage("Réseau Incorrect"),
        "btcpay_redeem_modal_wrongNetwork_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Il s’agit d’un bon on-chain. Il ne peut pas être utilisé avec un compte du réseau Testnet ou Signet.",
        ),
        "btn_firmware_version": MessageLookupByLibrary.simpleMessage(
          "Micrologiciel",
        ),
        "buy_bitcoin_accountSelection_chooseAccount":
            MessageLookupByLibrary.simpleMessage("Choisir un autre compte"),
        "buy_bitcoin_accountSelection_heading":
            MessageLookupByLibrary.simpleMessage(
          "Sur quel compte envoyer les bitcoins ?",
        ),
        "buy_bitcoin_accountSelection_modal_heading":
            MessageLookupByLibrary.simpleMessage("Quitter Envoy"),
        "buy_bitcoin_accountSelection_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vous allez quitter Envoy pour notre service partenaire afin d’acheter du Bitcoin. Foundation ne reçoit aucune information sur votre achat.",
        ),
        "buy_bitcoin_accountSelection_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vos bitcoins seront envoyés à cette adresse :",
        ),
        "buy_bitcoin_accountSelection_verify":
            MessageLookupByLibrary.simpleMessage(
          "Vérifier l’Adresse sur Passport",
        ),
        "buy_bitcoin_accountSelection_verify_modal_heading": m2,
        "buy_bitcoin_buyOptions_atms_heading":
            MessageLookupByLibrary.simpleMessage(
          "Comment voulez-vous acheter ?",
        ),
        "buy_bitcoin_buyOptions_atms_map_modal_openingHours":
            MessageLookupByLibrary.simpleMessage("Horaires :"),
        "buy_bitcoin_buyOptions_atms_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les informations personnelles demandées varient selon l’exploitant du distributeur. Foundation ne les reçoit jamais.",
        ),
        "buy_bitcoin_buyOptions_atms_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Trouvez un distributeur de Bitcoin à proximité pour en acheter en espèces.",
        ),
        "buy_bitcoin_buyOptions_card_atms":
            MessageLookupByLibrary.simpleMessage(
          "DAB",
        ),
        "buy_bitcoin_buyOptions_card_commingSoon":
            MessageLookupByLibrary.simpleMessage("Bientôt dans votre région."),
        "buy_bitcoin_buyOptions_card_disabledInSettings":
            MessageLookupByLibrary.simpleMessage(
                "Désactivé dans les paramètres."),
        "buy_bitcoin_buyOptions_card_inEnvoy_heading":
            MessageLookupByLibrary.simpleMessage("Acheter dans Envoy"),
        "buy_bitcoin_buyOptions_card_inEnvoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achetez du Bitcoin en un instant sur vos comptes Passport ou portefeuille mobile.",
        ),
        "buy_bitcoin_buyOptions_card_peerToPeer":
            MessageLookupByLibrary.simpleMessage("Pair à Pair"),
        "buy_bitcoin_buyOptions_card_vouchers":
            MessageLookupByLibrary.simpleMessage("Bons"),
        "buy_bitcoin_buyOptions_inEnvoy_heading":
            MessageLookupByLibrary.simpleMessage(
                "Comment voulez-vous acheter ?"),
        "buy_bitcoin_buyOptions_inEnvoy_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Informations transmises à Ramp lors d’un achat de Bitcoin par ce moyen. Elles ne sont jamais communiquées à Foundation.",
        ),
        "buy_bitcoin_buyOptions_inEnvoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achetez par carte bancaire, Apple Pay, Google Pay ou virement, directement sur vos comptes Passport ou portefeuille mobile.",
        ),
        "buy_bitcoin_buyOptions_modal_address":
            MessageLookupByLibrary.simpleMessage("Adresse"),
        "buy_bitcoin_buyOptions_modal_bankingInfo":
            MessageLookupByLibrary.simpleMessage("Info Bancaire"),
        "buy_bitcoin_buyOptions_modal_email":
            MessageLookupByLibrary.simpleMessage(
          "E-mail",
        ),
        "buy_bitcoin_buyOptions_modal_identification":
            MessageLookupByLibrary.simpleMessage("Identification"),
        "buy_bitcoin_buyOptions_modal_poweredBy":
            MessageLookupByLibrary.simpleMessage("Fourni par "),
        "buy_bitcoin_buyOptions_notSupported_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Découvrez d’autres moyens d’acheter du Bitcoin.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La plupart des échanges n’exigent aucun partage de données, mais l’autre partie peut voir vos coordonnées bancaires. Foundation n’y a jamais accès.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_agoraDesk":
            MessageLookupByLibrary.simpleMessage("AgoraDesk"),
        "buy_bitcoin_buyOptions_peerToPeer_options_agoraDesk_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achats de Bitcoin entre pairs, sans dépositaire.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_bisq":
            MessageLookupByLibrary.simpleMessage("Bisq"),
        "buy_bitcoin_buyOptions_peerToPeer_options_bisq_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achats de Bitcoin entre pairs, sans dépositaire.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_card_hodlHodl":
            MessageLookupByLibrary.simpleMessage("Hodl Hodl"),
        "buy_bitcoin_buyOptions_peerToPeer_options_card_hodlHodl_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achats de Bitcoin entre pairs, sans dépositaire.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_heading":
            MessageLookupByLibrary.simpleMessage("Choisir une option"),
        "buy_bitcoin_buyOptions_peerToPeer_options_peach":
            MessageLookupByLibrary.simpleMessage("Peach"),
        "buy_bitcoin_buyOptions_peerToPeer_options_peach_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achats de Bitcoin entre pairs, sans dépositaire.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_robosats":
            MessageLookupByLibrary.simpleMessage("Robosats"),
        "buy_bitcoin_buyOptions_peerToPeer_options_robosats_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achats de Bitcoin entre pairs, sans dépositaire, avec Lightning natif.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achetez du Bitcoin hors d’Envoy, sans intermédiaire. Plus d’étapes, mais parfois plus confidentiel.",
        ),
        "buy_bitcoin_buyOptions_vouchers_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les informations personnelles demandées varient selon le vendeur. Elles ne sont jamais communiquées à Foundation.",
        ),
        "buy_bitcoin_buyOptions_vouchers_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Achetez des bons Bitcoin en ligne ou sur place. Utilisez-les avec le scanner de n’importe quel compte.",
        ),
        "buy_bitcoin_defineLocation_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre Région",
        ),
        "buy_bitcoin_defineLocation_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Sélectionnez votre région pour qu’Envoy affiche les options d’achat qui y sont disponibles. Ce choix ne quittera jamais Envoy.",
        ),
        "buy_bitcoin_details_menu_editRegion":
            MessageLookupByLibrary.simpleMessage(
          "MODIFIER LA RÉGION",
        ),
        "buy_bitcoin_exit_modal_heading": MessageLookupByLibrary.simpleMessage(
          "Annuler le Processus d’Achat",
        ),
        "buy_bitcoin_exit_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vous allez annuler le processus d’achat. Le confirmez-vous ?",
        ),
        "buy_bitcoin_mapLoadingError_header":
            MessageLookupByLibrary.simpleMessage(
          "Carte indisponible",
        ),
        "buy_bitcoin_mapLoadingError_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne parvient pas à charger la carte. Vérifiez votre connexion ou réessayez plus tard.",
        ),
        "buy_bitcoin_purchaseComplete_heading":
            MessageLookupByLibrary.simpleMessage("Achat Effectué"),
        "buy_bitcoin_purchaseComplete_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La finalisation peut prendre du temps selon le mode de paiement et la congestion du réseau.",
        ),
        "buy_bitcoin_purchaseError_contactRamp":
            MessageLookupByLibrary.simpleMessage(
          "Veuillez contacter l’assistance de Ramp.",
        ),
        "buy_bitcoin_purchaseError_contactStripe":
            MessageLookupByLibrary.simpleMessage(
          "Veuillez contacter l’assistance de Stripe.",
        ),
        "buy_bitcoin_purchaseError_heading":
            MessageLookupByLibrary.simpleMessage(
          "Un Problème Est Survenu",
        ),
        "buy_bitcoin_purchaseError_purchaseID":
            MessageLookupByLibrary.simpleMessage("ID d’Achat :"),
        "buy_defineLocation_selectState": MessageLookupByLibrary.simpleMessage(
          "Sélectionner un État",
        ),
        "camera_toast_couldntDecodeUr": MessageLookupByLibrary.simpleMessage(
          "Impossible de décoder l’UR.",
        ),
        "camera_toast_invalidPairPayload": MessageLookupByLibrary.simpleMessage(
          "Données d’Appairage Invalides.",
        ),
        "camera_toast_notAValidAddress": MessageLookupByLibrary.simpleMessage(
          "Adresse invalide.",
        ),
        "camera_toast_notAValidSeed": MessageLookupByLibrary.simpleMessage(
          "Phrase de récupération invalide.",
        ),
        "card_coin_locked":
            MessageLookupByLibrary.simpleMessage("Coin Verrouillé"),
        "card_coin_selected": MessageLookupByLibrary.simpleMessage(
          "Coin Sélectionné",
        ),
        "card_coin_unselected": MessageLookupByLibrary.simpleMessage("Coin"),
        "card_coins_locked": MessageLookupByLibrary.simpleMessage(
          "Coins Verrouillés",
        ),
        "card_coins_selected": MessageLookupByLibrary.simpleMessage(
          "Coins Sélectionnés",
        ),
        "card_coins_unselected": MessageLookupByLibrary.simpleMessage("Coins"),
        "card_label_of": MessageLookupByLibrary.simpleMessage("sur"),
        "change_output_from_multiple_tags_modal_heading":
            MessageLookupByLibrary.simpleMessage("Choisissez une Étiquette"),
        "change_output_from_multiple_tags_modal_subehading":
            MessageLookupByLibrary.simpleMessage(
          "Cette transaction utilise des coins de plusieurs étiquettes. Comment étiqueter la monnaie rendue ?",
        ),
        "coinDetails_tagDetails": MessageLookupByLibrary.simpleMessage(
          "DÉTAILS DE L’ÉTIQUETTE",
        ),
        "coincontrol_coin_change_spendable_tate_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "L’ID de transaction sera copié dans le presse-papiers, où d’autres applications du téléphone pourraient le voir.",
        ),
        "coincontrol_edit_transaction_available_balance":
            MessageLookupByLibrary.simpleMessage("Solde disponible"),
        "coincontrol_edit_transaction_requiredAmount":
            MessageLookupByLibrary.simpleMessage("Montant Requis"),
        "coincontrol_edit_transaction_selectedAmount":
            MessageLookupByLibrary.simpleMessage("Montant Sélectionné"),
        "coincontrol_lock_coin_modal_cta1":
            MessageLookupByLibrary.simpleMessage(
          "Verrouiller",
        ),
        "coincontrol_lock_coin_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Le verrouillage des coins empêche leur utilisation dans des transactions",
        ),
        "coincontrol_subsat_selectorWarning":
            MessageLookupByLibrary.simpleMessage(
          "Choisir un taux inférieur à 1 sat/vb est une fonctionnalité avancée. ",
        ),
        "coincontrol_switchActivity": MessageLookupByLibrary.simpleMessage(
          "Activité",
        ),
        "coincontrol_switchTags": MessageLookupByLibrary.simpleMessage(
          "Étiquettes",
        ),
        "coincontrol_txDetail_ReviewTransaction":
            MessageLookupByLibrary.simpleMessage("Vérifier la Transaction"),
        "coincontrol_txDetail_cta1_passport":
            MessageLookupByLibrary.simpleMessage(
          "Signer avec Passport",
        ),
        "coincontrol_txDetail_heading_passport":
            MessageLookupByLibrary.simpleMessage(
          "Votre transaction est prête\nà être signée",
        ),
        "coincontrol_txDetail_subheading_passport":
            MessageLookupByLibrary.simpleMessage(
          "Vérifiez l’exactitude des détails de la transaction avant de signer avec Passport.",
        ),
        "coincontrol_tx_add_note_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Notez quelques détails sur votre transaction.",
        ),
        "coincontrol_tx_detail_amount_details":
            MessageLookupByLibrary.simpleMessage("Voir le détail"),
        "coincontrol_tx_detail_amount_to_sent":
            MessageLookupByLibrary.simpleMessage("Montant à envoyer"),
        "coincontrol_tx_detail_change": MessageLookupByLibrary.simpleMessage(
          "Monnaie rendue",
        ),
        "coincontrol_tx_detail_cta1": MessageLookupByLibrary.simpleMessage(
          "Envoyer la Transaction",
        ),
        "coincontrol_tx_detail_cta2": MessageLookupByLibrary.simpleMessage(
          "Modifier l’Envoi",
        ),
        "coincontrol_tx_detail_custom_fee_cta":
            MessageLookupByLibrary.simpleMessage("Confirmer les Frais"),
        "coincontrol_tx_detail_custom_fee_insufficients_funds_25_prompt":
            MessageLookupByLibrary.simpleMessage("Plus de 25 %"),
        "coincontrol_tx_detail_destination":
            MessageLookupByLibrary.simpleMessage(
          "Destination",
        ),
        "coincontrol_tx_detail_destination_details":
            MessageLookupByLibrary.simpleMessage("Afficher l’adresse"),
        "coincontrol_tx_detail_expand_changeReceived":
            MessageLookupByLibrary.simpleMessage("Monnaie rendue"),
        "coincontrol_tx_detail_expand_coin":
            MessageLookupByLibrary.simpleMessage(
          "coin",
        ),
        "coincontrol_tx_detail_expand_coins":
            MessageLookupByLibrary.simpleMessage(
          "coins",
        ),
        "coincontrol_tx_detail_expand_heading":
            MessageLookupByLibrary.simpleMessage("DÉTAILS DE LA TRANSACTION"),
        "coincontrol_tx_detail_expand_spentFrom":
            MessageLookupByLibrary.simpleMessage("Dépensé de"),
        "coincontrol_tx_detail_fee":
            MessageLookupByLibrary.simpleMessage("Frais"),
        "coincontrol_tx_detail_feeChange_information":
            MessageLookupByLibrary.simpleMessage(
          "Modifier les frais peut changer les coins sélectionnés. Veuillez vérifier ensuite.",
        ),
        "coincontrol_tx_detail_fee_alert": m3,
        "coincontrol_tx_detail_fee_custom":
            MessageLookupByLibrary.simpleMessage(
          "Personnalisé",
        ),
        "coincontrol_tx_detail_fee_fast": MessageLookupByLibrary.simpleMessage(
          "Rapide",
        ),
        "coincontrol_tx_detail_fee_faster":
            MessageLookupByLibrary.simpleMessage(
          "Plus Rapide",
        ),
        "coincontrol_tx_detail_fee_slow": MessageLookupByLibrary.simpleMessage(
          "Lent",
        ),
        "coincontrol_tx_detail_fee_standard":
            MessageLookupByLibrary.simpleMessage(
          "Standard",
        ),
        "coincontrol_tx_detail_heading": MessageLookupByLibrary.simpleMessage(
          "Votre transaction est prête \npour l’envoi",
        ),
        "coincontrol_tx_detail_high_fee_info_overlay_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Certains coins de faible valeur ont été exclus de cette transaction. Au taux de frais choisi, leur inclusion coûterait plus cher en frais que leur valeur.",
        ),
        "coincontrol_tx_detail_newFee": MessageLookupByLibrary.simpleMessage(
          "Nouveaux Frais",
        ),
        "coincontrol_tx_detail_no_change": MessageLookupByLibrary.simpleMessage(
          "Aucune monnaie rendue",
        ),
        "coincontrol_tx_detail_passport_cta2":
            MessageLookupByLibrary.simpleMessage(
          "Annuler l’Envoi",
        ),
        "coincontrol_tx_detail_passport_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si vous annulez, vous perdrez toute la progression de la préparation de la transaction.",
        ),
        "coincontrol_tx_detail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vérifiez que les détails de la transaction sont exacts avant l’envoi.",
        ),
        "coincontrol_tx_detail_total": MessageLookupByLibrary.simpleMessage(
          "Total",
        ),
        "coincontrol_tx_history_tx_detail_note":
            MessageLookupByLibrary.simpleMessage("Note"),
        "coincontrol_unlock_coin_modal_cta1":
            MessageLookupByLibrary.simpleMessage(
          "Déverrouiller",
        ),
        "coincontrol_unlock_coin_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Le déverrouillage des coins permet de les utiliser pour des transactions.",
        ),
        "coindetails_overlay_address": MessageLookupByLibrary.simpleMessage(
          "Adresse",
        ),
        "coindetails_overlay_at": MessageLookupByLibrary.simpleMessage("à"),
        "coindetails_overlay_block":
            MessageLookupByLibrary.simpleMessage("Bloc"),
        "coindetails_overlay_boostedFees": MessageLookupByLibrary.simpleMessage(
          "Frais de Boost",
        ),
        "coindetails_overlay_confirmation":
            MessageLookupByLibrary.simpleMessage(
          "Confirmation dans",
        ),
        "coindetails_overlay_confirmationIn":
            MessageLookupByLibrary.simpleMessage(
          "Confirmation dans",
        ),
        "coindetails_overlay_confirmationIn_day":
            MessageLookupByLibrary.simpleMessage("jour"),
        "coindetails_overlay_confirmationIn_days":
            MessageLookupByLibrary.simpleMessage("jours"),
        "coindetails_overlay_confirmationIn_month":
            MessageLookupByLibrary.simpleMessage("mois"),
        "coindetails_overlay_confirmationIn_week":
            MessageLookupByLibrary.simpleMessage("semaine"),
        "coindetails_overlay_confirmationIn_weeks":
            MessageLookupByLibrary.simpleMessage("semaines"),
        "coindetails_overlay_confirmation_boost":
            MessageLookupByLibrary.simpleMessage("Boost"),
        "coindetails_overlay_confirmations":
            MessageLookupByLibrary.simpleMessage(
          "Confirmations",
        ),
        "coindetails_overlay_date":
            MessageLookupByLibrary.simpleMessage("Date"),
        "coindetails_overlay_explorer": MessageLookupByLibrary.simpleMessage(
          "Explorer",
        ),
        "coindetails_overlay_heading": MessageLookupByLibrary.simpleMessage(
          "DÉTAILS DU COIN",
        ),
        "coindetails_overlay_modal_explorer_heading":
            MessageLookupByLibrary.simpleMessage(
          "Ouvrir dans l’Explorateur de Blockchain",
        ),
        "coindetails_overlay_modal_explorer_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vous êtes sur le point de quitter l’application Envoy pour consulter cette transaction sur un explorateur de blockchain hébergé par Foundation. Avant de continuer, assurez-vous de comprendre les conséquences possibles pour la confidentialité de votre transaction. ",
        ),
        "coindetails_overlay_noBoostNoFunds_heading":
            MessageLookupByLibrary.simpleMessage(
          "Impossible d’Accélérer la Transaction",
        ),
        "coindetails_overlay_noBoostNoFunds_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Il n’y a pas assez de coins confirmés ou déverrouillés parmi lesquels choisir pour accélérer la transaction.\n\nSi possible, attendez la confirmation des coins en attente ou déverrouillez des coins, puis réessayez.",
        ),
        "coindetails_overlay_noCancelNoFunds_heading":
            MessageLookupByLibrary.simpleMessage(
          "Annulation de la Transaction Impossible",
        ),
        "coindetails_overlay_noCanceltNoFunds_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Il n’y a pas assez de coins confirmés ou déverrouillés disponibles pour annuler cette transaction.\n\nSi possible, attendez la confirmation des coins en attente ou déverrouillez des coins, puis réessayez.",
        ),
        "coindetails_overlay_notes":
            MessageLookupByLibrary.simpleMessage("Note"),
        "coindetails_overlay_paymentID": MessageLookupByLibrary.simpleMessage(
          "ID de Paiement",
        ),
        "coindetails_overlay_rampFee": MessageLookupByLibrary.simpleMessage(
          "Frais Ramp",
        ),
        "coindetails_overlay_rampID": MessageLookupByLibrary.simpleMessage(
          "ID Ramp",
        ),
        "coindetails_overlay_status": MessageLookupByLibrary.simpleMessage(
          "Statut",
        ),
        "coindetails_overlay_status_confirmed":
            MessageLookupByLibrary.simpleMessage("Confirmation effectuée"),
        "coindetails_overlay_status_pending":
            MessageLookupByLibrary.simpleMessage(
          "En attente",
        ),
        "coindetails_overlay_stripeFee": MessageLookupByLibrary.simpleMessage(
          "Frais Stripe",
        ),
        "coindetails_overlay_stripeID": MessageLookupByLibrary.simpleMessage(
          "ID Stripe",
        ),
        "coindetails_overlay_tag": MessageLookupByLibrary.simpleMessage(
          "Étiquette",
        ),
        "coindetails_overlay_transactionID":
            MessageLookupByLibrary.simpleMessage(
          "ID de transaction",
        ),
        "common_button_contactSupport": MessageLookupByLibrary.simpleMessage(
          "Contacter l’Assistance",
        ),
        "common_button_retry":
            MessageLookupByLibrary.simpleMessage("Réessayer"),
        "component_12WordSeed": MessageLookupByLibrary.simpleMessage(
          "Phrase à 12 Mots",
        ),
        "component_24WordSeed": MessageLookupByLibrary.simpleMessage(
          "Phrase à 24 Mots",
        ),
        "component_Apply": MessageLookupByLibrary.simpleMessage("Appliquer"),
        "component_advanced": MessageLookupByLibrary.simpleMessage("Avancé"),
        "component_apply": MessageLookupByLibrary.simpleMessage("Appliquer"),
        "component_areYouSure": MessageLookupByLibrary.simpleMessage(
          "Vous confirmez ?",
        ),
        "component_back": MessageLookupByLibrary.simpleMessage("Retour"),
        "component_cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
        "component_confirm": MessageLookupByLibrary.simpleMessage("Confirmer"),
        "component_content": MessageLookupByLibrary.simpleMessage("Contenu"),
        "component_continue": MessageLookupByLibrary.simpleMessage("Continuer"),
        "component_delete": MessageLookupByLibrary.simpleMessage("Supprimer"),
        "component_device": MessageLookupByLibrary.simpleMessage("Appareil"),
        "component_dismiss": MessageLookupByLibrary.simpleMessage("Fermer"),
        "component_done": MessageLookupByLibrary.simpleMessage("Terminer"),
        "component_dontShowAgain": MessageLookupByLibrary.simpleMessage(
          "Ne plus afficher",
        ),
        "component_exit": MessageLookupByLibrary.simpleMessage("Quitter"),
        "component_filter": MessageLookupByLibrary.simpleMessage("Filtrer"),
        "component_filter_button_all":
            MessageLookupByLibrary.simpleMessage("Tous"),
        "component_goToSettings": MessageLookupByLibrary.simpleMessage(
          "Accéder aux Paramètres",
        ),
        "component_learnMore":
            MessageLookupByLibrary.simpleMessage("Voir plus"),
        "component_minishield_buy":
            MessageLookupByLibrary.simpleMessage("Acheter"),
        "component_next": MessageLookupByLibrary.simpleMessage("Suivant"),
        "component_no": MessageLookupByLibrary.simpleMessage("Non"),
        "component_notificationText": MessageLookupByLibrary.simpleMessage(
          "Problème de connexion au réseau Tor",
        ),
        "component_ok": MessageLookupByLibrary.simpleMessage("OK"),
        "component_recover": MessageLookupByLibrary.simpleMessage("Récupérer"),
        "component_recoverWithQR": MessageLookupByLibrary.simpleMessage(
          "Récupérer avec un Code QR",
        ),
        "component_redeem": MessageLookupByLibrary.simpleMessage("Utiliser"),
        "component_reset":
            MessageLookupByLibrary.simpleMessage("Réinitialiser"),
        "component_resetFilter": MessageLookupByLibrary.simpleMessage(
          "Réinitialiser le filtre",
        ),
        "component_resetSorting": MessageLookupByLibrary.simpleMessage(
          "Réinitialiser le tri",
        ),
        "component_retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
        "component_save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
        "component_searching": MessageLookupByLibrary.simpleMessage(
          "Recherche en cours",
        ),
        "component_skip": MessageLookupByLibrary.simpleMessage("Passer"),
        "component_sortBy": MessageLookupByLibrary.simpleMessage("Trier par"),
        "component_tryAgain": MessageLookupByLibrary.simpleMessage("Réessayer"),
        "component_unpair": MessageLookupByLibrary.simpleMessage("Désappairer"),
        "component_update":
            MessageLookupByLibrary.simpleMessage("Mettre à jour"),
        "component_warning":
            MessageLookupByLibrary.simpleMessage("Avertissement"),
        "component_yes": MessageLookupByLibrary.simpleMessage("Oui"),
        "componet_disconnect":
            MessageLookupByLibrary.simpleMessage("Déconnecter"),
        "contactRampForSupport": MessageLookupByLibrary.simpleMessage(
          "Contacter l’assistance Ramp",
        ),
        "contactStripeForSupport": MessageLookupByLibrary.simpleMessage(
          "Contacter l’assistance Stripe",
        ),
        "copyToClipboard_address": MessageLookupByLibrary.simpleMessage(
          "Votre adresse sera copiée dans le presse-papiers de votre téléphone et pourra être visible par d’autres applications.",
        ),
        "copyToClipboard_txid": MessageLookupByLibrary.simpleMessage(
          "L’ID de transaction sera copié dans le presse-papiers, où d’autres applications du téléphone pourraient le voir.",
        ),
        "create_first_tag_modal_1_2_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les étiquettes vous aident à organiser vos coins.",
        ),
        "create_first_tag_modal_2_2_ie_text_field":
            MessageLookupByLibrary.simpleMessage(
          "Nouvelle étiquette, ex. : Plateforme",
        ),
        "create_first_tag_modal_2_2_suggest":
            MessageLookupByLibrary.simpleMessage(
          "Suggestions",
        ),
        "create_second_tag_modal_2_2_mostUsed":
            MessageLookupByLibrary.simpleMessage(
                "Étiquettes les plus utilisées"),
        "delete_emptyTag_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Voulez-vous vraiment supprimer l’étiquette ?",
        ),
        "delete_tag_modal_cta2": MessageLookupByLibrary.simpleMessage(
          "Supprimer l’Étiquette",
        ),
        "delete_tag_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "La suppression de cette étiquette laissera automatiquement ces coins sans étiquette.",
        ),
        "delete_wallet_for_good_error_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas pu contacter le serveur de Foundation pour supprimer les données chiffrées de votre portefeuille. Veuillez réessayer ou contacter l’assistance.",
        ),
        "delete_wallet_for_good_error_title":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de Supprimer le Portefeuille",
        ),
        "delete_wallet_for_good_instant_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Android sauvegarde automatiquement vos données Envoy toutes les 24 heures.\n\nPour supprimer immédiatement votre phrase de récupération Envoy des sauvegardes automatiques d’Android, vous pouvez effectuer une sauvegarde manuelle dans les [[Paramètres de votre appareil.]]",
        ),
        "delete_wallet_for_good_loading_heading":
            MessageLookupByLibrary.simpleMessage(
          "Suppression de votre portefeuille Envoy en cours",
        ),
        "delete_wallet_for_good_modal_cta2":
            MessageLookupByLibrary.simpleMessage(
          "Supprimer le Portefeuille",
        ),
        "delete_wallet_for_good_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Voulez-vous vraiment SUPPRIMER votre portefeuille Envoy ?",
        ),
        "delete_wallet_for_good_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre portefeuille a bien été supprimé",
        ),
        "descriptor_toast_descriptorCopied":
            MessageLookupByLibrary.simpleMessage(
          "Descripteur copié dans le presse-papiers.",
        ),
        "descriptor_toast_signatureCopied":
            MessageLookupByLibrary.simpleMessage(
          "Signature copiée dans le presse-papiers.",
        ),
        "device_deviceDetailsPrimeRemoved_accessoryRemoved":
            MessageLookupByLibrary.simpleMessage(
          "Accessoire retiré, reconnectez Passport.",
        ),
        "device_deviceDetailsPrimeRemoved_completeAccessorySetup":
            MessageLookupByLibrary.simpleMessage(
          "Finir de Configurer l’Accessoire",
        ),
        "device_deviceDetailsPrimeRemoved_pairPassportAgain":
            MessageLookupByLibrary.simpleMessage("Appairer Passport à Nouveau"),
        "device_deviceDetailsPrimeRemoved_reconnectPassport":
            MessageLookupByLibrary.simpleMessage("Reconnecter Passport"),
        "device_deviceDetailsPrime_connected":
            MessageLookupByLibrary.simpleMessage(
          "Connecté",
        ),
        "device_deviceDetailsPrime_connection":
            MessageLookupByLibrary.simpleMessage("Connexion"),
        "device_deviceDetailsPrime_disconnected":
            MessageLookupByLibrary.simpleMessage("Déconnecté"),
        "device_deviceDetailsPrime_securityCheck":
            MessageLookupByLibrary.simpleMessage("Vérification de Sécurité"),
        "devices_connectingToPrime_content":
            MessageLookupByLibrary.simpleMessage(
          "Gardez les deux appareils à proximité l’un de l’autre.",
        ),
        "devices_connectingToPrime_header":
            MessageLookupByLibrary.simpleMessage(
          "Connexion à Passport en Cours",
        ),
        "devices_connectionFailedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas pu se connecter à Passport Prime. Vérifiez que votre Passport Prime est allumé, que le Bluetooth est activé et que votre Passport Prime n’est pas déjà connecté à un autre appareil.",
        ),
        "devices_connectionFailedModal_header":
            MessageLookupByLibrary.simpleMessage("Échec de la Connexion"),
        "devices_empty_modal_video_cta1": MessageLookupByLibrary.simpleMessage(
          "Acheter Passport",
        ),
        "devices_empty_modal_video_cta2": MessageLookupByLibrary.simpleMessage(
          "Plus Tard",
        ),
        "devices_empty_text_explainer": MessageLookupByLibrary.simpleMessage(
          "Protégez vos bitcoins avec Passport.",
        ),
        "devices_firmwareUpdateModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Les mises à jour du micrologiciel de Passport Prime doivent être lancées directement sur l’appareil. Accédez à Settings > Update.",
        ),
        "devices_firmwareUpdateModal_header":
            MessageLookupByLibrary.simpleMessage(
          "Commencez sur l’Appareil Passport Prime",
        ),
        "devices_reconnectedSuccess_content":
            MessageLookupByLibrary.simpleMessage(
          "Votre appareil est maintenant prêt à l’emploi.",
        ),
        "devices_reconnectedSuccess_header":
            MessageLookupByLibrary.simpleMessage(
          "Appareil Reconnecté avec Succès !",
        ),
        "devices_reconnecting_content": MessageLookupByLibrary.simpleMessage(
          "Connexion à Passport Prime en Cours",
        ),
        "devices_reconnecting_header": MessageLookupByLibrary.simpleMessage(
          "Reconnexion en cours",
        ),
        "empty_tag_modal_subheading": m4,
        "envoy_account_tos_cta":
            MessageLookupByLibrary.simpleMessage("Accepter"),
        "envoy_account_tos_heading": MessageLookupByLibrary.simpleMessage(
          "Lisez et acceptez les Conditions d’Utilisation de Passport",
        ),
        "envoy_cameraPermissionRequest": MessageLookupByLibrary.simpleMessage(
          "Envoy a besoin de votre autorisation pour utiliser l’appareil photo de votre appareil afin de scanner les codes QR. Veuillez accéder aux paramètres de votre appareil et autoriser l’accès à l’appareil photo.",
        ),
        "envoy_cameraPermissionRequest_Header":
            MessageLookupByLibrary.simpleMessage("Autorisation requise"),
        "envoy_faq_answer_1": MessageLookupByLibrary.simpleMessage(
          "Envoy est un portefeuille Bitcoin mobile et une application compagnon de Passport, disponible sur iOS et Android.",
        ),
        "envoy_faq_answer_10": MessageLookupByLibrary.simpleMessage(
          "Non, chacun peut toujours télécharger, vérifier et installer manuellement une nouvelle version du micrologiciel. Pour en savoir plus, cliquez [[ici]].",
        ),
        "envoy_faq_answer_11": MessageLookupByLibrary.simpleMessage(
          "Tout à fait ! Vous pouvez gérer et utiliser autant d’appareils Passport que vous le souhaitez avec Envoy, sans aucune limite.",
        ),
        "envoy_faq_answer_12": MessageLookupByLibrary.simpleMessage(
          "Oui, Envoy facilite la gestion de plusieurs comptes.",
        ),
        "envoy_faq_answer_13": MessageLookupByLibrary.simpleMessage(
          "Envoy communique principalement à l’aide de codes QR. Les mises à jour du micrologiciel sont toutefois transférées depuis votre téléphone au moyen d’une carte microSD. Passport est fourni avec des adaptateurs microSD pour votre téléphone.",
        ),
        "envoy_faq_answer_14": MessageLookupByLibrary.simpleMessage(
          "Oui. Sachez simplement que les informations propres au portefeuille, comme les libellés attribués aux adresses ou aux UTXO, ne sont copiées ni vers Envoy ni depuis Envoy.",
        ),
        "envoy_faq_answer_15": MessageLookupByLibrary.simpleMessage(
          "C’est peut-être possible, car la plupart des portefeuilles matériels utilisant des codes QR communiquent de façon très similaire. Cette compatibilité n’est toutefois pas officiellement prise en charge. Envoy étant open source, nous invitons les projets d’autres portefeuilles matériels utilisant des codes QR à ajouter cette prise en charge !",
        ),
        "envoy_faq_answer_16": MessageLookupByLibrary.simpleMessage(
          "Pour le moment, Envoy ne prend en charge que les transactions Bitcoin « on-chain », enregistrées sur la blockchain. La prise en charge du réseau Lightning est prévue pour plus tard.",
        ),
        "envoy_faq_answer_17": MessageLookupByLibrary.simpleMessage(
          "Une personne qui trouverait votre téléphone devrait d’abord passer le verrouillage du système d’exploitation par code PIN ou authentification biométrique pour accéder à Envoy. Si elle y parvenait, ce qui est peu probable, elle pourrait envoyer des fonds depuis votre portefeuille mobile Envoy et consulter les soldes en Bitcoin des comptes Passport connectés. Les fonds de ces comptes Passport ne seraient toutefois pas menacés : toute transaction les utilisant doit être autorisée sur l’appareil Passport appairé.",
        ),
        "envoy_faq_answer_18": MessageLookupByLibrary.simpleMessage(
          "Avec un appareil Passport, Envoy fonctionne comme un portefeuille en lecture seule (« watch-only ») connecté à votre portefeuille matériel. Envoy peut préparer des transactions, mais elles ne peuvent pas être exécutées sans l’autorisation que seul Passport peut fournir. Passport assure le stockage hors ligne, tandis qu’Envoy sert simplement d’interface connectée à Internet ! Si vous créez un portefeuille mobile avec Envoy, ses clés sont stockées de manière sécurisée sur votre téléphone : ce portefeuille n’est donc pas considéré comme un stockage hors ligne. Cela n’a aucune incidence sur la sécurité des comptes Passport connectés.",
        ),
        "envoy_faq_answer_19": MessageLookupByLibrary.simpleMessage(
          "Oui, Envoy peut se connecter à votre propre nœud Bitcoin via les protocoles serveur Electrum ou Esplora. Pour vous connecter à votre serveur, scannez le code QR ou saisissez l’URL fournie dans les paramètres réseau d’Envoy.",
        ),
        "envoy_faq_answer_2": MessageLookupByLibrary.simpleMessage(
          "Envoy est conçu pour offrir une expérience d’utilisation aussi simple que possible pour un portefeuille Bitcoin, sans compromettre votre vie privée. Avec les Magic Backups d’Envoy, configurez en 60 secondes un portefeuille Bitcoin mobile dont vous gardez le contrôle, sans mots de récupération ! Si vous utilisez Passport, vous pouvez connecter votre appareil à Envoy pour le configurer facilement, mettre à jour son micrologiciel et profiter d’un portefeuille Bitcoin simple à utiliser.",
        ),
        "envoy_faq_answer_20": MessageLookupByLibrary.simpleMessage(
          "Aucune donnée personnelle n’est nécessaire pour télécharger ou installer Envoy, qui peut se connecter à Internet via Tor, un protocole protégeant votre vie privée. Foundation n’a donc aucun moyen de savoir qui vous êtes. Si vous souhaitez aller plus loin, vous pouvez également connecter Envoy à votre propre nœud Bitcoin et ainsi ne plus dépendre du tout des serveurs de Foundation.",
        ),
        "envoy_faq_answer_21": MessageLookupByLibrary.simpleMessage(
          "Oui. Depuis la version 1.4.0, Envoy vous permet de choisir précisément quels coins dépenser et de leur attribuer des étiquettes.",
        ),
        "envoy_faq_answer_22": MessageLookupByLibrary.simpleMessage(
          "Pour le moment, Envoy ne permet pas de regrouper plusieurs paiements dans une seule transaction.",
        ),
        "envoy_faq_answer_23": MessageLookupByLibrary.simpleMessage(
          "Oui. Depuis la version 1.4.0, Envoy permet de personnaliser entièrement les frais de transaction Bitcoin versés aux mineurs. Deux options de frais sont également proposées pour une sélection rapide : « Standard » et « Plus Rapide ». L’option « Standard » vise une confirmation de votre transaction sous 60 minutes, et l’option « Plus Rapide », sous 10 minutes. Ces délais sont des estimations fondées sur la congestion du réseau au moment où la transaction est préparée. Le coût des deux options vous est toujours indiqué avant que vous confirmiez la transaction.",
        ),
        "envoy_faq_answer_24": MessageLookupByLibrary.simpleMessage(
          "Oui ! Depuis la v1.7.0, vous pouvez acheter du Bitcoin directement dans Envoy et le faire déposer automatiquement sur le compte sélectionné : un compte de votre portefeuille mobile ou un compte lié à un appareil Passport. Il suffit d’appuyer sur le bouton « Acheter » depuis l’écran principal « Comptes ».",
        ),
        "envoy_faq_answer_3": MessageLookupByLibrary.simpleMessage(
          "Envoy est un portefeuille logiciel Bitcoin simple, doté de puissantes fonctionnalités de gestion des comptes et de protection de la vie privée, notamment les Magic Backups. Utilisez Envoy avec votre portefeuille matériel Passport pour le configurer, mettre à jour son micrologiciel et bien plus encore.",
        ),
        "envoy_faq_answer_4": MessageLookupByLibrary.simpleMessage(
          "Les Magic Backups sont le moyen le plus simple de configurer et de sauvegarder un portefeuille mobile Bitcoin. Elles conservent la phrase de récupération de votre portefeuille mobile dans le Trousseau iCloud ou la sauvegarde automatique Android, avec un chiffrement de bout en bout. Toutes les données de l’application sont chiffrées à l’aide de cette phrase, puis stockées sur les serveurs de Foundation. Configurez votre portefeuille en 60 secondes et restaurez-le automatiquement si vous perdez votre téléphone !",
        ),
        "envoy_faq_answer_5": MessageLookupByLibrary.simpleMessage(
          "Les Magic Backups sont entièrement facultatives si vous souhaitez utiliser Envoy comme portefeuille mobile. Si vous préférez gérer vous-même les mots de récupération et le fichier de sauvegarde de votre portefeuille mobile, choisissez « Configurer Manuellement la Phrase » lors de la configuration du portefeuille.",
        ),
        "envoy_faq_answer_6": MessageLookupByLibrary.simpleMessage(
          "Le fichier de sauvegarde Envoy contient les paramètres de l’application, les informations des comptes et les libellés des transactions. Il est chiffré à l’aide des mots de récupération de votre portefeuille mobile. Si vous utilisez les Magic Backups, ce fichier est stocké entièrement chiffré sur le serveur de Foundation. Si vous effectuez vos sauvegardes manuellement dans Envoy, vous pouvez télécharger le fichier et le conserver où vous le souhaitez : sur votre téléphone, sur un serveur cloud personnel ou sur un support physique, comme une carte microSD ou une clé USB. Vous pouvez aussi combiner ces emplacements.",
        ),
        "envoy_faq_answer_7": MessageLookupByLibrary.simpleMessage(
          "Non, les fonctionnalités principales d’Envoy resteront toujours gratuites. À l’avenir, nous pourrions proposer des services ou des abonnements payants facultatifs.",
        ),
        "envoy_faq_answer_8": MessageLookupByLibrary.simpleMessage(
          "Oui, comme tout ce que nous développons chez Foundation, Envoy est entièrement open source. Envoy est distribué sous la même licence [[GPLv3]] que le micrologiciel de Passport. Pour consulter notre code source, cliquez [[ici]].",
        ),
        "envoy_faq_answer_9": MessageLookupByLibrary.simpleMessage(
          "Non, nous mettons tout en œuvre pour que Passport soit compatible avec le plus grand nombre possible de portefeuilles logiciels. Retrouvez la liste complète, ainsi que des tutoriels, [[ici]].",
        ),
        "envoy_faq_link_10": MessageLookupByLibrary.simpleMessage(
          "https://docs.foundation.xyz/firmware-updates/passport/",
        ),
        "envoy_faq_link_8_1": MessageLookupByLibrary.simpleMessage(
          "https://www.gnu.org/licenses/gpl-3.0.en.html",
        ),
        "envoy_faq_link_8_2": MessageLookupByLibrary.simpleMessage(
          "https://github.com/Foundation-Devices/envoy",
        ),
        "envoy_faq_link_9": MessageLookupByLibrary.simpleMessage(
          "https://docs.foundation.xyz/passport/connect/",
        ),
        "envoy_faq_question_1": MessageLookupByLibrary.simpleMessage(
          "Qu’est-ce qu’Envoy ?",
        ),
        "envoy_faq_question_10": MessageLookupByLibrary.simpleMessage(
          "Faut-il utiliser Envoy pour mettre à jour le micrologiciel de Passport ?",
        ),
        "envoy_faq_question_11": MessageLookupByLibrary.simpleMessage(
          "Puis-je gérer plusieurs appareils Passport avec Envoy ?",
        ),
        "envoy_faq_question_12": MessageLookupByLibrary.simpleMessage(
          "Puis-je gérer plusieurs comptes associés au même appareil Passport ?",
        ),
        "envoy_faq_question_13": MessageLookupByLibrary.simpleMessage(
          "Comment Envoy communique-t-il avec Passport ?",
        ),
        "envoy_faq_question_14": MessageLookupByLibrary.simpleMessage(
          "Puis-je utiliser Envoy en parallèle d’un autre logiciel comme Sparrow Wallet ?",
        ),
        "envoy_faq_question_15": MessageLookupByLibrary.simpleMessage(
          "Puis-je gérer d’autres portefeuilles matériels avec Envoy ?",
        ),
        "envoy_faq_question_16": MessageLookupByLibrary.simpleMessage(
          "Envoy est-il compatible avec le Lightning Network ?",
        ),
        "envoy_faq_question_17": MessageLookupByLibrary.simpleMessage(
          "Que se passe-t-il si je perds le téléphone sur lequel Envoy est installé ?",
        ),
        "envoy_faq_question_18": MessageLookupByLibrary.simpleMessage(
          "Envoy est-il considéré comme une solution de stockage hors ligne ?",
        ),
        "envoy_faq_question_19": MessageLookupByLibrary.simpleMessage(
          "Puis-je connecter Envoy à mon propre nœud Bitcoin ?",
        ),
        "envoy_faq_question_2": MessageLookupByLibrary.simpleMessage(
          "Pourquoi devrais-je utiliser Envoy ?",
        ),
        "envoy_faq_question_20": MessageLookupByLibrary.simpleMessage(
          "Comment Envoy protège-t-il ma vie privée ?",
        ),
        "envoy_faq_question_21": MessageLookupByLibrary.simpleMessage(
          "Envoy permet-il de choisir les coins à utiliser ?",
        ),
        "envoy_faq_question_22": MessageLookupByLibrary.simpleMessage(
          "Envoy permet-il de regrouper plusieurs paiements dans une seule transaction ?",
        ),
        "envoy_faq_question_23": MessageLookupByLibrary.simpleMessage(
          "Envoy permet-il de choisir manuellement les frais de transaction versés aux mineurs ?",
        ),
        "envoy_faq_question_24": MessageLookupByLibrary.simpleMessage(
          "Puis-je acheter du Bitcoin avec Envoy ?",
        ),
        "envoy_faq_question_3": MessageLookupByLibrary.simpleMessage(
          "Que peut faire Envoy ?",
        ),
        "envoy_faq_question_4": MessageLookupByLibrary.simpleMessage(
          "Qu’est-ce que la Magic Backup d’Envoy ?",
        ),
        "envoy_faq_question_5": MessageLookupByLibrary.simpleMessage(
          "Est-il obligatoire d’utiliser les Magic Backups d’Envoy ?",
        ),
        "envoy_faq_question_6": MessageLookupByLibrary.simpleMessage(
          "Qu’est-ce que le fichier de sauvegarde Envoy ?",
        ),
        "envoy_faq_question_7": MessageLookupByLibrary.simpleMessage(
          "Faut-il payer pour utiliser Envoy ?",
        ),
        "envoy_faq_question_8": MessageLookupByLibrary.simpleMessage(
          "Envoy Est-Il Open Source ?",
        ),
        "envoy_faq_question_9": MessageLookupByLibrary.simpleMessage(
          "Dois-je utiliser Envoy pour effectuer des transactions avec Passport ?",
        ),
        "envoy_fw_fail_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas réussi à copier le micrologiciel sur la carte microSD.",
        ),
        "envoy_fw_fail_subheading": MessageLookupByLibrary.simpleMessage(
          "Vérifiez que la carte microSD est correctement insérée dans votre téléphone, puis réessayez. Vous pouvez également télécharger le micrologiciel depuis notre page [[GitHub]].",
        ),
        "envoy_fw_intro_cta": MessageLookupByLibrary.simpleMessage(
          "Télécharger le Micrologiciel",
        ),
        "envoy_fw_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Passons maintenant à la mise à jour du micrologiciel de Passport",
        ),
        "envoy_fw_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Envoy vous permet de mettre à jour votre Passport depuis votre téléphone à l’aide de l’adaptateur microSD fourni.\n\nSi vous avez de l’expérience, vous pouvez [[appuyer ici]] pour télécharger et vérifier vous-même le micrologiciel sur un ordinateur.",
        ),
        "envoy_fw_ios_instructions_heading":
            MessageLookupByLibrary.simpleMessage(
          "Autoriser Envoy à accéder à la carte microSD",
        ),
        "envoy_fw_ios_instructions_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Autorisez Envoy à copier des fichiers sur la carte microSD. Appuyez sur Parcourir, PASSPORT-SD, puis Ouvrir.",
        ),
        "envoy_fw_microsd_fails_cta2": MessageLookupByLibrary.simpleMessage(
          "Télécharger sur GitHub",
        ),
        "envoy_fw_microsd_fails_heading": MessageLookupByLibrary.simpleMessage(
          "Désolé, nous ne pouvons pas récupérer la mise à jour du micrologiciel pour le moment.",
        ),
        "envoy_fw_microsd_heading": MessageLookupByLibrary.simpleMessage(
          "Insérez la carte microSD dans votre téléphone",
        ),
        "envoy_fw_microsd_subheading": MessageLookupByLibrary.simpleMessage(
          "Insérez l’adaptateur de carte microSD fourni dans votre téléphone, puis insérez la carte microSD dans l’adaptateur.",
        ),
        "envoy_fw_passport_heading": MessageLookupByLibrary.simpleMessage(
          "Retirez la carte microSD et insérez-la dans Passport",
        ),
        "envoy_fw_passport_onboarded_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Insérez la carte microSD dans Passport, puis accédez à Settings -> Firmware -> Update Firmware.\n\nAvant cette opération, vérifiez que la batterie de Passport est suffisamment chargée.",
        ),
        "envoy_fw_passport_subheading": MessageLookupByLibrary.simpleMessage(
          "Insérez la carte microSD dans Passport, puis suivez les instructions.\n\nAvant cette opération, vérifiez que la batterie de Passport est suffisamment chargée.",
        ),
        "envoy_fw_progress_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy copie le micrologiciel\nsur la carte microSD",
        ),
        "envoy_fw_progress_subheading": MessageLookupByLibrary.simpleMessage(
          "Cela peut prendre quelques secondes. Veuillez laisser la carte microSD en place jusqu’à la fin de l’opération.",
        ),
        "envoy_fw_success_heading": MessageLookupByLibrary.simpleMessage(
          "Le micrologiciel a bien été copié\nsur la carte microSD",
        ),
        "envoy_fw_success_subheading": MessageLookupByLibrary.simpleMessage(
          "Avant de retirer la carte microSD de votre téléphone, appuyez sur le bouton « Démonter la carte SD » dans le gestionnaire de fichiers.",
        ),
        "envoy_fw_success_subheading_ios": MessageLookupByLibrary.simpleMessage(
          "La dernière version du micrologiciel a été copiée sur la carte microSD et est prête à être installée sur Passport.",
        ),
        "envoy_pin_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Saisissez un code PIN de 6 à 12 chiffres sur Passport",
        ),
        "envoy_pin_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Passport demandera toujours le code PIN au démarrage. Nous vous recommandons de choisir un code PIN unique et de le noter.\n\nSi vous oubliez votre code PIN, il sera impossible de récupérer Passport et l’appareil sera définitivement désactivé.",
        ),
        "envoy_pp_new_seed_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "Créez maintenant une sauvegarde chiffrée de votre phrase de récupération",
        ),
        "envoy_pp_new_seed_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport sauvegardera votre phrase de récupération et les paramètres de l’appareil sur une carte microSD chiffrée.",
        ),
        "envoy_pp_new_seed_heading": MessageLookupByLibrary.simpleMessage(
          "Sur Passport, sélectionnez\n« Create New Seed »",
        ),
        "envoy_pp_new_seed_subheading": MessageLookupByLibrary.simpleMessage(
          "Avalanche Noise Source, le générateur de nombres véritablement aléatoires open source de Passport, contribue à créer une phrase de récupération robuste.",
        ),
        "envoy_pp_new_seed_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Félicitations, votre nouvelle phrase de récupération a été créée",
        ),
        "envoy_pp_new_seed_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Nous allons maintenant connecter Envoy et Passport.",
        ),
        "envoy_pp_restore_backup_heading": MessageLookupByLibrary.simpleMessage(
          "Sur Passport, sélectionnez\nRestore Backup",
        ),
        "envoy_pp_restore_backup_password_heading":
            MessageLookupByLibrary.simpleMessage("Déchiffrer votre Sauvegarde"),
        "envoy_pp_restore_backup_password_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour déchiffrer le fichier de sauvegarde, saisissez le code de sauvegarde à 20 chiffres affiché lors de la création du fichier.\n\nSi vous avez perdu ou oublié ce code, vous pouvez utiliser vos mots de récupération pour effectuer la restauration.",
        ),
        "envoy_pp_restore_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Utilisez cette fonctionnalité pour restaurer votre Passport à partir d’une sauvegarde chiffrée stockée sur une carte microSD provenant d’un autre Passport.\n\nVous aurez besoin du mot de passe pour déchiffrer la sauvegarde.",
        ),
        "envoy_pp_restore_backup_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre fichier de sauvegarde a été restauré avec succès",
        ),
        "envoy_pp_restore_seed_heading": MessageLookupByLibrary.simpleMessage(
          "Sur Passport, sélectionnez\nRestore Seed",
        ),
        "envoy_pp_restore_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Restaurez une phrase de récupération existante de 12 ou 24 mots.",
        ),
        "envoy_pp_restore_seed_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre phrase de récupération a bien été restaurée",
        ),
        "envoy_pp_setup_intro_cta1": MessageLookupByLibrary.simpleMessage(
          "Créer une Nouvelle Phrase",
        ),
        "envoy_pp_setup_intro_cta2": MessageLookupByLibrary.simpleMessage(
          "Saisir Phrase",
        ),
        "envoy_pp_setup_intro_cta3": MessageLookupByLibrary.simpleMessage(
          "Restaurer une Sauvegarde",
        ),
        "envoy_pp_setup_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Comment souhaitez-vous configurer votre Passport ?",
        ),
        "envoy_pp_setup_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Avec votre Passport, créez une phrase de récupération, restaurez un portefeuille ou la sauvegarde d’un autre Passport.",
        ),
        "envoy_scv_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Commençons par vérifier que votre Passport est sécurisé",
        ),
        "envoy_scv_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Cette vérification de sécurité permettra de vérifier que votre Passport n’a pas été altéré pendant le transport.",
        ),
        "envoy_scv_result_error_heading": MessageLookupByLibrary.simpleMessage(
          "Connexion Impossible",
        ),
        "envoy_scv_result_error_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas pu se connecter au serveur de vérification de sécurité. Vérifiez votre connexion et réessayez.",
        ),
        "envoy_scv_result_fail_cta1": MessageLookupByLibrary.simpleMessage(
          "Nous Contacter",
        ),
        "envoy_scv_result_fail_heading": MessageLookupByLibrary.simpleMessage(
          "La sécurité de votre Passport pourrait être compromise",
        ),
        "envoy_scv_result_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas pu vérifier la sécurité de votre Passport. Veuillez nous contacter pour obtenir de l’aide.",
        ),
        "envoy_scv_result_ok_heading": MessageLookupByLibrary.simpleMessage(
          "Votre Passport est sécurisé",
        ),
        "envoy_scv_result_ok_subheading": MessageLookupByLibrary.simpleMessage(
          "Ensuite, créez un code PIN pour protéger votre Passport",
        ),
        "envoy_scv_scan_qr_heading": MessageLookupByLibrary.simpleMessage(
          "Ensuite, scannez le code QR affiché sur l’écran de votre Passport",
        ),
        "envoy_scv_scan_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "Ce code QR finalise la validation et transmet à Envoy certaines informations sur Passport.",
        ),
        "envoy_scv_show_qr_heading": MessageLookupByLibrary.simpleMessage(
          "Sur Passport, sélectionnez Envoy App et scannez ce code QR",
        ),
        "envoy_scv_show_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "Ce code QR contient les données de validation et de configuration.",
        ),
        "envoy_support_community": MessageLookupByLibrary.simpleMessage(
          "COMMUNAUTÉ",
        ),
        "envoy_support_documentation": MessageLookupByLibrary.simpleMessage(
          "Documentation",
        ),
        "envoy_support_email": MessageLookupByLibrary.simpleMessage("E-mail"),
        "envoy_support_telegram":
            MessageLookupByLibrary.simpleMessage("Telegram"),
        "envoy_welcome_screen_cta1": MessageLookupByLibrary.simpleMessage(
          "Activer Magic Backups",
        ),
        "envoy_welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "Configurer Manuellement la Phrase",
        ),
        "envoy_welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Créer un Portefeuille",
        ),
        "envoy_welcome_screen_subheading": MessageLookupByLibrary.simpleMessage(
          "Pour une configuration fluide, nous recommandons les [[Magic Backups]].\n\nUtilisateurs avancés : créez ou restaurez une phrase de récupération.",
        ),
        "erase_wallet_with_balance_modal_CTA1":
            MessageLookupByLibrary.simpleMessage("Revenir à mes Comptes"),
        "erase_wallet_with_balance_modal_CTA2":
            MessageLookupByLibrary.simpleMessage("Supprimer les Comptes"),
        "erase_wallet_with_balance_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Avant de supprimer votre portefeuille Envoy, veuillez retirer tous les fonds de vos comptes. \nUne fois cette opération terminée, allez dans Sauvegardes > Supprimer les Portefeuilles et les Sauvegardes.",
        ),
        "exploreAddresses_listFilter_unused":
            MessageLookupByLibrary.simpleMessage(
          "Non utilisées",
        ),
        "exploreAddresses_listFilter_used":
            MessageLookupByLibrary.simpleMessage(
          "Utilisées",
        ),
        "exploreAddresses_listFilter_zeroBalance":
            MessageLookupByLibrary.simpleMessage("Solde 0"),
        "exploreAddresses_listModal_backToList":
            MessageLookupByLibrary.simpleMessage("Retour à la Liste"),
        "exploreAddresses_listModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Cette adresse a été utilisée au moins une fois. Pour protéger votre vie privée, il est recommandé d’utiliser une nouvelle adresse lorsque vous recevez des bitcoins.",
        ),
        "exploreAddresses_listModal_showAddress":
            MessageLookupByLibrary.simpleMessage("Afficher l’Adresse"),
        "exploreAddresses_list_header": MessageLookupByLibrary.simpleMessage(
          "Explorer les Adresses",
        ),
        "exploreAddresses_qr_derivationPath":
            MessageLookupByLibrary.simpleMessage(
          "Chemin de Dérivation",
        ),
        "exploreAddresses_qr_header": m5,
        "exploreAddresses_qr_warningReused":
            MessageLookupByLibrary.simpleMessage(
          "Cette adresse a déjà été utilisée. Évitez de la réutiliser afin de protéger votre vie privée. ",
        ),
        "exploreAddresses_searchError_continueSearching":
            MessageLookupByLibrary.simpleMessage("Continuer la Recherche"),
        "exploreAddresses_searchError_notFound": m6,
        "exploreAdresses_activityOptions_deleteAccount":
            MessageLookupByLibrary.simpleMessage("Supprimer le Compte"),
        "exploreAdresses_activityOptions_editAccountName":
            MessageLookupByLibrary.simpleMessage("Renommer le Compte"),
        "exploreAdresses_activityOptions_exploreAddresses":
            MessageLookupByLibrary.simpleMessage("Explorer les Adresses"),
        "exploreAdresses_activityOptions_showDescriptor":
            MessageLookupByLibrary.simpleMessage("Afficher le Descripteur"),
        "exploreAdresses_activityOptions_signMessage":
            MessageLookupByLibrary.simpleMessage("Signer un Message"),
        "export_backup_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "Ce fichier chiffré contient des données utiles du portefeuille : libellés, comptes et paramètres.\nIl est chiffré avec la phrase de récupération de votre portefeuille mobile. Sauvegardez-la en lieu sûr.",
        ),
        "export_backup_send_CTA1": MessageLookupByLibrary.simpleMessage(
          "Télécharger la Sauvegarde",
        ),
        "export_backup_send_CTA2":
            MessageLookupByLibrary.simpleMessage("Ignorer"),
        "export_seed_modal_12_words_CTA2": MessageLookupByLibrary.simpleMessage(
          "Afficher le Code QR",
        ),
        "export_seed_modal_QR_code_CTA2": MessageLookupByLibrary.simpleMessage(
          "Afficher la Phrase",
        ),
        "export_seed_modal_QR_code_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour utiliser ce code QR dans Envoy sur un nouveau téléphone, accédez à Configurer Envoy > Récupérer Magic Backup > Récupérer avec un code QR",
        ),
        "export_seed_modal_QR_code_subheading_passphrase":
            MessageLookupByLibrary.simpleMessage(
          "This seed is protected by a passphrase. You need these seed words and the passphrase to recover your funds.",
        ),
        "export_seed_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "L’écran suivant affiche des informations très sensibles.\n\nToute personne ayant accès à ces données peut voler vos bitcoins. Procédez avec une extrême prudence.",
        ),
        "filter_sortBy_aToZ": MessageLookupByLibrary.simpleMessage("De A à Z"),
        "filter_sortBy_highest": MessageLookupByLibrary.simpleMessage(
          "Valeur décroissante",
        ),
        "filter_sortBy_lowest": MessageLookupByLibrary.simpleMessage(
          "Valeur croissante",
        ),
        "filter_sortBy_newest": MessageLookupByLibrary.simpleMessage(
          "Plus récents d’abord",
        ),
        "filter_sortBy_oldest": MessageLookupByLibrary.simpleMessage(
          "Plus anciens d’abord",
        ),
        "filter_sortBy_zToA": MessageLookupByLibrary.simpleMessage("De Z à A"),
        "finalize_catchAll_backUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegarder la Clé Maître",
        ),
        "finalize_catchAll_backingUpMasterKey":
            MessageLookupByLibrary.simpleMessage("Sauvegarde de la Clé Maître"),
        "finalize_catchAll_connectAccount":
            MessageLookupByLibrary.simpleMessage(
          "Connecter le Compte",
        ),
        "finalize_catchAll_connectingAccount":
            MessageLookupByLibrary.simpleMessage(
          "Connexion du Compte",
        ),
        "finalize_catchAll_creatingPin": MessageLookupByLibrary.simpleMessage(
          "Création du code PIN",
        ),
        "finalize_catchAll_header": MessageLookupByLibrary.simpleMessage(
          "Continuez sur Passport Prime",
        ),
        "finalize_catchAll_masterKeyBackedUp":
            MessageLookupByLibrary.simpleMessage(
          "Clé Maître Sauvegardée",
        ),
        "finalize_catchAll_masterKeySetUp":
            MessageLookupByLibrary.simpleMessage(
          "Clé Maître Configurée",
        ),
        "finalize_catchAll_pinCreated": MessageLookupByLibrary.simpleMessage(
          "Code PIN créé",
        ),
        "finalize_catchAll_setUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
          "Configurer la Clé Maître",
        ),
        "finalize_catchAll_settingUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
                "Configuration de la Clé Maître"),
        "finish_connectedSuccess_content": MessageLookupByLibrary.simpleMessage(
          "Envoy est configuré et prêt pour vos bitcoins !",
        ),
        "finish_connectedSuccess_header": MessageLookupByLibrary.simpleMessage(
          "Portefeuille Connecté avec Succès",
        ),
        "firmware_connectionModalCancelUpdate_cancelUpdate":
            MessageLookupByLibrary.simpleMessage("Annuler la Mise à Jour"),
        "firmware_connectionModalCancelUpdate_content":
            MessageLookupByLibrary.simpleMessage(
          "Cette action annulera la mise à jour du micrologiciel. Passport Prime restera sur la version actuelle.",
        ),
        "firmware_connectionModalCancelUpdate_header":
            MessageLookupByLibrary.simpleMessage("Annuler la Mise à Jour ?"),
        "firmware_downloadingUpdate_aboutOneMin":
            MessageLookupByLibrary.simpleMessage("Il reste environ 1 minute"),
        "firmware_downloadingUpdate_downloaded":
            MessageLookupByLibrary.simpleMessage("Mise à Jour Téléchargée"),
        "firmware_downloadingUpdate_estimating":
            MessageLookupByLibrary.simpleMessage(
                "Estimation du temps restant…"),
        "firmware_downloadingUpdate_header":
            MessageLookupByLibrary.simpleMessage(
          "Téléchargement en Cours",
        ),
        "firmware_downloadingUpdate_timeRemaining": m7,
        "firmware_downloadingUpdate_transferring":
            MessageLookupByLibrary.simpleMessage(
                "Transfert sur Passport Prime"),
        "firmware_rebootReconnect_content":
            MessageLookupByLibrary.simpleMessage(
          "Une fois Passport Prime redémarré, suivez les instructions sur votre Passport pour l’appairer à Envoy. Scannez le code QR dès qu’il s’affiche.",
        ),
        "firmware_rebootSetup_content": MessageLookupByLibrary.simpleMessage(
          "Après le redémarrage de Passport Prime, vous devrez reprendre la configuration depuis le début. Suivez les instructions sur votre Passport, puis scannez le code QR sur son écran.",
        ),
        "firmware_rebootSetup_header": MessageLookupByLibrary.simpleMessage(
          "Configurer Passport Prime",
        ),
        "firmware_updateAvailable_content2": m8,
        "firmware_updateAvailable_estimatedUpdateTime": m9,
        "firmware_updateAvailable_header": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour Disponible",
        ),
        "firmware_updateAvailable_whatsNew": m10,
        "firmware_updateError_downloadFailed":
            MessageLookupByLibrary.simpleMessage(
          "Échec du Téléchargement",
        ),
        "firmware_updateError_header": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour Échouée",
        ),
        "firmware_updateError_installFailed":
            MessageLookupByLibrary.simpleMessage(
          "Échec de l’Installation",
        ),
        "firmware_updateError_receivingFailed":
            MessageLookupByLibrary.simpleMessage("Échec du Transfert"),
        "firmware_updateError_verifyFailed":
            MessageLookupByLibrary.simpleMessage(
          "Échec de la Vérification",
        ),
        "firmware_updateModalConnectionLostToast_unableToReconnect":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de se reconnecter à Passport Prime.",
        ),
        "firmware_updateModalConnectionLost_exit":
            MessageLookupByLibrary.simpleMessage("Quitter l’Installation"),
        "firmware_updateModalConnectionLost_header":
            MessageLookupByLibrary.simpleMessage("Connexion Perdue"),
        "firmware_updateModalConnectionLost_reconnecting":
            MessageLookupByLibrary.simpleMessage("Reconnexion…"),
        "firmware_updateModalConnectionLost_tryToReconnect":
            MessageLookupByLibrary.simpleMessage("Tenter de se Reconnecter"),
        "firmware_updateSuccess_content1": m11,
        "firmware_updateSuccess_content2": MessageLookupByLibrary.simpleMessage(
          "Continuez la configuration sur Passport Prime.",
        ),
        "firmware_updateSuccess_header": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour Réussie",
        ),
        "firmware_updatingDownload_content":
            MessageLookupByLibrary.simpleMessage(
          "Gardez les deux appareils à proximité l’un de l’autre.",
        ),
        "firmware_updatingDownload_downloading":
            MessageLookupByLibrary.simpleMessage("Téléchargement en Cours"),
        "firmware_updatingDownload_header":
            MessageLookupByLibrary.simpleMessage(
          "Mise à Jour",
        ),
        "firmware_updatingDownload_transfer":
            MessageLookupByLibrary.simpleMessage(
          "Transférer sur Passport Prime",
        ),
        "firmware_updatingPrime_content2": MessageLookupByLibrary.simpleMessage(
          "La configuration reprendra une fois Prime redémarré.",
        ),
        "firmware_updatingPrime_installUpdate":
            MessageLookupByLibrary.simpleMessage("Lancer l’Installation"),
        "firmware_updatingPrime_installingUpdate":
            MessageLookupByLibrary.simpleMessage("Installation en Cours"),
        "firmware_updatingPrime_primeRestarting":
            MessageLookupByLibrary.simpleMessage("Passport Prime redémarre"),
        "firmware_updatingPrime_restartPrime":
            MessageLookupByLibrary.simpleMessage(
          "Redémarrer Passport Prime",
        ),
        "firmware_updatingPrime_updateInstalled":
            MessageLookupByLibrary.simpleMessage("Mise à Jour Installée"),
        "firmware_updatingPrime_verified": MessageLookupByLibrary.simpleMessage(
          "Mise à Jour Vérifiée",
        ),
        "firmware_updatingPrime_verifying":
            MessageLookupByLibrary.simpleMessage(
          "Vérification en Cours",
        ),
        "header_buyBitcoin":
            MessageLookupByLibrary.simpleMessage("Achat Bitcoin"),
        "header_chooseAccount": MessageLookupByLibrary.simpleMessage(
          "CHOISIR UN COMPTE",
        ),
        "hide_amount_first_time_text": MessageLookupByLibrary.simpleMessage(
          "Balayez pour afficher ou masquer votre solde.",
        ),
        "hot_wallet_accounts_creation_done_text_explainer":
            MessageLookupByLibrary.simpleMessage(
          "Appuyez sur cette carte pour recevoir du Bitcoin.",
        ),
        "hot_wallet_accounts_creation_done_text_explainer_more_than_1_accnt":
            MessageLookupByLibrary.simpleMessage(
          "Appuyez sur l’une de ces cartes pour recevoir du Bitcoin.",
        ),
        "invalid_qr_heading": MessageLookupByLibrary.simpleMessage(
          "Code QR Invalide",
        ),
        "invalid_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "Le code QR ne contient pas de transaction Bitcoin valide (PSBT). Veuillez vérifier et réessayer.",
        ),
        "launch_screen_faceID_fail_CTA": MessageLookupByLibrary.simpleMessage(
          "Réessayer",
        ),
        "launch_screen_faceID_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Échec de l’Authentification",
        ),
        "launch_screen_faceID_fail_subheading":
            MessageLookupByLibrary.simpleMessage("Veuillez réessayer"),
        "launch_screen_lockedout_heading": MessageLookupByLibrary.simpleMessage(
          "Accès Bloqué",
        ),
        "launch_screen_lockedout_wait_subheading":
            MessageLookupByLibrary.simpleMessage(
          "L’authentification biométrique est désactivée. Fermez l’application, attendez 30 secondes et réessayez.",
        ),
        "learning_center_device_envoy": MessageLookupByLibrary.simpleMessage(
          "Envoy",
        ),
        "learning_center_device_passport": MessageLookupByLibrary.simpleMessage(
          "Passport",
        ),
        "learning_center_device_passportCore":
            MessageLookupByLibrary.simpleMessage(
          "Passport Core",
        ),
        "learning_center_device_passportPrime":
            MessageLookupByLibrary.simpleMessage("Passport Prime"),
        "learning_center_filterEmpty_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les filtres actifs masquent tous les résultats.\nModifiez ou effacez les filtres pour en voir plus.",
        ),
        "learning_center_filter_all":
            MessageLookupByLibrary.simpleMessage("Tous"),
        "learning_center_results_title": MessageLookupByLibrary.simpleMessage(
          "Résultats",
        ),
        "learning_center_search_input": MessageLookupByLibrary.simpleMessage(
          "Chercher…",
        ),
        "learning_center_title_blog":
            MessageLookupByLibrary.simpleMessage("Blog"),
        "learning_center_title_faq":
            MessageLookupByLibrary.simpleMessage("FAQ"),
        "learning_center_title_video": MessageLookupByLibrary.simpleMessage(
          "Vidéos",
        ),
        "learningcenter_status_read":
            MessageLookupByLibrary.simpleMessage("Lu"),
        "learningcenter_status_watched": MessageLookupByLibrary.simpleMessage(
          "Visionnée",
        ),
        "magic_setup_generate_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "Chiffrement de Votre Sauvegarde",
        ),
        "magic_setup_generate_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy chiffre la sauvegarde de votre portefeuille.\n\nCette sauvegarde contient des données utiles : étiquettes, notes, comptes et paramètres.",
        ),
        "magic_setup_generate_envoy_key_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy crée une phrase de récupération Bitcoin sécurisée, chiffrée de bout en bout et stockée dans votre sauvegarde Android.",
        ),
        "magic_setup_generate_envoy_key_heading":
            MessageLookupByLibrary.simpleMessage(
          "Création de Votre Phrase de Récupération Envoy",
        ),
        "magic_setup_generate_envoy_key_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy crée une phrase de récupération Bitcoin sécurisée, chiffrée de bout en bout et stockée dans votre Trousseau iCloud.",
        ),
        "magic_setup_recovery_fail_Android_CTA1":
            MessageLookupByLibrary.simpleMessage("Réessayer"),
        "magic_setup_recovery_fail_Android_CTA2":
            MessageLookupByLibrary.simpleMessage("Récupérer par Code QR"),
        "magic_setup_recovery_fail_Android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne trouve aucune Magic Backup.\n\nVeuillez vérifier que vous êtes connecté avec le bon compte Google et que vous avez restauré la dernière sauvegarde de votre appareil.",
        ),
        "magic_setup_recovery_fail_backup_heading":
            MessageLookupByLibrary.simpleMessage("Magic Backup Introuvable"),
        "magic_setup_recovery_fail_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne trouve aucun fichier Magic Backup sur le serveur de Foundation.\n\nVérifiez que vous récupérez un portefeuille ayant utilisé les Magic Backups.",
        ),
        "magic_setup_recovery_fail_connectivity_heading":
            MessageLookupByLibrary.simpleMessage("Erreur de Connexion"),
        "magic_setup_recovery_fail_connectivity_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne peut pas joindre le serveur de Foundation pour récupérer les données de votre Magic Backup.\n\nVous pouvez réessayer, importer votre propre fichier de sauvegarde Envoy ou continuer sans.",
        ),
        "magic_setup_recovery_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Échec de la Récupération",
        ),
        "magic_setup_recovery_fail_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne trouve aucune Magic Backup.\n\nVeuillez vérifier que vous êtes connecté avec le bon compte Apple et que vous avez restauré votre dernière sauvegarde iCloud.",
        ),
        "magic_setup_recovery_retry_header":
            MessageLookupByLibrary.simpleMessage(
          "Récupération du portefeuille Envoy",
        ),
        "magic_setup_send_backup_to_envoy_server_heading":
            MessageLookupByLibrary.simpleMessage("Envoi de Votre Sauvegarde"),
        "magic_setup_send_backup_to_envoy_server_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy transfère la sauvegarde chiffrée de votre portefeuille vers les serveurs de Foundation.\n\nVotre sauvegarde étant chiffrée de bout en bout, Foundation n’y a pas accès et n’en connaît pas le contenu.",
        ),
        "magic_setup_tutorial_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Le moyen le plus simple de créer un nouveau portefeuille Bitcoin, en toute souveraineté.\n\nMagic Backups : portefeuille et paramètres copiés via la sauvegarde automatique Android, 100 % chiffrés de bout en bout. \n\n[[En savoir plus]].",
        ),
        "magic_setup_tutorial_heading": MessageLookupByLibrary.simpleMessage(
          "Magic Backups",
        ),
        "magic_setup_tutorial_ios_CTA1": MessageLookupByLibrary.simpleMessage(
          "Créer la Magic Backup",
        ),
        "magic_setup_tutorial_ios_CTA2": MessageLookupByLibrary.simpleMessage(
          "Récupérer Magic Backup",
        ),
        "magic_setup_tutorial_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Le moyen le plus simple de créer un nouveau portefeuille Bitcoin, en toute souveraineté.\n\nMagic Backups : portefeuille et paramètres copiés automatiquement via le Trousseau iCloud, 100 % chiffrés de bout en bout. \n\n[[En savoir plus]].",
        ),
        "magic_setup_upload_failed_heading":
            MessageLookupByLibrary.simpleMessage(
          "Échec d’Envoi de Sauvegarde",
        ),
        "magic_setup_upload_failed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Votre portefeuille est ici. Envoyez la sauvegarde plus tard dans les Paramètres.",
        ),
        "manage_account_address_card_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy générera une nouvelle adresse une fois celle ci-dessous utilisée.",
        ),
        "manage_account_address_heading": MessageLookupByLibrary.simpleMessage(
          "DÉTAILS DU COMPTE",
        ),
        "manage_account_descriptor_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Ne partagez ce descripteur que si vous acceptez que vos transactions deviennent publiques.",
        ),
        "manage_account_menu_editAccountName":
            MessageLookupByLibrary.simpleMessage(
          "RENOMMER LE COMPTE",
        ),
        "manage_account_menu_showDescriptor":
            MessageLookupByLibrary.simpleMessage(
          "VOIR LE DESCRIPTEUR",
        ),
        "manage_account_remove_heading": MessageLookupByLibrary.simpleMessage(
          "Vous confirmez ?",
        ),
        "manage_account_remove_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Le compte sera uniquement retiré d’Envoy.",
        ),
        "manage_account_rename_heading": MessageLookupByLibrary.simpleMessage(
          "Renommer le Compte",
        ),
        "manage_deviceDetailsModalDisconnectExistingPassport_content":
            MessageLookupByLibrary.simpleMessage(
          "Dans la version actuelle du logiciel, Envoy ne prend en charge qu’une seule connexion Passport Prime.\nCela changera avec une prochaine mise à jour, mais pour l’instant, vous devez déconnecter votre Passport Prime existant avant d’en configurer un nouveau.",
        ),
        "manage_deviceDetailsModalDisconnectExistingPassport_disconnect":
            MessageLookupByLibrary.simpleMessage("Déconnecter"),
        "manage_deviceDetailsModalDisconnectExistingPassport_header":
            MessageLookupByLibrary.simpleMessage(
                "Désappairer Votre Prime Actuel"),
        "manage_deviceDetailsReconnectQL_reconnect":
            MessageLookupByLibrary.simpleMessage("Reconnecter QuantumLink"),
        "manage_deviceDetailsUnpairedModalWarning_content":
            MessageLookupByLibrary.simpleMessage(
          "La connexion QuantumLink de votre Passport Prime {0} n’est plus disponible. C’est normal si vous avez récemment effacé l’appareil ou désappairé Envoy. Sinon, contactez l’assistance.\nEnvoy va retirer cet appareil de la liste des accessoires Bluetooth de votre téléphone.",
        ),
        "manage_deviceDetailsUnpairedModalWarning_header":
            MessageLookupByLibrary.simpleMessage("QuantumLink Déconnecté"),
        "manage_deviceDetailsUnpairedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime {0} a été désappairé. Envoy va maintenant retirer l’appareil de la liste des accessoires Bluetooth de votre téléphone.",
        ),
        "manage_deviceDetailsUnpairedModal_header":
            MessageLookupByLibrary.simpleMessage("Passport Désappairé"),
        "manage_deviceDetailsUnpaired_pairAgain":
            MessageLookupByLibrary.simpleMessage("Appairer à Nouveau"),
        "manage_device_deletePassportWarning":
            MessageLookupByLibrary.simpleMessage(
          "Voulez-vous vraiment désappairer Passport ?\nCette action supprimera l’appareil d’Envoy, ainsi que tous les comptes associés.",
        ),
        "manage_device_details_QuantumLink":
            MessageLookupByLibrary.simpleMessage(
          "QuantumLink",
        ),
        "manage_device_details_active": MessageLookupByLibrary.simpleMessage(
          "Actif",
        ),
        "manage_device_details_devicePaired":
            MessageLookupByLibrary.simpleMessage(
          "Appairé",
        ),
        "manage_device_details_deviceSerial":
            MessageLookupByLibrary.simpleMessage(
          "N° de série",
        ),
        "manage_device_details_disconnected":
            MessageLookupByLibrary.simpleMessage(
          "Déconnecté",
        ),
        "manage_device_details_heading": MessageLookupByLibrary.simpleMessage(
          "DÉTAILS APPAREIL",
        ),
        "manage_device_details_inactive": MessageLookupByLibrary.simpleMessage(
          "Inactif",
        ),
        "manage_device_details_menu_disconnectDevice":
            MessageLookupByLibrary.simpleMessage("Déconnecter"),
        "manage_device_details_menu_editDevice":
            MessageLookupByLibrary.simpleMessage("Renommer l’Appareil"),
        "manage_device_details_menu_unpairPassport":
            MessageLookupByLibrary.simpleMessage("Désappairer Passport"),
        "manage_device_details_unpaired": MessageLookupByLibrary.simpleMessage(
          "Désappairé",
        ),
        "manage_device_rename_modal_connectionRequired":
            MessageLookupByLibrary.simpleMessage(
          "Connectez-vous à Passport Prime, puis réessayez.",
        ),
        "manage_device_rename_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "Renommer votre Passport",
        ),
        "manualToggleOnSeed_toastHeading_failedText":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegarde impossible. Veuillez réessayer plus tard.",
        ),
        "manual_coin_preselection_dialog_description":
            MessageLookupByLibrary.simpleMessage(
          "Toutes les modifications apportées à la sélection de coins seront annulées. Souhaitez-vous continuer ?",
        ),
        "manual_onboardDisableMB_magicBackupDetected_heading":
            MessageLookupByLibrary.simpleMessage(
                "Portefeuille Existant Détecté"),
        "manual_onboardDisableMB_magicBackupDetected_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy a détecté un portefeuille existant dans votre cloud personnel et va le récupérer maintenant. Pour désactiver les Magic Backups ou supprimer définitivement ce portefeuille, veuillez accéder au menu des sauvegardes.",
        ),
        "manual_setup_change_from_magic_header":
            MessageLookupByLibrary.simpleMessage("Magic Backups désactivées"),
        "manual_setup_change_from_magic_modal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Votre Magic Backup est sur le point d’être définitivement supprimée. Assurez-vous d’avoir sauvegardé votre phrase de récupération en lieu sûr et d’avoir téléchargé votre fichier de sauvegarde Envoy.\n\nCette action supprimera définitivement votre phrase de récupération Envoy de votre compte Apple ou Google, ainsi que vos données Envoy chiffrées des serveurs de Foundation après un délai d’attente de 24 heures.",
        ),
        "manual_setup_change_from_magic_subheaderApple":
            MessageLookupByLibrary.simpleMessage(
          "Les données de votre Magic Backup Envoy ont bien été supprimées de votre compte Apple et des serveurs de Foundation.",
        ),
        "manual_setup_change_from_magic_subheaderGoogle":
            MessageLookupByLibrary.simpleMessage(
          "Les données de votre Magic Backup Envoy ont bien été supprimées de votre compte Google et des serveurs de Foundation.",
        ),
        "manual_setup_create_and_store_backup_CTA":
            MessageLookupByLibrary.simpleMessage("Choisir l’Emplacement"),
        "manual_setup_create_and_store_backup_heading":
            MessageLookupByLibrary.simpleMessage(
                "Enregistrer la Sauvegarde Envoy"),
        "manual_setup_create_and_store_backup_modal_CTA":
            MessageLookupByLibrary.simpleMessage("J’ai compris"),
        "manual_setup_create_and_store_backup_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Votre fichier de sauvegarde Envoy est chiffré avec vos mots de récupération.\n\nSi vous n’y avez plus accès, vous ne pourrez pas récupérer votre sauvegarde.",
        ),
        "manual_setup_create_and_store_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy a généré votre sauvegarde chiffrée. Elle contient des données utiles du portefeuille, comme les étiquettes, les notes, les comptes et les paramètres.\n\nVous pouvez la conserver dans le cloud, sur un autre appareil ou sur un support externe, comme une carte microSD.",
        ),
        "manual_setup_generate_seed_CTA": MessageLookupByLibrary.simpleMessage(
          "Générer la Phrase",
        ),
        "manual_setup_generate_seed_heading":
            MessageLookupByLibrary.simpleMessage(
          "Protégez Votre Phrase",
        ),
        "manual_setup_generate_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Gardez toujours vos mots de récupération secrets. Quiconque y a accès peut dépenser vos bitcoins !",
        ),
        "manual_setup_generate_seed_verify_seed_again_quiz_infotext":
            MessageLookupByLibrary.simpleMessage(
                "Choisir un mot pour continuer"),
        "manual_setup_generate_seed_verify_seed_heading":
            MessageLookupByLibrary.simpleMessage("Vérifions Votre Phrase"),
        "manual_setup_generate_seed_verify_seed_quiz_1_4_heading":
            MessageLookupByLibrary.simpleMessage("Vérifiez Votre Phrase"),
        "manual_setup_generate_seed_verify_seed_quiz_fail_invalid":
            MessageLookupByLibrary.simpleMessage("Saisie Invalide"),
        "manual_setup_generate_seed_verify_seed_quiz_fail_warning_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas pu vérifier votre phrase de récupération. Assurez-vous de l’avoir correctement notée, puis réessayez.",
        ),
        "manual_setup_generate_seed_verify_seed_quiz_question":
            MessageLookupByLibrary.simpleMessage(
          "Quel est votre mot de récupération n°",
        ),
        "manual_setup_generate_seed_verify_seed_quiz_success_correct":
            MessageLookupByLibrary.simpleMessage("Correct"),
        "manual_setup_generate_seed_verify_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy va vous interroger pour vérifier que votre phrase de récupération est bien notée.",
        ),
        "manual_setup_generate_seed_write_words_24_heading":
            MessageLookupByLibrary.simpleMessage("Notez Ces 24 Mots"),
        "manual_setup_generate_seed_write_words_heading":
            MessageLookupByLibrary.simpleMessage("Notez Ces 12 Mots"),
        "manual_setup_generatingSeedLoadingInfo":
            MessageLookupByLibrary.simpleMessage("Création de Phrase"),
        "manual_setup_import_backup_CTA1": MessageLookupByLibrary.simpleMessage(
          "Créer une Sauvegarde Envoy",
        ),
        "manual_setup_import_backup_CTA2": MessageLookupByLibrary.simpleMessage(
          "Importer une Sauvegarde Envoy",
        ),
        "manual_setup_import_backup_fails_modal_heading":
            MessageLookupByLibrary.simpleMessage("Sauvegarde Envoy illisible"),
        "manual_setup_import_backup_fails_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Vérifiez que vous avez sélectionné le bon fichier.",
        ),
        "manual_setup_import_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Souhaitez-vous restaurer un fichier de sauvegarde Envoy existant ?\n\nSinon, Envoy créera un nouveau fichier de sauvegarde chiffré.",
        ),
        "manual_setup_import_seed_12_words_fail_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Cette phrase de récupération semble invalide. Veuillez vérifier les mots saisis, y compris leur ordre, puis réessayer.",
        ),
        "manual_setup_import_seed_12_words_heading":
            MessageLookupByLibrary.simpleMessage("Saisissez Votre Phrase"),
        "manual_setup_import_seed_CTA1": MessageLookupByLibrary.simpleMessage(
          "Importer via code QR",
        ),
        "manual_setup_import_seed_CTA2": MessageLookupByLibrary.simpleMessage(
          "Phrase à 24 Mots",
        ),
        "manual_setup_import_seed_CTA3": MessageLookupByLibrary.simpleMessage(
          "Phrase à 12 Mots",
        ),
        "manual_setup_import_seed_checkbox":
            MessageLookupByLibrary.simpleMessage(
          "My seed has a passphrase",
        ),
        "manual_setup_import_seed_heading":
            MessageLookupByLibrary.simpleMessage(
          "Importez Votre Phrase",
        ),
        "manual_setup_import_seed_passport_warning":
            MessageLookupByLibrary.simpleMessage(
          "N’importez jamais la phrase de récupération de votre Passport dans les écrans suivants.",
        ),
        "manual_setup_import_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Importez ci-dessous une phrase de récupération existante.\n\nVous pourrez ensuite importer un fichier de sauvegarde Envoy.",
        ),
        "manual_setup_importingSeedLoadingInfo":
            MessageLookupByLibrary.simpleMessage("Importation de la Phrase"),
        "manual_setup_magicBackupDetected_heading":
            MessageLookupByLibrary.simpleMessage("Magic Backup Détectée"),
        "manual_setup_magicBackupDetected_ignore":
            MessageLookupByLibrary.simpleMessage("Ignorer"),
        "manual_setup_magicBackupDetected_restore":
            MessageLookupByLibrary.simpleMessage("Restaurer"),
        "manual_setup_magicBackupDetected_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Magic Backup trouvée sur le serveur.  \nLa restaurer ?",
        ),
        "manual_setup_recovery_fail_cta2": MessageLookupByLibrary.simpleMessage(
          "Importer les Mots de Récupération",
        ),
        "manual_setup_recovery_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de scanner le code QR",
        ),
        "manual_setup_recovery_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Réessayez de scanner ou importez manuellement vos mots de récupération.",
        ),
        "manual_setup_recovery_import_backup_modal_fail_connectivity_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Sans fichier de sauvegarde, vos paramètres de portefeuille, comptes supplémentaires, étiquettes et notes ne seront pas restaurés.",
        ),
        "manual_setup_recovery_import_backup_modal_fail_cta1":
            MessageLookupByLibrary.simpleMessage("Re-type Passphrase"),
        "manual_setup_recovery_import_backup_modal_fail_cta2":
            MessageLookupByLibrary.simpleMessage(
                "Choisir une autre Sauvegarde"),
        "manual_setup_recovery_import_backup_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ne peut pas ouvrir cette Sauvegarde Envoy",
        ),
        "manual_setup_recovery_import_backup_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "This could be because you imported a backup file from a different Envoy Wallet, or because your passphrase was entered incorrectly.",
        ),
        "manual_setup_recovery_import_backup_re_enter_passphrase_heading":
            MessageLookupByLibrary.simpleMessage("Re-type Your \nPassphrase"),
        "manual_setup_recovery_import_backup_re_enter_passphrase_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Carefully re-type your passphrase so Envoy can open your Envoy Backup File.",
        ),
        "manual_setup_recovery_passphrase_modal_heading":
            MessageLookupByLibrary.simpleMessage("Enter Your Passphrase"),
        "manual_setup_recovery_passphrase_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "This seed is protected by a passphrase. Enter it below to import your Envoy Wallet.",
        ),
        "manual_setup_recovery_success_heading":
            MessageLookupByLibrary.simpleMessage("Importation de la Phrase"),
        "manual_setup_tutorial_CTA1": MessageLookupByLibrary.simpleMessage(
          "Générer une Phrase",
        ),
        "manual_setup_tutorial_CTA2": MessageLookupByLibrary.simpleMessage(
          "Importer",
        ),
        "manual_setup_tutorial_heading": MessageLookupByLibrary.simpleMessage(
          "Configuration Manuelle",
        ),
        "manual_setup_tutorial_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si vous préférez gérer vos propres mots de récupération, importez ou créez une phrase ci-dessous.\n\nVous serez l’unique responsable de vos sauvegardes. Aucun service cloud ne sera utilisé.",
        ),
        "manual_setup_verify_enterYourPassphrase":
            MessageLookupByLibrary.simpleMessage("Enter Your Passphrase"),
        "manual_setup_verify_seed_12_words_enter_passphrase_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passphrases are case and space sensitive. Enter with care.",
        ),
        "manual_setup_verify_seed_12_words_passphrase_warning_modal_heading_2":
            MessageLookupByLibrary.simpleMessage(
          "[[Passphrases]] are an advanced feature.",
        ),
        "manual_setup_verify_seed_12_words_passphrase_warning_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "If you do not understand the implications of using one, close this box and continue without one.\n\nFoundation has no way to recover a lost or incorrect passphrase.",
        ),
        "manual_setup_verify_seed_12_words_verify_passphrase_modal_heading":
            MessageLookupByLibrary.simpleMessage("Verify Your Passphrase"),
        "manual_setup_verify_seed_12_words_verify_passphrase_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Please carefully re-enter your passphrase.",
        ),
        "manual_toggle_off_disabled_for_manual_seed_configuration":
            MessageLookupByLibrary.simpleMessage(
          "Désactivé pour la Configuration Manuelle",
        ),
        "manual_toggle_off_download_wallet_data":
            MessageLookupByLibrary.simpleMessage(
                "Télécharger la Sauvegarde Envoy"),
        "manual_toggle_off_view_wallet_seed":
            MessageLookupByLibrary.simpleMessage(
          "Voir la Phrase",
        ),
        "manual_toggle_on_seed_backedup_android_stored":
            MessageLookupByLibrary.simpleMessage(
                "Sauvegarde Automatique Android"),
        "manual_toggle_on_seed_backedup_android_wallet_data":
            MessageLookupByLibrary.simpleMessage("Sauvegarde Envoy"),
        "manual_toggle_on_seed_backedup_android_wallet_seed":
            MessageLookupByLibrary.simpleMessage("Phrase"),
        "manual_toggle_on_seed_backedup_iOS_backup_now":
            MessageLookupByLibrary.simpleMessage("Sauvegarder"),
        "manual_toggle_on_seed_backedup_iOS_stored_in_cloud":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegardé dans le Trousseau iCloud",
        ),
        "manual_toggle_on_seed_backedup_iOS_toFoundationServers":
            MessageLookupByLibrary.simpleMessage(
                "sur les serveurs de Foundation"),
        "manual_toggle_on_seed_backingup": MessageLookupByLibrary.simpleMessage(
          "Sauvegarde…",
        ),
        "manual_toggle_on_seed_backup_in_progress_ios_backup_in_progress":
            MessageLookupByLibrary.simpleMessage("Sauvegarde en Cours"),
        "manual_toggle_on_seed_backup_in_progress_toast_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre sauvegarde Envoy est terminée.",
        ),
        "manual_toggle_on_seed_backup_now_modal_heading":
            MessageLookupByLibrary.simpleMessage(
                "Envoi de la Sauvegarde Envoy"),
        "manual_toggle_on_seed_backup_now_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Cette sauvegarde contient les appareils et comptes connectés, les libellés et les paramètres de l’application. Elle ne contient aucune clé privée.\n\nLes sauvegardes Envoy sont chiffrées de bout en bout : Foundation ne peut ni y accéder ni en connaître le contenu.\n\nEnvoy vous préviendra à la fin de l’envoi.",
        ),
        "manual_toggle_on_seed_not_backedup_android_open_settings":
            MessageLookupByLibrary.simpleMessage("Paramètres Android"),
        "manual_toggle_on_seed_not_backedup_pending_android_seed_pending_backup":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegarde Android quotidienne en attente",
        ),
        "manual_toggle_on_seed_not_backedup_pending_iOS_seed_pending_backup":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegarde en attente (Trousseau iCloud)",
        ),
        "manual_toggle_on_seed_uploading_foundation_servers":
            MessageLookupByLibrary.simpleMessage(
          "Envoi aux Serveurs de Foundation",
        ),
        "menu_about": MessageLookupByLibrary.simpleMessage("À propos"),
        "menu_backups": MessageLookupByLibrary.simpleMessage("Sauvegardes"),
        "menu_heading": MessageLookupByLibrary.simpleMessage("ENVOY"),
        "menu_privacy": MessageLookupByLibrary.simpleMessage("Confidentialité"),
        "menu_settings": MessageLookupByLibrary.simpleMessage("Paramètres"),
        "menu_support": MessageLookupByLibrary.simpleMessage("Assistance"),
        "menu_toast_accountAlreadyConnected":
            MessageLookupByLibrary.simpleMessage(
          "Compte déjà connecté.",
        ),
        "menu_toast_couldntDeleteEnvoySeed":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de supprimer la phrase de récupération.",
        ),
        "menu_toast_developerModeEnabled": MessageLookupByLibrary.simpleMessage(
          "Mode Développeur Activé.",
        ),
        "menu_toast_envoySeedDeleted": MessageLookupByLibrary.simpleMessage(
          "Phrase de récupération supprimée.",
        ),
        "menu_toast_logsCopied": MessageLookupByLibrary.simpleMessage(
          "Journaux copiés dans le presse-papiers.",
        ),
        "menu_toast_securityCheckDisabled":
            MessageLookupByLibrary.simpleMessage(
          "Vérification de sécurité désactivée",
        ),
        "menu_toast_unexpectedError": MessageLookupByLibrary.simpleMessage(
          "Une erreur inattendue s’est produite. Veuillez réessayer.",
        ),
        "onboardin_unifiedAccountsModal_content":
            MessageLookupByLibrary.simpleMessage(
          "À partir de la version 2.0.0, tous les types d’adresses sont accessibles depuis une seule carte de compte.\n\nVous pouvez modifier le type d’adresse de réception par défaut dans les Paramètres.",
        ),
        "onboardin_unifiedAccountsModal_tilte":
            MessageLookupByLibrary.simpleMessage("Types d’Adresses Unifiés"),
        "onboarding_advancedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Si vous continuez sans les Magic Backups, vous serez responsable de la conservation de vos mots de récupération et de vos données de sauvegarde.",
        ),
        "onboarding_advancedModal_header": MessageLookupByLibrary.simpleMessage(
          "Vous confirmez ?",
        ),
        "onboarding_advanced_magicBackupSwitchText":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegarde et récupération simples et sûres",
        ),
        "onboarding_advanced_magicBackups":
            MessageLookupByLibrary.simpleMessage(
          "Magic Backups",
        ),
        "onboarding_advanced_magicBackupsContent":
            MessageLookupByLibrary.simpleMessage(
          "Sauvegardes automatiques et chiffrées de vos données, pour une récupération instantanée et sans stress.",
        ),
        "onboarding_advanced_title":
            MessageLookupByLibrary.simpleMessage("Avancé"),
        "onboarding_appclip_header": MessageLookupByLibrary.simpleMessage(
          "Bienvenue sur Passport",
        ),
        "onboarding_appclip_subheaderCore":
            MessageLookupByLibrary.simpleMessage(
          "Installez Envoy pour configurer votre Passport Core.",
        ),
        "onboarding_appclip_subheaderPrime":
            MessageLookupByLibrary.simpleMessage(
          "Installez Envoy pour configurer votre Passport Prime.",
        ),
        "onboarding_bluetoothApproval_content":
            MessageLookupByLibrary.simpleMessage(
          "Approuvez la demande de connexion sur Passport Prime.",
        ),
        "onboarding_bluetoothApproval_dismissOnPassport":
            MessageLookupByLibrary.simpleMessage(
          "Si la demande de connexion est encore sur Passport Prime, fermez-la avant de réessayer.",
        ),
        "onboarding_bluetoothApproval_finishing":
            MessageLookupByLibrary.simpleMessage("Connexion : finalisation…"),
        "onboarding_bluetoothApproval_timeout":
            MessageLookupByLibrary.simpleMessage(
          "La demande de connexion a expiré. Réessayez.",
        ),
        "onboarding_bluetoothDisabled_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime exige le Bluetooth pour sa configuration initiale avec QuantumLink : synchronisation de la date et de l’heure, mises à jour du micrologiciel, vérifications de sécurité, sauvegardes, etc.\n\nVeuillez activer les autorisations Bluetooth dans les paramètres d’Envoy.",
        ),
        "onboarding_bluetoothDisabled_enable":
            MessageLookupByLibrary.simpleMessage(
          "Activer dans les Paramètres",
        ),
        "onboarding_bluetoothDisabled_header":
            MessageLookupByLibrary.simpleMessage(
          "Activer le Bluetooth pour la Connexion QuantumLink",
        ),
        "onboarding_bluetoothIntro_connect":
            MessageLookupByLibrary.simpleMessage(
          "Se Connecter avec QuantumLink",
        ),
        "onboarding_bluetoothIntro_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime utilise un nouveau protocole sécurisé basé sur le Bluetooth pour communiquer en temps réel avec Envoy.\n\nQuantumLink crée un tunnel chiffré de bout en bout entre Passport et Envoy, garantissant ainsi une connexion sécurisée.",
        ),
        "onboarding_bluetoothIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Bluetooth Sécurisé avec\nQuantumLink",
        ),
        "onboarding_connectionChecking_SecurityPassed":
            MessageLookupByLibrary.simpleMessage(
          "Vérification de Sécurité Réussie",
        ),
        "onboarding_connectionChecking_forUpdates":
            MessageLookupByLibrary.simpleMessage("Recherche de Mises à Jour"),
        "onboarding_connectionIntroError2_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy n’a pas pu se connecter aux serveurs de Foundation. Veuillez vérifier votre connexion Internet.",
        ),
        "onboarding_connectionIntroErrorInternet_content":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de communiquer avec le serveur de sécurité. Vérifiez votre connexion Internet, puis réessayez.",
        ),
        "onboarding_connectionIntroErrorInternet_securityCheckIncomplete":
            MessageLookupByLibrary.simpleMessage(
          "Vérification de Sécurité Incomplète",
        ),
        "onboarding_connectionIntroErrorInternet_securityCheckPending":
            MessageLookupByLibrary.simpleMessage(
          "Vérification de Sécurité en Attente",
        ),
        "onboarding_connectionIntroErrorSecurityIncomplete_content":
            MessageLookupByLibrary.simpleMessage(
          "Gardez Passport à proximité, vérifiez votre connexion Internet et assurez-vous que la date et l’heure de votre téléphone sont réglées automatiquement. Réessayez ensuite.",
        ),
        "onboarding_connectionIntroError_content":
            MessageLookupByLibrary.simpleMessage(
          "Cet appareil n’est peut-être pas authentique ou a pu être altéré pendant l’expédition. Contactez l’assistance pour obtenir de l’aide.",
        ),
        "onboarding_connectionIntroError_exitSetup":
            MessageLookupByLibrary.simpleMessage("Quitter la Configuration"),
        "onboarding_connectionIntroError_securityCheckFailed":
            MessageLookupByLibrary.simpleMessage(
          "Vérification de Sécurité Échouée",
        ),
        "onboarding_connectionIntroError_securityCheckPending":
            MessageLookupByLibrary.simpleMessage(
          "Vérification de Sécurité en Attente",
        ),
        "onboarding_connectionIntroWarning_content":
            MessageLookupByLibrary.simpleMessage(
          "Vérifiez que Passport Prime est allumé et près de votre téléphone.",
        ),
        "onboarding_connectionIntroWarning_header":
            MessageLookupByLibrary.simpleMessage("Configuration en Pause"),
        "onboarding_connectionIntro_checkForUpdates":
            MessageLookupByLibrary.simpleMessage("Vérifier les Mises à Jour"),
        "onboarding_connectionIntro_checkingDeviceSecurity":
            MessageLookupByLibrary.simpleMessage("Vérification de Sécurité"),
        "onboarding_connectionIntro_connectedToPrime":
            MessageLookupByLibrary.simpleMessage("Connecté à Passport Prime"),
        "onboarding_connectionIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime Connecté",
        ),
        "onboarding_connectionModalAbort_content":
            MessageLookupByLibrary.simpleMessage(
          "Ne continuez que si vous souhaitez expressément perdre toute votre progression et reprendre la configuration de Passport depuis le début.",
        ),
        "onboarding_connectionModalAbort_header":
            MessageLookupByLibrary.simpleMessage("Quitter l’Installation ?"),
        "onboarding_connectionModalExitOnboarding_content":
            MessageLookupByLibrary.simpleMessage(
          "Cette action supprimera toute votre progression. Vous devrez reprendre la configuration de Passport Prime depuis le début.",
        ),
        "onboarding_connectionModalExitOnboarding_header":
            MessageLookupByLibrary.simpleMessage("Quitter l’Installation ?"),
        "onboarding_connectionNoUpdates_noUpdates":
            MessageLookupByLibrary.simpleMessage("Aucune Nouvelle Mise à Jour"),
        "onboarding_connectionUpdatesAvailable_updatesAvailable":
            MessageLookupByLibrary.simpleMessage("Mise à Jour Disponible"),
        "onboarding_magicUserMobileCreating_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy crée une clé sécurisée destinée à votre portefeuille mobile Bitcoin. Elle sera stockée avec un chiffrement de bout en bout dans votre compte Apple ou Google.",
        ),
        "onboarding_magicUserMobileCreating_header":
            MessageLookupByLibrary.simpleMessage(
          "Création de la Clé de Portefeuille Mobile",
        ),
        "onboarding_magicUserMobileEncrypting_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy chiffre la sauvegarde de votre portefeuille.\n\nCette sauvegarde contient des données utiles : étiquettes, notes, comptes et paramètres.",
        ),
        "onboarding_magicUserMobileEncrypting_header":
            MessageLookupByLibrary.simpleMessage(
                "Chiffrement de la Sauvegarde"),
        "onboarding_magicUserMobileIntro_content1":
            MessageLookupByLibrary.simpleMessage(
          "Également appelé « portefeuille chaud ». Votre téléphone suffit pour autoriser les dépenses depuis ce portefeuille.",
        ),
        "onboarding_magicUserMobileIntro_content2":
            MessageLookupByLibrary.simpleMessage(
          "Votre Clé de Portefeuille Mobile, chiffrée dans l’enclave sécurisée, est sauvegardée sur votre compte Apple ou Google.",
        ),
        "onboarding_magicUserMobileIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Configurer un Portefeuille Mobile avec les Magic Backups",
        ),
        "onboarding_magicUserMobileIntro_learnMoreMagicBackups":
            MessageLookupByLibrary.simpleMessage(
          "En savoir plus sur les Magic Backups",
        ),
        "onboarding_magicUserMobileSuccess_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy est configuré et prêt pour vos bitcoins !",
        ),
        "onboarding_magicUserMobileSuccess_header":
            MessageLookupByLibrary.simpleMessage(
          "Votre Portefeuille Mobile Est Prêt",
        ),
        "onboarding_magicUserMobileUploading_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy transfère la sauvegarde chiffrée de votre portefeuille vers les serveurs de Foundation.\n\nVotre sauvegarde étant chiffrée de bout en bout, Foundation n’y a pas accès et n’en connaît pas le contenu.",
        ),
        "onboarding_magicUserMobileUploading_header":
            MessageLookupByLibrary.simpleMessage("Envoi de Votre Sauvegarde"),
        "onboarding_migrating_xOfYSynced": m12,
        "onboarding_modalBluetoothUnableConnect_content":
            MessageLookupByLibrary.simpleMessage(
          "Vérifiez que le Bluetooth est activé sur Passport et sur votre téléphone, et que les deux appareils sont à proximité l’un de l’autre.",
        ),
        "onboarding_modalBluetoothUnableConnect_header":
            MessageLookupByLibrary.simpleMessage("Connexion Impossible"),
        "onboarding_passpportSelectCamera_sub235VersionAlert":
            MessageLookupByLibrary.simpleMessage(
          "Configurez-vous un Passport Core équipé du micrologiciel v2.3.5 ou d’une version antérieure ?",
        ),
        "onboarding_passpportSelectCamera_tapHere":
            MessageLookupByLibrary.simpleMessage("Appuyer ici"),
        "onboarding_primeIntroError_content":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de se connecter à Internet. Veuillez vérifier votre connexion.",
        ),
        "onboarding_primeIntro_content": MessageLookupByLibrary.simpleMessage(
          "Félicitations, vous venez de franchir la première étape pour sécuriser l’ensemble de votre vie numérique.\n\nLa configuration de votre Passport Prime ne prendra que 5 à 10 minutes. Prenez votre appareil en main et c’est parti !",
        ),
        "onboarding_primeIntro_header": MessageLookupByLibrary.simpleMessage(
          "Configurer Votre Passport Prime",
        ),
        "onboarding_sovereignUserMobileIntro_content1":
            MessageLookupByLibrary.simpleMessage(
          "Également appelé « portefeuille chaud ». Votre téléphone suffit pour autoriser les dépenses depuis ce portefeuille.",
        ),
        "onboarding_sovereignUserMobileIntro_content2":
            MessageLookupByLibrary.simpleMessage(
          "Vos clés Bitcoin seront stockées dans l’enclave sécurisée de votre téléphone. Vous êtes l’unique responsable de la conservation d’une sauvegarde de votre phrase de récupération.",
        ),
        "onboarding_sovereignUserMobileIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Configurer un Portefeuille Mobile",
        ),
        "onboarding_tutorialColdWallet_content":
            MessageLookupByLibrary.simpleMessage(
          "Également appelé « portefeuille froid ». Les dépenses depuis ce portefeuille nécessitent l’autorisation de votre appareil Passport.\n\nLa Clé Maître de votre Passport est toujours gardée en sécurité hors ligne.\n\nUtilisez ce portefeuille pour sécuriser la majeure partie de votre épargne en bitcoins.",
        ),
        "onboarding_tutorialColdWallet_header":
            MessageLookupByLibrary.simpleMessage("Portefeuille Passport"),
        "onboarding_tutorialHotWallet_content":
            MessageLookupByLibrary.simpleMessage(
          "Également appelé « portefeuille chaud ». Votre téléphone suffit pour autoriser les dépenses depuis ce portefeuille.\n\nVotre Portefeuille Mobile étant connecté à Internet, utilisez-le pour conserver de petites quantités de bitcoins destinées à des transactions fréquentes.",
        ),
        "onboarding_tutorialHotWallet_header":
            MessageLookupByLibrary.simpleMessage(
          "Portefeuille Mobile",
        ),
        "onboarding_welcome_content": MessageLookupByLibrary.simpleMessage(
          "Reprenez votre souveraineté avec Envoy, un portefeuille Bitcoin simple doté de puissantes fonctionnalités de gestion de comptes et de confidentialité.",
        ),
        "onboarding_welcome_createMobileWallet":
            MessageLookupByLibrary.simpleMessage(
                "Créer un\nPortefeuille Mobile"),
        "onboarding_welcome_header": MessageLookupByLibrary.simpleMessage(
          "Bienvenue dans Envoy",
        ),
        "onboarding_welcome_setUpPassport":
            MessageLookupByLibrary.simpleMessage(
          "Configurer un\nAppareil Passport",
        ),
        "pair_existing_device_intro_heading":
            MessageLookupByLibrary.simpleMessage(
          "Connecter Passport\nà Envoy",
        ),
        "pair_existing_device_intro_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Sur Passport, sélectionnez Manage Account > Connect Wallet > Envoy.",
        ),
        "pair_new_device_QR_code_heading": MessageLookupByLibrary.simpleMessage(
          "Scannez ce code QR avec Passport pour valider",
        ),
        "pair_new_device_QR_code_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Il s’agit d’une adresse Bitcoin appartenant à votre Passport.",
        ),
        "pair_new_device_address_cta2": MessageLookupByLibrary.simpleMessage(
          "Contacter l’Assistance",
        ),
        "pair_new_device_address_heading": MessageLookupByLibrary.simpleMessage(
          "Adresse validée ?",
        ),
        "pair_new_device_address_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si Passport affiche un message de réussite, la configuration est terminée.\n\nSi Passport n’a pas pu vérifier l’adresse, veuillez réessayer ou contacter l’assistance.",
        ),
        "pair_new_device_intro_connect_envoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Cette étape permet à Envoy de générer des adresses de réception pour Passport et de proposer des dépenses que Passport doit autoriser.",
        ),
        "pair_new_device_scan_heading": MessageLookupByLibrary.simpleMessage(
          "Scannez le code QR généré par Passport",
        ),
        "pair_new_device_scan_subheading": MessageLookupByLibrary.simpleMessage(
          "Le code QR contient les informations permettant à Envoy d’interagir en toute sécurité avec Passport.",
        ),
        "pair_new_device_success_cta1": MessageLookupByLibrary.simpleMessage(
          "Valider l’adresse de réception",
        ),
        "pair_new_device_success_cta2": MessageLookupByLibrary.simpleMessage(
          "Continuer vers l’écran d’accueil",
        ),
        "pair_new_device_success_heading": MessageLookupByLibrary.simpleMessage(
          "Connexion réussie",
        ),
        "pair_new_device_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy est désormais connecté à votre Passport.",
        ),
        "passport_welcome_screen_cta1": MessageLookupByLibrary.simpleMessage(
          "Configurer un nouveau Passport",
        ),
        "passport_welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "Connecter un Passport existant",
        ),
        "passport_welcome_screen_cta3": MessageLookupByLibrary.simpleMessage(
          "Je n’ai pas de Passport. [[En savoir plus.]]",
        ),
        "passport_welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Bienvenue sur Passport",
        ),
        "passport_welcome_screen_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy : configuration sécurisée de Passport, mises à jour simples du micrologiciel et portefeuille Bitcoin zen.",
        ),
        "prime_info_color": m13,
        "prime_info_firmware": m14,
        "prime_info_serialNumber": m15,
        "privacySetting_nodeConnected": MessageLookupByLibrary.simpleMessage(
          "Nœud Connecté",
        ),
        "privacy_applicationLock_title": MessageLookupByLibrary.simpleMessage(
          "Verrouillage de l’app",
        ),
        "privacy_applicationLock_unlock": MessageLookupByLibrary.simpleMessage(
          "Déverrouiller par biométrie ou PIN",
        ),
        "privacy_blockExplorer_couldNotReachBlockExplorer":
            MessageLookupByLibrary.simpleMessage(
          "Explorateur de blocs inaccessible",
        ),
        "privacy_blockExplorer_success": MessageLookupByLibrary.simpleMessage(
          "Connexion à l’explorateur de blocs réussie",
        ),
        "privacy_blockExplorer_urlError": MessageLookupByLibrary.simpleMessage(
          "Préfixe http:// ou https:// manquant dans l’URL",
        ),
        "privacy_explorer_configure": MessageLookupByLibrary.simpleMessage(
          "Améliorez votre confidentialité en vous connectant à votre propre explorateur de blocs. Appuyez sur « En savoir plus » ci-dessus.",
        ),
        "privacy_explorer_explorerAddress":
            MessageLookupByLibrary.simpleMessage(
          "Adresse de l’explorateur",
        ),
        "privacy_explorer_explorerType_personal":
            MessageLookupByLibrary.simpleMessage(
                "Explorateur de Blocs Personnel"),
        "privacy_explorer_title": MessageLookupByLibrary.simpleMessage(
          "Explorateur de Blocs",
        ),
        "privacy_invalidCertificateModal_connectAnyway":
            MessageLookupByLibrary.simpleMessage("Connecter Quand Même"),
        "privacy_invalidCertificateModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Ce nœud possède un certificat invalide ou autosigné. Votre connexion pourrait ne pas être sécurisée.\nSouhaitez-vous vous connecter quand même ?",
        ),
        "privacy_invalidCertificateModal_header":
            MessageLookupByLibrary.simpleMessage("Certificat Invalide"),
        "privacy_node_configure": MessageLookupByLibrary.simpleMessage(
          "Améliorez votre confidentialité en utilisant votre propre nœud. Appuyez sur « En savoir plus » ci-dessus. ",
        ),
        "privacy_node_configure_blockHeight":
            MessageLookupByLibrary.simpleMessage(
          "N° de bloc :",
        ),
        "privacy_node_configure_connectedToEsplora":
            MessageLookupByLibrary.simpleMessage("Connecté au serveur Esplora"),
        "privacy_node_configure_noConnectionEsplora":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de se connecter au serveur Esplora.",
        ),
        "privacy_node_connectedTo": MessageLookupByLibrary.simpleMessage(
          "Connecté à",
        ),
        "privacy_node_connection_couldNotReach":
            MessageLookupByLibrary.simpleMessage("Nœud inaccessible."),
        "privacy_node_connection_localAddress_warning":
            MessageLookupByLibrary.simpleMessage(
          "Même avec l’option « Vie Privée Renforcée » activée, Envoy ne peut pas empêcher les interférences d’appareils compromis sur votre réseau local.",
        ),
        "privacy_node_nodeAddress": MessageLookupByLibrary.simpleMessage(
          "Saisissez l’adresse de votre nœud",
        ),
        "privacy_node_nodeType_foundation":
            MessageLookupByLibrary.simpleMessage(
          "Foundation (par Défaut)",
        ),
        "privacy_node_nodeType_personal": MessageLookupByLibrary.simpleMessage(
          "Nœud Personnel",
        ),
        "privacy_node_nodeType_publicServers":
            MessageLookupByLibrary.simpleMessage(
          "Serveurs publics",
        ),
        "privacy_node_title": MessageLookupByLibrary.simpleMessage("Nœud"),
        "privacy_privacyMode_betterPerformance":
            MessageLookupByLibrary.simpleMessage("Meilleure\nPerformance"),
        "privacy_privacyMode_improvedPrivacy":
            MessageLookupByLibrary.simpleMessage(
          "Vie Privée\nRenforcée",
        ),
        "privacy_privacyMode_title": MessageLookupByLibrary.simpleMessage(
          "Mode confidentialité",
        ),
        "privacy_privacyMode_torSuggestionOff":
            MessageLookupByLibrary.simpleMessage(
          "La connexion d’Envoy sera fiable avec Tor [[DÉSACTIVÉ]]. Recommandé pour les nouveaux utilisateurs.",
        ),
        "privacy_privacyMode_torSuggestionOn":
            MessageLookupByLibrary.simpleMessage(
          "Tor sera [[ACTIVÉ]] pour une meilleure confidentialité. La connexion d’Envoy pourrait être moins fiable.",
        ),
        "privacy_setting_add_node_modal_heading":
            MessageLookupByLibrary.simpleMessage("Ajout Nœud"),
        "privacy_setting_clearnet_node_edit_note":
            MessageLookupByLibrary.simpleMessage("Modifier"),
        "privacy_setting_clearnet_node_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Votre nœud est connecté via Clearnet.",
        ),
        "privacy_setting_connecting_node_fails_modal_failed":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de connecter votre nœud",
        ),
        "privacy_setting_connecting_node_modal_cta":
            MessageLookupByLibrary.simpleMessage("Connecter"),
        "privacy_setting_connecting_node_modal_loading":
            MessageLookupByLibrary.simpleMessage("Connexion de Votre Nœud"),
        "privacy_setting_onion_node_sbheading":
            MessageLookupByLibrary.simpleMessage(
          "Votre nœud est connecté via Tor.",
        ),
        "privacy_setting_perfomance_heading":
            MessageLookupByLibrary.simpleMessage(
          "Choix de Confidentialité",
        ),
        "privacy_setting_perfomance_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Comment souhaitez-vous qu’Envoy se connecte à Internet ?",
        ),
        "qrTooBig_warning_subheading": MessageLookupByLibrary.simpleMessage(
          "Le code QR scanné contient une grande quantité de données et pourrait rendre Envoy instable. Souhaitez-vous vraiment continuer ?",
        ),
        "ramp_note": MessageLookupByLibrary.simpleMessage("Achat Ramp"),
        "ramp_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Achat Ramp en Attente",
        ),
        "receive_QR_code_receive_QR_code_taproot_on_taproot_toggle":
            MessageLookupByLibrary.simpleMessage("Utiliser l’Adresse Taproot"),
        "receive_mobileWallet_multiplePassportContent":
            MessageLookupByLibrary.simpleMessage(
          "Les fonds envoyés à cette adresse peuvent être dépensés avec votre téléphone uniquement. Pour sécuriser vos fonds hors ligne, choisissez un compte Passport [[ici]].",
        ),
        "receive_mobileWallet_singlePassportContent":
            MessageLookupByLibrary.simpleMessage(
          "Les fonds envoyés à cette adresse peuvent être dépensés avec votre téléphone uniquement. Pour sécuriser vos fonds hors ligne avec Passport, [[appuyez ici]].",
        ),
        "receive_qr_code_heading":
            MessageLookupByLibrary.simpleMessage("RECEVOIR"),
        "receive_qr_copy": MessageLookupByLibrary.simpleMessage("Copier"),
        "receive_qr_rescanAccount": MessageLookupByLibrary.simpleMessage(
          "Réanalyser le Compte",
        ),
        "receive_qr_share": MessageLookupByLibrary.simpleMessage("Partager"),
        "receive_qr_signMessage": MessageLookupByLibrary.simpleMessage(
          "Signer un Message",
        ),
        "receive_toast_addressCopied": MessageLookupByLibrary.simpleMessage(
          "Adresse copiée dans le presse-papiers.",
        ),
        "receive_tx_list_awaitingConfirmation":
            MessageLookupByLibrary.simpleMessage("En attente de confirmation"),
        "receive_tx_list_change":
            MessageLookupByLibrary.simpleMessage("Monnaie"),
        "receive_tx_list_receive":
            MessageLookupByLibrary.simpleMessage("Recevez"),
        "receive_tx_list_scan": MessageLookupByLibrary.simpleMessage("Scanner"),
        "receive_tx_list_send": MessageLookupByLibrary.simpleMessage("Envoyer"),
        "receive_tx_list_transfer": MessageLookupByLibrary.simpleMessage(
          "Transfert",
        ),
        "receive_verifyModalCore_content": m16,
        "receive_verifyModalPrime_content": m17,
        "recovery_scenario_Android_instruction1":
            MessageLookupByLibrary.simpleMessage(
          "Connectez-vous à Google et restaurez votre sauvegarde",
        ),
        "recovery_scenario_heading": MessageLookupByLibrary.simpleMessage(
          "Comment Récupérer ?",
        ),
        "recovery_scenario_instruction2": MessageLookupByLibrary.simpleMessage(
          "Installez Envoy et appuyez sur « Configurer Envoy »",
        ),
        "recovery_scenario_ios_instruction1":
            MessageLookupByLibrary.simpleMessage(
          "Connectez-vous à iCloud et restaurez votre sauvegarde",
        ),
        "recovery_scenario_ios_instruction3":
            MessageLookupByLibrary.simpleMessage(
          "Envoy restaurera alors automatiquement votre Magic Backup",
        ),
        "recovery_scenario_subheading": MessageLookupByLibrary.simpleMessage(
          "Pour récupérer votre portefeuille Envoy, suivez ces instructions simples.",
        ),
        "replaceByFee_boost_chosenFeeAddCoinsWarning":
            MessageLookupByLibrary.simpleMessage(
          "Les frais choisis ne peuvent être atteints qu’en ajoutant des coins supplémentaires. Envoy le fait automatiquement et n’inclura jamais de coins verrouillés. ",
        ),
        "replaceByFee_boost_confirm_heading":
            MessageLookupByLibrary.simpleMessage(
          "Accélération en cours",
        ),
        "replaceByFee_boost_fail_header": MessageLookupByLibrary.simpleMessage(
          "Impossible d’accélérer votre transaction",
        ),
        "replaceByFee_boost_reviewCoinSelection":
            MessageLookupByLibrary.simpleMessage("Vérifier les Coins Choisis"),
        "replaceByFee_boost_success_header":
            MessageLookupByLibrary.simpleMessage(
          "Votre transaction a été accélérée",
        ),
        "replaceByFee_boost_tx_boostFee": MessageLookupByLibrary.simpleMessage(
          "Frais de Boost",
        ),
        "replaceByFee_boost_tx_heading": MessageLookupByLibrary.simpleMessage(
          "Votre transaction est prête\nà être accélérée",
        ),
        "replaceByFee_cancelAmountNone_None":
            MessageLookupByLibrary.simpleMessage(
          "Aucun",
        ),
        "replaceByFee_cancelAmountNone_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "En raison des frais de réseau liés à l’annulation, aucun fonds ne sera renvoyé vers votre portefeuille.\n\nSouhaitez-vous vraiment annuler ?",
        ),
        "replaceByFee_cancel_confirm_heading":
            MessageLookupByLibrary.simpleMessage(
          "Annulation de la transaction",
        ),
        "replaceByFee_cancel_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre transaction n’a pas pu être annulée",
        ),
        "replaceByFee_cancel_overlay_modal_cancelationFees":
            MessageLookupByLibrary.simpleMessage("Frais d’Annulation"),
        "replaceByFee_cancel_overlay_modal_proceedWithCancelation":
            MessageLookupByLibrary.simpleMessage("Procéder à l’Annulation"),
        "replaceByFee_cancel_overlay_modal_receivingAmount":
            MessageLookupByLibrary.simpleMessage("Montant à Recevoir"),
        "replaceByFee_cancel_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Remplacez la transaction non confirmée par une transaction aux frais plus élevés qui renvoie les fonds vers votre portefeuille.",
        ),
        "replaceByFee_cancel_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre transaction a été annulée",
        ),
        "replaceByFee_cancel_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Il s’agit d’une tentative d’annulation. Il existe une faible probabilité que votre transaction initiale soit confirmée avant cette tentative.",
        ),
        "replaceByFee_coindetails_overlayNotice":
            MessageLookupByLibrary.simpleMessage(
          "Les fonctions « Boost » et « Annuler » seront disponibles une fois la diffusion de la transaction terminée.",
        ),
        "replaceByFee_coindetails_overlay_boost":
            MessageLookupByLibrary.simpleMessage("Boost"),
        "replaceByFee_coindetails_overlay_modal_heading":
            MessageLookupByLibrary.simpleMessage("Accélérer la Transaction"),
        "replaceByFee_coindetails_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Augmentez les frais de votre transaction pour accélérer sa confirmation.",
        ),
        "replaceByFee_edit_transaction_requiredAmount":
            MessageLookupByLibrary.simpleMessage("Requis pour Accélérer"),
        "replaceByFee_modal_deletedInactiveTX_ramp_heading":
            MessageLookupByLibrary.simpleMessage("Transactions Supprimées"),
        "replaceByFee_modal_deletedInactiveTX_ramp_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les achats incomplets associés aux ID Ramp suivants ont été supprimés de l’activité après 5 jours.",
        ),
        "replaceByFee_modal_deletedInactiveTX_stripe_heading":
            MessageLookupByLibrary.simpleMessage("Transactions Supprimées"),
        "replaceByFee_modal_deletedInactiveTX_stripe_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les achats incomplets associés aux ID Stripe suivants ont été retirés de l’activité après 5 jours.",
        ),
        "replaceByFee_newFee_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "Nouveaux Frais de Réseau",
        ),
        "replaceByFee_newFee_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour accélérer votre transaction initiale, vous allez payer de nouveaux frais de :",
        ),
        "replaceByFee_newFee_modal_subheading_replacing":
            MessageLookupByLibrary.simpleMessage(
          "Cela remplacera les frais initiaux de :",
        ),
        "replaceByFee_ramp_incompleteTransactionAutodeleteWarning":
            MessageLookupByLibrary.simpleMessage(
          "Les achats incomplets seront automatiquement supprimés après 5 jours",
        ),
        "replaceByFee_toastCoinSelection_failed":
            MessageLookupByLibrary.simpleMessage(
          "Sélection de coins impossible à appliquer.",
        ),
        "replaceByFee_toastError_TxConfirmed":
            MessageLookupByLibrary.simpleMessage(
          "Erreur : Transaction Confirmée.",
        ),
        "replaceByFee_warning_extraUTXO_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour appliquer les frais choisis, il faut ajouter d’autres coins. Envoy le fait automatiquement et n’inclura jamais de coins verrouillés.\n\nVous pourrez vérifier ou modifier cette sélection à l’écran suivant.",
        ),
        "rescanAccount_pullToSync_pullToSync":
            MessageLookupByLibrary.simpleMessage(
          "Tirer pour synchroniser",
        ),
        "rescanAccount_rescanning_rescanningAccount":
            MessageLookupByLibrary.simpleMessage(
          "Nouvelle analyse du compte. Ne fermez pas Envoy.",
        ),
        "rescanAccount_sizeModal_1000Addresses":
            MessageLookupByLibrary.simpleMessage("1000 Adresses (~10 min)"),
        "rescanAccount_sizeModal_300Addresses":
            MessageLookupByLibrary.simpleMessage("300 Adresses (~3 min)"),
        "rescanAccount_sizeModal_500Addresses":
            MessageLookupByLibrary.simpleMessage("500 Adresses (~5 min)"),
        "rescanAccount_sizeModal_content": MessageLookupByLibrary.simpleMessage(
          "100 adresses ont déjà été analysées. Si des fonds sont manquants, essayez une valeur d’analyse plus élevée.",
        ),
        "rescanAccount_sizeModal_header": MessageLookupByLibrary.simpleMessage(
          "Réanalyser le Compte",
        ),
        "rescanAccount_toast_rescanningFailed": m18,
        "rescanAccount_toast_rescanningStarted":
            MessageLookupByLibrary.simpleMessage(
          "Nouvelle analyse lancée. Veuillez ne pas fermer Envoy.",
        ),
        "rescanAccount_toast_rescanningSuccessful": m19,
        "scanner_toast_failedConnectPrime":
            MessageLookupByLibrary.simpleMessage(
          "Échec de la connexion à Passport Prime. Réessayez et contactez l’assistance si le problème persiste.",
        ),
        "scanner_toast_notValidQr": MessageLookupByLibrary.simpleMessage(
          "Code QR invalide.",
        ),
        "scv_cameraModalUnexpectedQrFormat_content":
            MessageLookupByLibrary.simpleMessage(
          "Assurez-vous de scanner un code QR de vérification de sécurité provenant de Passport.",
        ),
        "scv_cameraModalUnexpectedQrFormat_header":
            MessageLookupByLibrary.simpleMessage("Format de Code QR Inattendu"),
        "scv_checkingDeviceSecurity": MessageLookupByLibrary.simpleMessage(
          "Vérification de la Sécurité de l’Appareil",
        ),
        "send_QrReview_viewDetails": MessageLookupByLibrary.simpleMessage(
          "Voir les Détails",
        ),
        "send_QrScan_saveToFile": MessageLookupByLibrary.simpleMessage(
          "Enregistrer",
        ),
        "send_build_amount": MessageLookupByLibrary.simpleMessage("Montant"),
        "send_build_header": MessageLookupByLibrary.simpleMessage(
          "Vérifier la Transaction",
        ),
        "send_build_subheader": MessageLookupByLibrary.simpleMessage(
          "Vérifiez que les détails de la transaction sont corrects avant de continuer.",
        ),
        "send_build_viewEditDetails": MessageLookupByLibrary.simpleMessage(
          "Voir et Modifier les Détails",
        ),
        "send_editTxDetailsSubsatModal_activate":
            MessageLookupByLibrary.simpleMessage("Activer"),
        "send_editTxDetailsSubsatModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Vérifiez que le nœud connecté prend en charge des taux de frais inférieurs à 1 sat/vb avant de continuer.",
        ),
        "send_editTxDetailsSubsatModal_header":
            MessageLookupByLibrary.simpleMessage("Taux de Frais sous 1 sat/vb"),
        "send_editTxDetails_addNoteExample":
            MessageLookupByLibrary.simpleMessage(
          "Ex. : achat de Bitcoin en P2P",
        ),
        "send_editTxDetails_applyChangeTag":
            MessageLookupByLibrary.simpleMessage(
          "Étiqueter la Monnaie Rendue",
        ),
        "send_editTxDetails_applyChanges": MessageLookupByLibrary.simpleMessage(
          "Appliquer",
        ),
        "send_editTxDetails_changeAddress":
            MessageLookupByLibrary.simpleMessage(
          "Adresse de Monnaie Rendue",
        ),
        "send_editTxDetails_changeAmount": MessageLookupByLibrary.simpleMessage(
          "Monnaie Rendue",
        ),
        "send_editTxDetails_feeNoEstimatePossible":
            MessageLookupByLibrary.simpleMessage("Aucune estimation possible"),
        "send_editTxDetails_spendingFromAccount":
            MessageLookupByLibrary.simpleMessage("Dépense Depuis le Compte"),
        "send_editTxDetails_spentFrom": MessageLookupByLibrary.simpleMessage(
          "Dépensé depuis",
        ),
        "send_editTxDetails_tagDetails": MessageLookupByLibrary.simpleMessage(
          "Détails d’Étiquette",
        ),
        "send_keyboard_address_confirm": MessageLookupByLibrary.simpleMessage(
          "Confirmer",
        ),
        "send_keyboard_address_loading": MessageLookupByLibrary.simpleMessage(
          "En cours…",
        ),
        "send_keyboard_amount_enter_valid_address":
            MessageLookupByLibrary.simpleMessage("Adresse valide requise"),
        "send_keyboard_amount_insufficient_funds_info":
            MessageLookupByLibrary.simpleMessage("Fonds Insuffisants"),
        "send_keyboard_amount_too_low_info":
            MessageLookupByLibrary.simpleMessage(
          "Montant trop faible",
        ),
        "send_keyboard_enterAddress": MessageLookupByLibrary.simpleMessage(
          "Saisir une adresse",
        ),
        "send_keyboard_send_max": MessageLookupByLibrary.simpleMessage(
          "Tout Envoyer",
        ),
        "send_keyboard_to": MessageLookupByLibrary.simpleMessage("À :"),
        "send_qrReviewModalCantReadSignedMessage_header":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de lire le message signé",
        ),
        "send_qrReviewModalCantReadSignedTx_header":
            MessageLookupByLibrary.simpleMessage(
          "Impossible de lire la transaction signée",
        ),
        "send_qrReview_scanSignedTransaction":
            MessageLookupByLibrary.simpleMessage(
          "Scanner la transaction signée",
        ),
        "send_qrReview_viewDetails": MessageLookupByLibrary.simpleMessage(
          "Voir les Détails",
        ),
        "send_qrScan_header": MessageLookupByLibrary.simpleMessage(
          "Scannez ce code QR avec Passport",
        ),
        "send_qrScan_scanQrWithPassportFirst":
            MessageLookupByLibrary.simpleMessage(
          "Scannez d’abord le code QR avec Passport",
        ),
        "send_qrScan_subheader": MessageLookupByLibrary.simpleMessage(
          "Il contient la transaction que vous devez signer sur votre Passport.",
        ),
        "send_qrScan_verifyOnPassport": MessageLookupByLibrary.simpleMessage(
          "Vérifier sur Passport",
        ),
        "send_qrSend_header": MessageLookupByLibrary.simpleMessage(
          "Transaction prête à être envoyée",
        ),
        "send_qrSend_subheader": MessageLookupByLibrary.simpleMessage(
          "Envoy enverra la transaction au réseau Bitcoin.",
        ),
        "send_qr_code_card_heading": MessageLookupByLibrary.simpleMessage(
          "Scannez le code QR avec votre Passport",
        ),
        "send_qr_code_card_subheading": MessageLookupByLibrary.simpleMessage(
          "Il contient la transaction que votre Passport doit signer.",
        ),
        "send_qr_code_subheading": MessageLookupByLibrary.simpleMessage(
          "Vous pouvez maintenant scanner le code QR affiché sur votre Passport avec votre téléphone.",
        ),
        "send_quantumBuildOutOfRange_makeSureInRangeUnlocked":
            MessageLookupByLibrary.simpleMessage(
          "Pour continuer, vérifiez que votre Passport Prime est allumé, à portée et déverrouillé.",
        ),
        "send_quantumBuildOutOfRange_waitingForPassport":
            MessageLookupByLibrary.simpleMessage("En Attente de Passport"),
        "send_quantumBuild_signWithPassport":
            MessageLookupByLibrary.simpleMessage(
          "Signer avec Passport",
        ),
        "send_quantumReview_connectedToPassport":
            MessageLookupByLibrary.simpleMessage("Connecté à Passport"),
        "send_quantumReview_transactionTransferred":
            MessageLookupByLibrary.simpleMessage("Transaction Transférée"),
        "send_quantumReview_transferringTransaction":
            MessageLookupByLibrary.simpleMessage(
                "Transfert de la Transaction "),
        "send_quantumReview_waitForSigning":
            MessageLookupByLibrary.simpleMessage(
          "Attendre la Signature ",
        ),
        "send_quantumReview_waitingForSigning":
            MessageLookupByLibrary.simpleMessage("En Attente de Signature "),
        "send_quantumSend_transactionready":
            MessageLookupByLibrary.simpleMessage(
          "Transaction prête",
        ),
        "send_reviewScreen_sendMaxWarning":
            MessageLookupByLibrary.simpleMessage(
          "Envoi du maximum – les frais sont déduits du montant envoyé.",
        ),
        "send_review_header": MessageLookupByLibrary.simpleMessage(
          "Vérifiez la Transaction",
        ),
        "send_review_subheader": MessageLookupByLibrary.simpleMessage(
          "Vérifiez que ces détails correspondent à ceux affichés sur votre Passport.",
        ),
        "settings_advanced": MessageLookupByLibrary.simpleMessage("Avancé"),
        "settings_advancedModalReceiveSegwit_content":
            MessageLookupByLibrary.simpleMessage(
          "Si cette option est désactivée, des adresses Native Segwit seront générées lorsque vous appuierez sur « Recevoir ». Il s’agit du type d’adresse utilisé par défaut par la plupart des portefeuilles Bitcoin.",
        ),
        "settings_advancedModalReceiveSegwit_title":
            MessageLookupByLibrary.simpleMessage("Recevoir en Segwit"),
        "settings_advancedModalReceiveTaproot_content":
            MessageLookupByLibrary.simpleMessage(
          "Si cette option est activée, des adresses Taproot seront générées lorsque vous appuierez sur « Recevoir ». Avant de continuer, assurez-vous que les entités qui vous envoient des bitcoins sont compatibles avec Taproot.",
        ),
        "settings_advancedModalReceiveTaproot_title":
            MessageLookupByLibrary.simpleMessage("Recevoir en Taproot"),
        "settings_advanced_enableBuyRamp": MessageLookupByLibrary.simpleMessage(
          "Acheter dans Envoy",
        ),
        "settings_advanced_enabled_signet_modal_link":
            MessageLookupByLibrary.simpleMessage(
          "En savoir plus sur Signet [[ici]].",
        ),
        "settings_advanced_enabled_signet_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "L’activation de Signet ajoute une version Signet de votre portefeuille Envoy. Utilisée surtout par les développeurs et testeurs, elle n’a aucune valeur.",
        ),
        "settings_advanced_enabled_testnet_modal_link":
            MessageLookupByLibrary.simpleMessage(
          "Découvrez comment faire [[ici]].",
        ),
        "settings_advanced_enabled_testnet_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "L’activation de Testnet ajoute une version Testnet4 de votre portefeuille Envoy et permet de connecter les comptes Testnet de votre Passport.",
        ),
        "settings_advanced_receiveToTaproot":
            MessageLookupByLibrary.simpleMessage(
          "Recevoir en Taproot",
        ),
        "settings_advanced_resetWarnings": MessageLookupByLibrary.simpleMessage(
          "Réinitialiser les Alertes",
        ),
        "settings_advanced_signet":
            MessageLookupByLibrary.simpleMessage("Signet"),
        "settings_advanced_taproot": MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "settings_advanced_taproot_modal_cta1":
            MessageLookupByLibrary.simpleMessage("Activer"),
        "settings_advanced_taproot_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Fonction avancée, Taproot est encore peu pris en charge par les portefeuilles.\n\nProcédez avec prudence.",
        ),
        "settings_advanced_testnet": MessageLookupByLibrary.simpleMessage(
          "Testnet",
        ),
        "settings_amount": MessageLookupByLibrary.simpleMessage(
          "Afficher le Montant en Sats",
        ),
        "settings_currency": MessageLookupByLibrary.simpleMessage("Devise"),
        "settings_show_fiat": MessageLookupByLibrary.simpleMessage(
          "Afficher les Valeurs Fiat",
        ),
        "settings_viewEnvoyLogs": MessageLookupByLibrary.simpleMessage(
          "Voir les Journaux Envoy",
        ),
        "signMessage_mainSignedQr_scanQr": MessageLookupByLibrary.simpleMessage(
          "Scannez le code QR",
        ),
        "signMessage_mainSignedQr_scanQrSubheader":
            MessageLookupByLibrary.simpleMessage(
                "Il contient le message signé."),
        "signMessage_mainSigned_copySignature":
            MessageLookupByLibrary.simpleMessage("Copier la Signature"),
        "signMessage_mainSigned_header": MessageLookupByLibrary.simpleMessage(
          "Message Signé",
        ),
        "signMessage_mainSigned_saveSignatureToFile":
            MessageLookupByLibrary.simpleMessage("Enregistrer la Signature"),
        "signMessage_mainSigned_signatureInvalid":
            MessageLookupByLibrary.simpleMessage("Signature invalide"),
        "signMessage_mainSigned_signatureValid":
            MessageLookupByLibrary.simpleMessage("Signature valide"),
        "signMessage_main_addressDoesNotBelong":
            MessageLookupByLibrary.simpleMessage(
          "Cette adresse n’appartient pas à ce compte.\nVeuillez saisir une autre adresse.",
        ),
        "signMessage_main_enterPasteMessage":
            MessageLookupByLibrary.simpleMessage(
          "Saisissez ou collez le message",
        ),
        "signMessage_main_messageHeader": MessageLookupByLibrary.simpleMessage(
          "Message",
        ),
        "signMessage_main_signatureHeader":
            MessageLookupByLibrary.simpleMessage(
          "Signature",
        ),
        "signMessage_qrCamera_importFromFile":
            MessageLookupByLibrary.simpleMessage(
          "Importer un Fichier",
        ),
        "signMessage_qr_header": MessageLookupByLibrary.simpleMessage(
          "Scannez le QR avec Passport",
        ),
        "signMessage_qr_importSignature": MessageLookupByLibrary.simpleMessage(
          "Importer la Signature",
        ),
        "signMessage_qr_saveToFile": MessageLookupByLibrary.simpleMessage(
          "Enregistrer",
        ),
        "signMessage_qr_scannedSignedByPassport":
            MessageLookupByLibrary.simpleMessage(
                "Scanné et signé par Passport"),
        "signMessage_qr_subheader": MessageLookupByLibrary.simpleMessage(
          "Il contient le message que votre Passport doit signer.",
        ),
        "stalls_before_sending_tx_add_note_modal_cta2":
            MessageLookupByLibrary.simpleMessage("Non merci"),
        "stalls_before_sending_tx_add_note_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les notes de transaction sont utiles pour vos futures dépenses.",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre transaction n’a pas pu être envoyée",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Veuillez vérifier votre connexion et réessayer",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_fail_subsat_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Veuillez vérifier que le nœud connecté peut diffuser des transactions avec un taux de frais inférieur à 1 sat/vB.",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Votre transaction a été envoyée avec succès",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Consultez les détails en appuyant sur la transaction depuis l’écran des détails du compte.",
        ),
        "stalls_before_sending_tx_scanning_heading":
            MessageLookupByLibrary.simpleMessage("Envoi de la transaction"),
        "stalls_before_sending_tx_scanning_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Cela peut prendre quelques secondes",
        ),
        "stripe_note": MessageLookupByLibrary.simpleMessage("Achat Stripe"),
        "stripe_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Achat Stripe en Attente",
        ),
        "tagDetails_EditTagName": MessageLookupByLibrary.simpleMessage(
          "Modifier le Nom",
        ),
        "tagSelection_example1":
            MessageLookupByLibrary.simpleMessage("Dépenses"),
        "tagSelection_example2":
            MessageLookupByLibrary.simpleMessage("Personnel"),
        "tagSelection_example3":
            MessageLookupByLibrary.simpleMessage("Épargne"),
        "tagSelection_example4": MessageLookupByLibrary.simpleMessage("Dons"),
        "tagSelection_example5":
            MessageLookupByLibrary.simpleMessage("Voyages"),
        "tagged_coin_details_inputs_fails_cta2":
            MessageLookupByLibrary.simpleMessage("Annuler les Modifications"),
        "tagged_coin_details_menu_cta1": MessageLookupByLibrary.simpleMessage(
          "RENOMMER L’ÉTIQUETTE",
        ),
        "tagged_tagDetails_emptyState_explainer":
            MessageLookupByLibrary.simpleMessage(
          "Aucun coin n’est associé à cette étiquette.",
        ),
        "tagged_tagDetails_sheet_cta1": MessageLookupByLibrary.simpleMessage(
          "Envoyer la Sélection",
        ),
        "tagged_tagDetails_sheet_cta2": MessageLookupByLibrary.simpleMessage(
          "Étiqueter les Coins",
        ),
        "tagged_tagDetails_sheet_retag_cta2":
            MessageLookupByLibrary.simpleMessage(
          "Changer d’Étiquette",
        ),
        "tagged_tagDetails_sheet_transferSelected":
            MessageLookupByLibrary.simpleMessage("Transférer la Sélection"),
        "tap_and_drag_first_time_text": MessageLookupByLibrary.simpleMessage(
          "Maintenez et glissez pour réorganiser vos comptes.",
        ),
        "taproot_passport_dialog_heading": MessageLookupByLibrary.simpleMessage(
          "Taproot sur Passport",
        ),
        "taproot_passport_dialog_later": MessageLookupByLibrary.simpleMessage(
          "Plus Tard",
        ),
        "taproot_passport_dialog_reconnect":
            MessageLookupByLibrary.simpleMessage(
          "Reconnecter Passport",
        ),
        "taproot_passport_dialog_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour activer un compte Taproot sur Passport, utilisez le micrologiciel 2.3.0 ou plus récent et reconnectez votre Passport.",
        ),
        "toast_foundationServersDown": MessageLookupByLibrary.simpleMessage(
          "Les serveurs de Foundation sont inaccessibles",
        ),
        "toast_newEnvoyUpdateAvailable": MessageLookupByLibrary.simpleMessage(
          "Mise à jour d’Envoy disponible",
        ),
        "toast_repairingSuccessful_content":
            MessageLookupByLibrary.simpleMessage(
          "Le réappairage avec Prime a réussi.",
        ),
        "torToast_learnMore_retryTorConnection":
            MessageLookupByLibrary.simpleMessage("Réessayer la Connexion Tor"),
        "torToast_learnMore_temporarilyDisableTor":
            MessageLookupByLibrary.simpleMessage(
                "Désactiver Temporairement Tor"),
        "torToast_learnMore_warningBody": MessageLookupByLibrary.simpleMessage(
          "L’application peut être moins performante tant qu’Envoy n’est pas reconnecté à Tor.\n\nDésactiver Tor établira une connexion directe avec le serveur d’Envoy, mais cela implique des [[compromis en matière de confidentialité]].",
        ),
        "tor_connectivity_toast_warning": MessageLookupByLibrary.simpleMessage(
          "Problème de connexion au réseau Tor",
        ),
        "transfer_fromTo_transferFrom": MessageLookupByLibrary.simpleMessage(
          "Transférer depuis",
        ),
        "transfer_fromTo_transferTo": MessageLookupByLibrary.simpleMessage(
          "Transférer vers",
        ),
        "video_connectingToTorNetwork": MessageLookupByLibrary.simpleMessage(
          "Connexion au Réseau Tor en Cours",
        ),
        "video_loadingTorText": MessageLookupByLibrary.simpleMessage(
          "Envoy charge votre vidéo via le réseau Tor",
        ),
        "video_unableToLoad": MessageLookupByLibrary.simpleMessage(
          "Vidéo impossible à charger",
        ),
        "wallet_security_modal_1_4_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy sauvegarde de manière sûre et automatique la phrase de récupération de votre portefeuille mobile via la [[sauvegarde automatique Android]].\n\nElle est toujours chiffrée de bout en bout et jamais visible par Google.",
        ),
        "wallet_security_modal_1_4_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy sauvegarde de manière sûre et automatique la phrase de récupération de votre portefeuille mobile dans le [[Trousseau iCloud]].\n\nElle est toujours chiffrée de bout en bout et jamais visible par Apple.",
        ),
        "wallet_security_modal_2_4_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Les données du portefeuille – étiquettes, notes, comptes et paramètres – sont automatiquement sauvegardées sur les serveurs de Foundation.\n\nElles sont d’abord chiffrées avec votre phrase de récupération, afin que Foundation ne puisse jamais y accéder.",
        ),
        "wallet_security_modal_3_4_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour récupérer votre portefeuille, connectez-vous à votre compte Google. Envoy téléchargera automatiquement votre phrase de récupération et vos données.\n\nNous recommandons un mot de passe robuste et la 2FA pour votre compte Google.",
        ),
        "wallet_security_modal_3_4_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Pour récupérer votre portefeuille, connectez-vous à votre compte iCloud. Envoy téléchargera automatiquement votre phrase de récupération et vos données.\n\nNous recommandons un mot de passe robuste et la 2FA pour votre compte iCloud.",
        ),
        "wallet_security_modal_4_4_heading":
            MessageLookupByLibrary.simpleMessage(
          "Sécurité de Vos Données",
        ),
        "wallet_security_modal_4_4_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si vous préférez sécuriser vous-même votre phrase de récupération et vos données, sans les Magic Backups, aucun problème !\n\nRevenez à l’écran précédent et désactivez les Magic Backups.",
        ),
        "wallet_security_modal_HowToRecoverYourWallet":
            MessageLookupByLibrary.simpleMessage(
                "Récupérer Votre Portefeuille"),
        "wallet_security_modal_HowYourDatatIsSecured":
            MessageLookupByLibrary.simpleMessage("Sécurité de Vos Données"),
        "wallet_security_modal_HowYourSeedIsSecured":
            MessageLookupByLibrary.simpleMessage(
          "Sécurité de Votre Phrase de Récupération",
        ),
        "wallet_security_modal_HowYourWalletIsSecured":
            MessageLookupByLibrary.simpleMessage(
                "Sécurité de Votre Portefeuille"),
        "wallet_security_modal_WantToOptOut":
            MessageLookupByLibrary.simpleMessage(
          "Envie de Vous en Passer ?",
        ),
        "wallet_security_modal__heading": MessageLookupByLibrary.simpleMessage(
          "Conseil",
        ),
        "wallet_security_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy stocke plus de bitcoins que le montant recommandé pour un portefeuille mobile connecté à Internet.\n\nStockage hors ligne ultra-sûr : Foundation recommande le portefeuille matériel Passport.",
        ),
        "wallet_setup_success_heading": MessageLookupByLibrary.simpleMessage(
          "Votre Portefeuille Est Prêt",
        ),
        "wallet_setup_success_subheading": MessageLookupByLibrary.simpleMessage(
          "Envoy est configuré et prêt pour vos bitcoins !",
        ),
        "welcome_screen_ctA1": MessageLookupByLibrary.simpleMessage(
          "Configurer Envoy",
        ),
        "welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "Gérer Votre Passport",
        ),
        "welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Bienvenue dans Envoy",
        ),
      };
}
