// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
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
  String get localeName => 'es';

  static String m0(MB_name) =>
      "Copia de Seguridad Mágica de Passport Prime\n“${MB_name}”";

  static String m1(period) =>
      "Este cupón caducó el ${period}. \n\n\nPonte en contacto con el emisor si tienes alguna pregunta relacionada con el cupón.";

  static String m2(AccountName) =>
      "Navega a ${AccountName} en Passport, selecciona ‘Account Tools’ > ‘Verify Address’ y, a continuación, escanea el código QR de abajo.";

  static String m3(number) => "La comisión es el ${number}% del total";

  static String m4(tagName) =>
      "Tu etiqueta ${tagName} ahora está vacía. ¿Quieres eliminarla?";

  static String m5(number) => "DIRECCIÓN #${number}";

  static String m6(searchSpace) =>
      "No se encontró la dirección en las primeras ${searchSpace} direcciones.";

  static String m7(time_remaining) => "${time_remaining} restante(s)";

  static String m8(current_keyOS_version) =>
      "Tu Passport Prime actualmente utiliza ${current_keyOS_version}.\n\nActualiza ahora para obtener las últimas funcionalidades y correcciones de errores.";

  static String m9(est_upd_time) =>
      "Tiempo Estimado de Actualización: ${est_upd_time}";

  static String m10(new_keyOS_version) => "Novedades en ${new_keyOS_version}";

  static String m11(new_keyOS_version) =>
      "Passport Prime se ha actualizado\ncorrectamente a ${new_keyOS_version}";

  static String m12(amount, total_amount) =>
      "Migración en curso.\nPor favor, no cierres Envoy.\n\n${amount} de ${total_amount} procesados.";

  static String m13(passport_color) => "Color: ${passport_color}";

  static String m14(firmware_version) => "Firmware: ${firmware_version}";

  static String m15(serial_number) => "Número de Serie: ${serial_number}";

  static String m16(AccountName) =>
      "En Passport, ve a ${AccountName}, elige ‘Account Tools’ y luego ‘Verify Address’, y escanea el código QR de abajo.";

  static String m17(AccountName) =>
      "Pulsa la cuenta ${AccountName} en Passport, elige ‘Verificar Dirección’ y escanea el código QR de abajo.";

  static String m18(accoutname) => "Reescaneo fallido para ${accoutname} ";

  static String m19(accoutname) => "Reescaneo correcto para ${accoutname} ";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "_": MessageLookupByLibrary.simpleMessage(
            "https://blockstream.info/api/"),
        "about_appVersion": MessageLookupByLibrary.simpleMessage(
          "Versión de Aplicación",
        ),
        "about_openSourceLicences": MessageLookupByLibrary.simpleMessage(
          "Licencias de Código Abierto",
        ),
        "about_privacyPolicy": MessageLookupByLibrary.simpleMessage(
          "Política de Privacidad",
        ),
        "about_show": MessageLookupByLibrary.simpleMessage("Mostrar"),
        "about_termsOfUse": MessageLookupByLibrary.simpleMessage(
          "Condiciones de Uso",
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
            MessageLookupByLibrary.simpleMessage("Segwit Envuelto"),
        "account_details_filter_tags_sortBy":
            MessageLookupByLibrary.simpleMessage(
          "Orden",
        ),
        "account_details_untagged_card": MessageLookupByLibrary.simpleMessage(
          "Sin etiquetar",
        ),
        "account_emptyTxHistoryTextExplainer_FilteredView":
            MessageLookupByLibrary.simpleMessage(
          "Los filtros aplicados ocultan todas las transacciones.\nActualiza o restablece los filtros para ver las transacciones.",
        ),
        "account_empty_tx_history_text_explainer":
            MessageLookupByLibrary.simpleMessage(
          "No hay transacciones en esta cuenta.\nRecibe tu primera transacción debajo.",
        ),
        "account_type_label_taproot": MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "account_type_sublabel_testnet": MessageLookupByLibrary.simpleMessage(
          "Testnet",
        ),
        "accounts_empty_text_explainer": MessageLookupByLibrary.simpleMessage(
          "Crear cartera móvil con Copia de Seguridad Mágica.",
        ),
        "accounts_empty_text_learn_more": MessageLookupByLibrary.simpleMessage(
          "Comenzar",
        ),
        "accounts_forceUpdate_cta": MessageLookupByLibrary.simpleMessage(
          "Actualizar Envoy",
        ),
        "accounts_forceUpdate_heading": MessageLookupByLibrary.simpleMessage(
          "Se Requiere Actualizar Envoy",
        ),
        "accounts_forceUpdate_subheading": MessageLookupByLibrary.simpleMessage(
          "Hay disponible una nueva actualización de Envoy que contiene importantes mejoras y arreglos.\n\nPara seguir utilizando Envoy, por favor actualiza a la última versión. Muchas gracias.",
        ),
        "accounts_loading_loadingAccount": MessageLookupByLibrary.simpleMessage(
          "Cargando Cuenta…",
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
            MessageLookupByLibrary.simpleMessage("Cartera Móvil"),
        "accounts_switchDefault":
            MessageLookupByLibrary.simpleMessage("Estándar"),
        "accounts_switchPassphrase": MessageLookupByLibrary.simpleMessage(
          "Passphrase",
        ),
        "accounts_toastNewUpdate_content": MessageLookupByLibrary.simpleMessage(
          "Nueva Versión - Mira las novedades.",
        ),
        "accounts_toast_newUpdate": MessageLookupByLibrary.simpleMessage(
          "Nueva Versión - Mira las novedades.",
        ),
        "accounts_toast_paymentCopied": MessageLookupByLibrary.simpleMessage(
          "ID de pago copiado al portapapeles.",
        ),
        "accounts_toast_txidCopied": MessageLookupByLibrary.simpleMessage(
          "ID de transacción copiado al portapapeles.",
        ),
        "accounts_upgradeBdkSignetModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ahora usa Signet Global en lugar de Mutinynet. Se han eliminado tus cuentas de Signet anteriores. \n\nPara empezar a usar Signet Global, ve a Ajustes y activa el botón Signet.",
        ),
        "accounts_upgradeBdkSignetModal_header":
            MessageLookupByLibrary.simpleMessage("Signet Global"),
        "accounts_upgradeBdkTestnetModal_content":
            MessageLookupByLibrary.simpleMessage(
          "‘Testnet3’ ha quedado obsoleto y Envoy ahora usa ‘testnet4’. Tus cuentas anteriores de testnet3 han sido eliminadas. \n\nPara empezar a usar testnet4, ve a Ajustes y activa el botón Testnet.",
        ),
        "accounts_upgradeBdkTestnetModal_header":
            MessageLookupByLibrary.simpleMessage("Presentamos testnet4"),
        "activity_boosted": MessageLookupByLibrary.simpleMessage("Acelerado"),
        "activity_canceling":
            MessageLookupByLibrary.simpleMessage("Cancelando"),
        "activity_emptyState_label": MessageLookupByLibrary.simpleMessage(
          "No hay ninguna actividad que mostrar.",
        ),
        "activity_envoyUpdate": MessageLookupByLibrary.simpleMessage(
          "Aplicación Envoy Actualizada",
        ),
        "activity_envoyUpdateAvailable": MessageLookupByLibrary.simpleMessage(
          "Actualización de Envoy disponible",
        ),
        "activity_firmwareUpdate": MessageLookupByLibrary.simpleMessage(
          "Actualización de firmware disponible",
        ),
        "activity_incomingPurchase": MessageLookupByLibrary.simpleMessage(
          "Compra Entrante",
        ),
        "activity_listHeader_Today":
            MessageLookupByLibrary.simpleMessage("Hoy"),
        "activity_passportUpdate": MessageLookupByLibrary.simpleMessage(
          "Actualización de Passport disponible",
        ),
        "activity_pending": MessageLookupByLibrary.simpleMessage("Pendiente"),
        "activity_received": MessageLookupByLibrary.simpleMessage("Recibido"),
        "activity_sent": MessageLookupByLibrary.simpleMessage("Enviado"),
        "activity_sent_boosted": MessageLookupByLibrary.simpleMessage(
          "Enviado (Acelerado)",
        ),
        "activity_sent_canceled":
            MessageLookupByLibrary.simpleMessage("Cancelado"),
        "add_note_modal_heading": MessageLookupByLibrary.simpleMessage(
          "Añadir Nota",
        ),
        "add_note_modal_ie_text_field": MessageLookupByLibrary.simpleMessage(
          "Compra de un Passport",
        ),
        "add_note_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "Registra algunos detalles sobre esta transacción.",
        ),
        "android_backup_info_heading": MessageLookupByLibrary.simpleMessage(
          "Android Realiza Copias de Seguridad Cada 24h",
        ),
        "android_backup_info_subheading": MessageLookupByLibrary.simpleMessage(
          "Android realiza automáticamente una copia de seguridad de tus datos de Envoy cada 24 horas.\n\nPara asegurarte de que tu primera Copia de Seguridad Mágica esté completa, te recomendamos que realices una copia de seguridad manual en los [[Ajustes]] de tu dispositivo.",
        ),
        "appstore_description": MessageLookupByLibrary.simpleMessage(
          "Envoy es una cartera Bitcoin simple con funciones potentes de gestión de cuentas y privacidad.\n\nUsa Envoy con tu cartera de hardware Passport para configurarla, actualizar el firmware y más.\n\nEnvoy ofrece las siguientes funciones:\n\n1. Copias de Seguridad Mágicas. Empieza con la autocustodia en solo 60 segundos con copias de seguridad encriptadas automáticas. Palabras semilla opcionales.\n\n2. Gestiona las cuentas de tu cartera móvil y de tu cartera de hardware Passport en la misma app.\n\n3. Envía y recibe Bitcoin con una interfaz totalmente zen.\n\n4. Conecta tu cartera de hardware Passport para configuración, actualizaciones de firmware y vídeos de soporte. Usa Envoy como cartera de software conectada a tu Passport.\n\n5. Código totalmente abierto y preservación de la privacidad. Envoy puede conectarse a Internet con Tor para máxima privacidad.\n\n6. Si quieres, conecta tu propio nodo de Bitcoin.",
        ),
        "azteco_account_tx_history_pending_voucher":
            MessageLookupByLibrary.simpleMessage("Cupón Azteco pendiente"),
        "azteco_connection_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage("No se Puede Conectar"),
        "azteco_connection_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede conectarse con Azteco.\n\nPor favor, contacta con support@azte.co o inténtalo de nuevo más tarde.",
        ),
        "azteco_note": MessageLookupByLibrary.simpleMessage("Cupón de Azteco"),
        "azteco_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Cupón Azteco Pendiente",
        ),
        "azteco_redeem_modal__voucher_code":
            MessageLookupByLibrary.simpleMessage(
          "CÓDIGO DE CUPÓN",
        ),
        "azteco_redeem_modal_amount": MessageLookupByLibrary.simpleMessage(
          "Cantidad",
        ),
        "azteco_redeem_modal_cta1":
            MessageLookupByLibrary.simpleMessage("Canjear"),
        "azteco_redeem_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Error al Canjear",
        ),
        "azteco_redeem_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Por favor, confirma que tu cupón sigue siendo válido.\n\nPonte en contacto con support@azte.co si tienes alguna pregunta relacionada con el cupón.",
        ),
        "azteco_redeem_modal_heading": MessageLookupByLibrary.simpleMessage(
          "¿Canjear Cupón?",
        ),
        "azteco_redeem_modal_saleDate": MessageLookupByLibrary.simpleMessage(
          "Fecha de Venta",
        ),
        "azteco_redeem_modal_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Cupón Canjeado",
        ),
        "azteco_redeem_modal_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "En breve aparecerá una transacción entrante en tu cuenta.",
        ),
        "backup_toast_envoyBackupComplete":
            MessageLookupByLibrary.simpleMessage(
          "Copia de seguridad de Envoy completada.",
        ),
        "backups_advancedBackups": MessageLookupByLibrary.simpleMessage(
          "Copias de Seguridad Avanzadas",
        ),
        "backups_downloadBIP329BackupFile":
            MessageLookupByLibrary.simpleMessage(
          "Exportar Notas y Etiquetas (BIP-329)",
        ),
        "backups_downloadSettingsDataBackupFile":
            MessageLookupByLibrary.simpleMessage(
          "Descargar Copia de Seguridad de Ajustes y Datos",
        ),
        "backups_downloadSettingsMetadataBackupFile":
            MessageLookupByLibrary.simpleMessage(
          "Descargar Copia de Configuración y Datos",
        ),
        "backups_erase_mobile_wallet": MessageLookupByLibrary.simpleMessage(
          "Borrar Cartera Móvil",
        ),
        "backups_erase_wallets_and_backups":
            MessageLookupByLibrary.simpleMessage(
          "Borrar Cartera Móvil y Copias",
        ),
        "backups_erase_wallets_and_backups_modal_1_2_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Estás a punto de eliminar permanentemente tu Cartera Envoy. \n\nCon la Copia de Seguridad Mágica, tu Semilla Envoy también se eliminará de la Copia de Seguridad de Android. ",
        ),
        "backups_erase_wallets_and_backups_modal_1_2_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Estás a punto de eliminar permanentemente tu Cartera Envoy.\n\nSi utilizas la Copia de Seguridad Mágica, tu Semilla Envoy también se eliminará del Llavero iCloud. ",
        ),
        "backups_erase_wallets_and_backups_modal_2_2_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Las cuentas de Passport conectadas no se eliminarán como parte de este proceso.\n\nAntes de eliminar tu Cartera Envoy, vamos a asegurarnos de que tu Semilla y tu Archivo de Copia de Seguridad estén bien guardados.\n",
        ),
        "backups_erase_wallets_and_backups_show_seed_CTA":
            MessageLookupByLibrary.simpleMessage("Mostrar Semilla"),
        "backups_erase_wallets_and_backups_show_seed_heading":
            MessageLookupByLibrary.simpleMessage(
                "Mantén Tu Semilla en Privado"),
        "backups_erase_wallets_and_backups_show_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Recuerda mantener siempre tus palabras semilla en privado. ¡Cualquiera con acceso a esta semilla puede gastar tus Bitcoin!",
        ),
        "backups_magicToManualErrorModal_header":
            MessageLookupByLibrary.simpleMessage("No Se Puede Continuar"),
        "backups_magicToManualErrorModal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "La Copia de Seguridad Mágica de Envoy no puede desactivarse mientras la Copia de Seguridad Mágica de Passport Prime esté activa.\n\nPara continuar, desactiva primero la Copia de Seguridad Mágica de Passport Prime en el dispositivo.",
        ),
        "backups_manualToMagicrModal_header":
            MessageLookupByLibrary.simpleMessage(
          "Habilitar Copia de Seguridad Mágica",
        ),
        "backups_manualToMagicrModal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Esto habilitará la Copia de Seguridad Mágica de Envoy. Tu semilla de Envoy se encriptará y se hará una copia de seguridad en tu cuenta de Apple o Google. Los datos de Envoy se encriptarán y se enviarán a los servidores de Foundation.",
        ),
        "backups_primeMagicBackups": m0,
        "backups_primeMasterKeyBackup": MessageLookupByLibrary.simpleMessage(
          "Copia de Clave Maestra (parte 1 de 3)",
        ),
        "backups_settingsAndData": MessageLookupByLibrary.simpleMessage(
          "Ajustes y Datos",
        ),
        "backups_settingsAndMetadata": MessageLookupByLibrary.simpleMessage(
          "Configuración y Datos",
        ),
        "backups_settingsAndMetadata_pendingServer":
            MessageLookupByLibrary.simpleMessage(
          "Copia pendiente en Servidores de Foundation",
        ),
        "backups_toggle_envoy_magic_backups":
            MessageLookupByLibrary.simpleMessage(
          "Copias de Seguridad Mágicas de Envoy",
        ),
        "backups_toggle_envoy_mobile_wallet_key":
            MessageLookupByLibrary.simpleMessage("Clave de Cartera Móvil"),
        "backups_viewMobileWalletSeed": MessageLookupByLibrary.simpleMessage(
          "Ver Semilla de Cartera Móvil",
        ),
        "bottomNav_accounts": MessageLookupByLibrary.simpleMessage("Cuentas"),
        "bottomNav_activity": MessageLookupByLibrary.simpleMessage("Actividad"),
        "bottomNav_devices": MessageLookupByLibrary.simpleMessage("Equipos"),
        "bottomNav_learn": MessageLookupByLibrary.simpleMessage("Guías"),
        "bottomNav_privacy": MessageLookupByLibrary.simpleMessage("Privado"),
        "bottomNav_transfer": MessageLookupByLibrary.simpleMessage("Traspaso"),
        "btcpay_connection_modal_expired_subheading": m1,
        "btcpay_connection_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage("Cupón Caducado"),
        "btcpay_connection_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede conectarse con la tienda BTCPay del emisor.\n\nPonte en contacto con el emisor o vuelve a intentarlo más tarde.",
        ),
        "btcpay_connection_modal_onchainOnly_subheading":
            MessageLookupByLibrary.simpleMessage(
          "El cupón escaneado no se creó con soporte onchain.\n\nPonte en contacto con el creador del cupón.",
        ),
        "btcpay_note": MessageLookupByLibrary.simpleMessage("Cupón de BTCPay"),
        "btcpay_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Cupón BTCPay Pendiente",
        ),
        "btcpay_redeem_modal_description": MessageLookupByLibrary.simpleMessage(
          "Descripción:",
        ),
        "btcpay_redeem_modal_name":
            MessageLookupByLibrary.simpleMessage("Nombre:"),
        "btcpay_redeem_modal_wrongNetwork_heading":
            MessageLookupByLibrary.simpleMessage("Red Incorrecta"),
        "btcpay_redeem_modal_wrongNetwork_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Este es un cupón onchain. No se puede canjear en una cuenta de Testnet o Signet.",
        ),
        "btn_firmware_version":
            MessageLookupByLibrary.simpleMessage("Firmware"),
        "buy_bitcoin_accountSelection_chooseAccount":
            MessageLookupByLibrary.simpleMessage("Elige otra cuenta"),
        "buy_bitcoin_accountSelection_heading":
            MessageLookupByLibrary.simpleMessage(
          "¿Dónde quieres recibir tus Bitcoin?",
        ),
        "buy_bitcoin_accountSelection_modal_heading":
            MessageLookupByLibrary.simpleMessage("Saliendo de Envoy"),
        "buy_bitcoin_accountSelection_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Estás a punto de salir de Envoy hacia nuestro servicio asociado para comprar Bitcoin. Foundation nunca conoce los datos de tu compra.",
        ),
        "buy_bitcoin_accountSelection_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Tus Bitcoin se enviarán a esta dirección:",
        ),
        "buy_bitcoin_accountSelection_verify":
            MessageLookupByLibrary.simpleMessage(
          "Verificar Dirección con Passport",
        ),
        "buy_bitcoin_accountSelection_verify_modal_heading": m2,
        "buy_bitcoin_buyOptions_atms_heading":
            MessageLookupByLibrary.simpleMessage(
          "¿Cómo te gustaría comprar?",
        ),
        "buy_bitcoin_buyOptions_atms_map_modal_openingHours":
            MessageLookupByLibrary.simpleMessage("Horario:"),
        "buy_bitcoin_buyOptions_atms_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Cada proveedor de cajeros automáticos pide distintos datos personales. Esta información nunca se comparte con Foundation.",
        ),
        "buy_bitcoin_buyOptions_atms_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Encuentra un cajero automático de Bitcoin cerca para comprar en efectivo.",
        ),
        "buy_bitcoin_buyOptions_card_atms":
            MessageLookupByLibrary.simpleMessage(
          "Cajeros",
        ),
        "buy_bitcoin_buyOptions_card_commingSoon":
            MessageLookupByLibrary.simpleMessage("Próximamente en tu zona."),
        "buy_bitcoin_buyOptions_card_disabledInSettings":
            MessageLookupByLibrary.simpleMessage("Desactivado en ajustes."),
        "buy_bitcoin_buyOptions_card_inEnvoy_heading":
            MessageLookupByLibrary.simpleMessage("Comprar en Envoy"),
        "buy_bitcoin_buyOptions_card_inEnvoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra Bitcoin en segundos, directo a tus cuentas de Passport o cartera móvil.",
        ),
        "buy_bitcoin_buyOptions_card_peerToPeer":
            MessageLookupByLibrary.simpleMessage("Particulares"),
        "buy_bitcoin_buyOptions_card_vouchers":
            MessageLookupByLibrary.simpleMessage("Cupones"),
        "buy_bitcoin_buyOptions_inEnvoy_heading":
            MessageLookupByLibrary.simpleMessage("¿Cómo te gustaría comprar?"),
        "buy_bitcoin_buyOptions_inEnvoy_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Datos compartidos con Ramp al comprar Bitcoin por este método. Estos datos nunca se comparten con Foundation.",
        ),
        "buy_bitcoin_buyOptions_inEnvoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra con tarjeta de crédito, Apple Pay, Google Pay o transferencia, directamente a tus cuentas de Passport o cartera móvil.",
        ),
        "buy_bitcoin_buyOptions_modal_address":
            MessageLookupByLibrary.simpleMessage("Dirección"),
        "buy_bitcoin_buyOptions_modal_bankingInfo":
            MessageLookupByLibrary.simpleMessage("Info Bancaria"),
        "buy_bitcoin_buyOptions_modal_email":
            MessageLookupByLibrary.simpleMessage(
          "Email",
        ),
        "buy_bitcoin_buyOptions_modal_identification":
            MessageLookupByLibrary.simpleMessage("Identificación"),
        "buy_bitcoin_buyOptions_modal_poweredBy":
            MessageLookupByLibrary.simpleMessage("Operado por "),
        "buy_bitcoin_buyOptions_notSupported_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Echa un ojo a estas otras formas de comprar Bitcoin.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La mayoría de intercambios no piden datos, pero tu contraparte puede ver tus datos bancarios. Estos datos nunca se comparten con Foundation.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_agoraDesk":
            MessageLookupByLibrary.simpleMessage("AgoraDesk"),
        "buy_bitcoin_buyOptions_peerToPeer_options_agoraDesk_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra Bitcoin autocustodiado entre particulares.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_bisq":
            MessageLookupByLibrary.simpleMessage("Bisq"),
        "buy_bitcoin_buyOptions_peerToPeer_options_bisq_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra Bitcoin autocustodiado entre particulares.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_card_hodlHodl":
            MessageLookupByLibrary.simpleMessage("Hodl Hodl"),
        "buy_bitcoin_buyOptions_peerToPeer_options_card_hodlHodl_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra Bitcoin autocustodiado entre particulares.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_heading":
            MessageLookupByLibrary.simpleMessage("Elige una opción"),
        "buy_bitcoin_buyOptions_peerToPeer_options_peach":
            MessageLookupByLibrary.simpleMessage("Peach"),
        "buy_bitcoin_buyOptions_peerToPeer_options_peach_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra Bitcoin autocustodiado entre particulares.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_robosats":
            MessageLookupByLibrary.simpleMessage("Robosats"),
        "buy_bitcoin_buyOptions_peerToPeer_options_robosats_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compras de Bitcoin autocustodiadas, nativas en Lightning y entre particulares.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra Bitcoin fuera de Envoy, sin intermediarios. Requiere más pasos, pero puede ser más privado.",
        ),
        "buy_bitcoin_buyOptions_vouchers_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Distintos proveedores podrán exigir distintos grados de información personal. Esta información nunca se comparte con Foundation.",
        ),
        "buy_bitcoin_buyOptions_vouchers_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Compra cupones de Bitcoin online o en persona. Canjéalos con el escáner de cualquier cuenta.",
        ),
        "buy_bitcoin_defineLocation_heading":
            MessageLookupByLibrary.simpleMessage(
          "Tu Región",
        ),
        "buy_bitcoin_defineLocation_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Selecciona tu región para que Envoy muestre tus opciones de compra disponibles.  Esta información nunca saldrá de Envoy.",
        ),
        "buy_bitcoin_details_menu_editRegion":
            MessageLookupByLibrary.simpleMessage(
          "EDITAR REGIÓN",
        ),
        "buy_bitcoin_exit_modal_heading": MessageLookupByLibrary.simpleMessage(
          "Cancelar Proceso de Compra",
        ),
        "buy_bitcoin_exit_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Estás a punto de cancelar el proceso de compra. ¿Estás seguro?",
        ),
        "buy_bitcoin_mapLoadingError_header":
            MessageLookupByLibrary.simpleMessage(
          "Error al cargar el mapa",
        ),
        "buy_bitcoin_mapLoadingError_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede cargar los datos del mapa. Comprueba la conexión o inténtalo más tarde.",
        ),
        "buy_bitcoin_purchaseComplete_heading":
            MessageLookupByLibrary.simpleMessage("Compra Realizada"),
        "buy_bitcoin_purchaseComplete_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La finalización puede tardar algún tiempo según el método de pago y la congestión de la red.",
        ),
        "buy_bitcoin_purchaseError_contactRamp":
            MessageLookupByLibrary.simpleMessage(
          "Contacta con el soporte de Ramp.",
        ),
        "buy_bitcoin_purchaseError_contactStripe":
            MessageLookupByLibrary.simpleMessage(
          "Contacta con el soporte de Stripe.",
        ),
        "buy_bitcoin_purchaseError_heading":
            MessageLookupByLibrary.simpleMessage(
          "Se Ha Producido un Error",
        ),
        "buy_bitcoin_purchaseError_purchaseID":
            MessageLookupByLibrary.simpleMessage("ID de Compra:"),
        "buy_defineLocation_selectState": MessageLookupByLibrary.simpleMessage(
          "Elegir Estado",
        ),
        "camera_toast_couldntDecodeUr": MessageLookupByLibrary.simpleMessage(
          "No se pudo decodificar UR.",
        ),
        "camera_toast_invalidPairPayload": MessageLookupByLibrary.simpleMessage(
          "Payload de Emparejamiento No Válido.",
        ),
        "camera_toast_notAValidAddress": MessageLookupByLibrary.simpleMessage(
          "Dirección no válida.",
        ),
        "camera_toast_notAValidSeed": MessageLookupByLibrary.simpleMessage(
          "Semilla no válida.",
        ),
        "card_coin_locked": MessageLookupByLibrary.simpleMessage(
          "Moneda Bloqueada",
        ),
        "card_coin_selected": MessageLookupByLibrary.simpleMessage(
          "Moneda Seleccionada",
        ),
        "card_coin_unselected": MessageLookupByLibrary.simpleMessage("Moneda"),
        "card_coins_locked": MessageLookupByLibrary.simpleMessage(
          "Monedas Bloqueadas",
        ),
        "card_coins_selected": MessageLookupByLibrary.simpleMessage(
          "Monedas Elegidas",
        ),
        "card_coins_unselected":
            MessageLookupByLibrary.simpleMessage("Monedas"),
        "card_label_of": MessageLookupByLibrary.simpleMessage("de"),
        "change_output_from_multiple_tags_modal_heading":
            MessageLookupByLibrary.simpleMessage("Elige una Etiqueta"),
        "change_output_from_multiple_tags_modal_subehading":
            MessageLookupByLibrary.simpleMessage(
          "Esta transacción gasta monedas de múltiples etiquetas. ¿Cómo te gustaría etiquetar tu cambio?",
        ),
        "coinDetails_tagDetails": MessageLookupByLibrary.simpleMessage(
          "DETALLES DE ETIQUETA",
        ),
        "coincontrol_coin_change_spendable_tate_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Tu ID de transacción se copiará en el portapapeles y podrá ser visible para otras aplicaciones en tu teléfono.",
        ),
        "coincontrol_edit_transaction_available_balance":
            MessageLookupByLibrary.simpleMessage("Saldo disponible"),
        "coincontrol_edit_transaction_requiredAmount":
            MessageLookupByLibrary.simpleMessage("Cantidad Necesaria"),
        "coincontrol_edit_transaction_selectedAmount":
            MessageLookupByLibrary.simpleMessage("Cantidad Seleccionada"),
        "coincontrol_lock_coin_modal_cta1":
            MessageLookupByLibrary.simpleMessage(
          "Bloquear",
        ),
        "coincontrol_lock_coin_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Bloquear monedas evitará que se utilicen en transacciones",
        ),
        "coincontrol_subsat_selectorWarning":
            MessageLookupByLibrary.simpleMessage(
          "Menos de 1 sat/vb es una función avanzada.",
        ),
        "coincontrol_switchActivity": MessageLookupByLibrary.simpleMessage(
          "Actividad",
        ),
        "coincontrol_switchTags":
            MessageLookupByLibrary.simpleMessage("Etiquetas"),
        "coincontrol_txDetail_ReviewTransaction":
            MessageLookupByLibrary.simpleMessage("Revisar Transacción"),
        "coincontrol_txDetail_cta1_passport":
            MessageLookupByLibrary.simpleMessage(
          "Firmar con Passport",
        ),
        "coincontrol_txDetail_heading_passport":
            MessageLookupByLibrary.simpleMessage(
          "Tu transacción está lista\npara firmarse",
        ),
        "coincontrol_txDetail_subheading_passport":
            MessageLookupByLibrary.simpleMessage(
          "Confirma que los datos de la transacción son correctos antes de firmar con Passport.",
        ),
        "coincontrol_tx_add_note_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Guarda algunos detalles sobre tu transacción.",
        ),
        "coincontrol_tx_detail_amount_details":
            MessageLookupByLibrary.simpleMessage("Mostrar detalles"),
        "coincontrol_tx_detail_amount_to_sent":
            MessageLookupByLibrary.simpleMessage("Cantidad a enviar"),
        "coincontrol_tx_detail_change": MessageLookupByLibrary.simpleMessage(
          "Cambio recibido",
        ),
        "coincontrol_tx_detail_cta1": MessageLookupByLibrary.simpleMessage(
          "Enviar Transacción",
        ),
        "coincontrol_tx_detail_cta2": MessageLookupByLibrary.simpleMessage(
          "Editar Transacción",
        ),
        "coincontrol_tx_detail_custom_fee_cta":
            MessageLookupByLibrary.simpleMessage("Confirmar Comisión"),
        "coincontrol_tx_detail_custom_fee_insufficients_funds_25_prompt":
            MessageLookupByLibrary.simpleMessage("Más del 25%"),
        "coincontrol_tx_detail_destination":
            MessageLookupByLibrary.simpleMessage(
          "Destino",
        ),
        "coincontrol_tx_detail_destination_details":
            MessageLookupByLibrary.simpleMessage("Mostrar dirección"),
        "coincontrol_tx_detail_expand_changeReceived":
            MessageLookupByLibrary.simpleMessage("Cambio recibido"),
        "coincontrol_tx_detail_expand_coin":
            MessageLookupByLibrary.simpleMessage(
          "moneda",
        ),
        "coincontrol_tx_detail_expand_coins":
            MessageLookupByLibrary.simpleMessage(
          "monedas",
        ),
        "coincontrol_tx_detail_expand_heading":
            MessageLookupByLibrary.simpleMessage("DETALLES DE TRANSACCIÓN"),
        "coincontrol_tx_detail_expand_spentFrom":
            MessageLookupByLibrary.simpleMessage("Gastado desde"),
        "coincontrol_tx_detail_fee": MessageLookupByLibrary.simpleMessage(
          "Comisión",
        ),
        "coincontrol_tx_detail_feeChange_information":
            MessageLookupByLibrary.simpleMessage(
          "Al actualizar la comisión, tu selección de monedas puede cambiar. Revísala después.",
        ),
        "coincontrol_tx_detail_fee_alert": m3,
        "coincontrol_tx_detail_fee_custom":
            MessageLookupByLibrary.simpleMessage(
          "Personalizada",
        ),
        "coincontrol_tx_detail_fee_fast": MessageLookupByLibrary.simpleMessage(
          "Rápida",
        ),
        "coincontrol_tx_detail_fee_faster":
            MessageLookupByLibrary.simpleMessage(
          "Rápida",
        ),
        "coincontrol_tx_detail_fee_slow": MessageLookupByLibrary.simpleMessage(
          "Lenta",
        ),
        "coincontrol_tx_detail_fee_standard":
            MessageLookupByLibrary.simpleMessage(
          "Estándar",
        ),
        "coincontrol_tx_detail_heading": MessageLookupByLibrary.simpleMessage(
          "Tu transacción está lista\npara enviarse",
        ),
        "coincontrol_tx_detail_high_fee_info_overlay_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Algunas de las monedas más pequeñas han sido excluidas de esta transacción. Con la tasa de comisión seleccionada, cuesta más incluirlas de lo que valen.",
        ),
        "coincontrol_tx_detail_newFee": MessageLookupByLibrary.simpleMessage(
          "Nueva Comisión",
        ),
        "coincontrol_tx_detail_no_change": MessageLookupByLibrary.simpleMessage(
          "Sin cambio",
        ),
        "coincontrol_tx_detail_passport_cta2":
            MessageLookupByLibrary.simpleMessage(
          "Cancelar Envío",
        ),
        "coincontrol_tx_detail_passport_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Al cancelar, perderás todo el progreso de la transacción.",
        ),
        "coincontrol_tx_detail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Confirma que la transacción es correcta antes de enviarla.",
        ),
        "coincontrol_tx_detail_total": MessageLookupByLibrary.simpleMessage(
          "Total",
        ),
        "coincontrol_tx_history_tx_detail_note":
            MessageLookupByLibrary.simpleMessage("Nota"),
        "coincontrol_unlock_coin_modal_cta1":
            MessageLookupByLibrary.simpleMessage(
          "Desbloquear",
        ),
        "coincontrol_unlock_coin_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Desbloquear monedas hará que estén disponibles para su uso en transacciones.",
        ),
        "coindetails_overlay_address": MessageLookupByLibrary.simpleMessage(
          "Dirección",
        ),
        "coindetails_overlay_at": MessageLookupByLibrary.simpleMessage("a las"),
        "coindetails_overlay_block":
            MessageLookupByLibrary.simpleMessage("Bloque"),
        "coindetails_overlay_boostedFees": MessageLookupByLibrary.simpleMessage(
          "Comisión Acelerada",
        ),
        "coindetails_overlay_confirmation":
            MessageLookupByLibrary.simpleMessage(
          "Confirmación en",
        ),
        "coindetails_overlay_confirmationIn":
            MessageLookupByLibrary.simpleMessage(
          "Se confirma en",
        ),
        "coindetails_overlay_confirmationIn_day":
            MessageLookupByLibrary.simpleMessage("día"),
        "coindetails_overlay_confirmationIn_days":
            MessageLookupByLibrary.simpleMessage("días"),
        "coindetails_overlay_confirmationIn_month":
            MessageLookupByLibrary.simpleMessage("mes"),
        "coindetails_overlay_confirmationIn_week":
            MessageLookupByLibrary.simpleMessage("semana"),
        "coindetails_overlay_confirmationIn_weeks":
            MessageLookupByLibrary.simpleMessage("semanas"),
        "coindetails_overlay_confirmation_boost":
            MessageLookupByLibrary.simpleMessage("Acelerar"),
        "coindetails_overlay_confirmations":
            MessageLookupByLibrary.simpleMessage(
          "Confirmaciones",
        ),
        "coindetails_overlay_date":
            MessageLookupByLibrary.simpleMessage("Fecha"),
        "coindetails_overlay_explorer": MessageLookupByLibrary.simpleMessage(
          "Explorador",
        ),
        "coindetails_overlay_heading": MessageLookupByLibrary.simpleMessage(
          "DETALLES DE LA MONEDA",
        ),
        "coindetails_overlay_modal_explorer_heading":
            MessageLookupByLibrary.simpleMessage("Abrir en Explorador"),
        "coindetails_overlay_modal_explorer_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Estás a punto de salir de Envoy y ver esta transacción en un explorador de bloques alojado por Foundation. Asegúrate de entender las repercusiones que esta acción tiene en cuanto a privacidad antes de continuar. ",
        ),
        "coindetails_overlay_noBoostNoFunds_heading":
            MessageLookupByLibrary.simpleMessage(
                "Error al Acelerar Transacción"),
        "coindetails_overlay_noBoostNoFunds_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Esto se debe a que no hay suficientes monedas confirmadas o desbloqueadas de donde elegir. \n\nSi es posible, deja que las monedas pendientes se confirmen o desbloquea algunas monedas e inténtalo de nuevo.",
        ),
        "coindetails_overlay_noCancelNoFunds_heading":
            MessageLookupByLibrary.simpleMessage(
          "Error al Cancelar la Transacción",
        ),
        "coindetails_overlay_noCanceltNoFunds_subheading":
            MessageLookupByLibrary.simpleMessage(
          "No hay suficientes monedas confirmadas o desbloqueadas disponibles para cancelar esta transacción. \n\nSiempre que sea posible, deja que las monedas pendientes se confirmen o desbloquea algunas monedas e inténtalo de nuevo.",
        ),
        "coindetails_overlay_notes":
            MessageLookupByLibrary.simpleMessage("Nota"),
        "coindetails_overlay_paymentID": MessageLookupByLibrary.simpleMessage(
          "ID de Pago",
        ),
        "coindetails_overlay_rampFee": MessageLookupByLibrary.simpleMessage(
          "Comisiones Ramp",
        ),
        "coindetails_overlay_rampID": MessageLookupByLibrary.simpleMessage(
          "ID de Ramp",
        ),
        "coindetails_overlay_status": MessageLookupByLibrary.simpleMessage(
          "Estado",
        ),
        "coindetails_overlay_status_confirmed":
            MessageLookupByLibrary.simpleMessage("Confirmado"),
        "coindetails_overlay_status_pending":
            MessageLookupByLibrary.simpleMessage(
          "Pendiente",
        ),
        "coindetails_overlay_stripeFee": MessageLookupByLibrary.simpleMessage(
          "Comisiones Stripe",
        ),
        "coindetails_overlay_stripeID": MessageLookupByLibrary.simpleMessage(
          "ID de Stripe",
        ),
        "coindetails_overlay_tag":
            MessageLookupByLibrary.simpleMessage("Etiqueta"),
        "coindetails_overlay_transactionID":
            MessageLookupByLibrary.simpleMessage(
          "ID de Transacción",
        ),
        "common_button_contactSupport": MessageLookupByLibrary.simpleMessage(
          "Contactar Servicio Técnico",
        ),
        "common_button_retry":
            MessageLookupByLibrary.simpleMessage("Reintentar"),
        "component_12WordSeed": MessageLookupByLibrary.simpleMessage(
          "12 Palabras Semilla",
        ),
        "component_24WordSeed": MessageLookupByLibrary.simpleMessage(
          "24 Palabras Semilla",
        ),
        "component_Apply": MessageLookupByLibrary.simpleMessage("Aplicar"),
        "component_advanced": MessageLookupByLibrary.simpleMessage("Avanzado"),
        "component_apply": MessageLookupByLibrary.simpleMessage("Aplicar"),
        "component_areYouSure": MessageLookupByLibrary.simpleMessage(
          "¿Estás seguro?",
        ),
        "component_back": MessageLookupByLibrary.simpleMessage("Atrás"),
        "component_cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
        "component_confirm": MessageLookupByLibrary.simpleMessage("Confirmar"),
        "component_content": MessageLookupByLibrary.simpleMessage("Contenido"),
        "component_continue": MessageLookupByLibrary.simpleMessage("Continuar"),
        "component_delete": MessageLookupByLibrary.simpleMessage("Eliminar"),
        "component_device": MessageLookupByLibrary.simpleMessage("Dispositivo"),
        "component_dismiss": MessageLookupByLibrary.simpleMessage("Cerrar"),
        "component_done": MessageLookupByLibrary.simpleMessage("Hecho"),
        "component_dontShowAgain": MessageLookupByLibrary.simpleMessage(
          "No volver a mostrar",
        ),
        "component_exit": MessageLookupByLibrary.simpleMessage("Salir"),
        "component_filter": MessageLookupByLibrary.simpleMessage("Filtrar"),
        "component_filter_button_all": MessageLookupByLibrary.simpleMessage(
          "Todos",
        ),
        "component_goToSettings": MessageLookupByLibrary.simpleMessage(
          "Ir a Ajustes",
        ),
        "component_learnMore":
            MessageLookupByLibrary.simpleMessage("Saber más"),
        "component_minishield_buy":
            MessageLookupByLibrary.simpleMessage("Comprar"),
        "component_next": MessageLookupByLibrary.simpleMessage("Siguiente"),
        "component_no": MessageLookupByLibrary.simpleMessage("No"),
        "component_notificationText": MessageLookupByLibrary.simpleMessage(
          "Problema de conectividad Tor",
        ),
        "component_ok": MessageLookupByLibrary.simpleMessage("OK"),
        "component_recover": MessageLookupByLibrary.simpleMessage("Recuperar"),
        "component_recoverWithQR": MessageLookupByLibrary.simpleMessage(
          "Recuperar con Código QR",
        ),
        "component_redeem": MessageLookupByLibrary.simpleMessage("Canjear"),
        "component_reset": MessageLookupByLibrary.simpleMessage("Restablecer"),
        "component_resetFilter": MessageLookupByLibrary.simpleMessage(
          "Restablecer filtro",
        ),
        "component_resetSorting": MessageLookupByLibrary.simpleMessage(
          "Restablecer orden",
        ),
        "component_retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
        "component_save": MessageLookupByLibrary.simpleMessage("Guardar"),
        "component_searching": MessageLookupByLibrary.simpleMessage("Buscando"),
        "component_skip": MessageLookupByLibrary.simpleMessage("Saltar"),
        "component_sortBy": MessageLookupByLibrary.simpleMessage("Ordenar por"),
        "component_tryAgain": MessageLookupByLibrary.simpleMessage(
          "Intentar de Nuevo",
        ),
        "component_unpair": MessageLookupByLibrary.simpleMessage("Desvincular"),
        "component_update": MessageLookupByLibrary.simpleMessage("Actualizar"),
        "component_warning":
            MessageLookupByLibrary.simpleMessage("Advertencia"),
        "component_yes": MessageLookupByLibrary.simpleMessage("Sí"),
        "componet_disconnect":
            MessageLookupByLibrary.simpleMessage("Desconectar"),
        "contactRampForSupport": MessageLookupByLibrary.simpleMessage(
          "Atención al cliente de Ramp",
        ),
        "contactStripeForSupport": MessageLookupByLibrary.simpleMessage(
          "Contactar con Stripe",
        ),
        "copyToClipboard_address": MessageLookupByLibrary.simpleMessage(
          "Tu dirección se copiará en el portapapeles y podrá ser visible para otras aplicaciones en tu teléfono.",
        ),
        "copyToClipboard_txid": MessageLookupByLibrary.simpleMessage(
          "Tu ID de transacción se copiará en el portapapeles y podrá ser visible para otras aplicaciones en tu teléfono.",
        ),
        "create_first_tag_modal_1_2_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Las etiquetas son una forma útil de organizar tus monedas.",
        ),
        "create_first_tag_modal_2_2_ie_text_field":
            MessageLookupByLibrary.simpleMessage(
                "Nueva etiqueta, p. ej. Exchange"),
        "create_first_tag_modal_2_2_suggest":
            MessageLookupByLibrary.simpleMessage(
          "Sugerencias",
        ),
        "create_second_tag_modal_2_2_mostUsed":
            MessageLookupByLibrary.simpleMessage("Lo más utilizado"),
        "delete_emptyTag_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "¿Seguro que quieres eliminar esta etiqueta?",
        ),
        "delete_tag_modal_cta2": MessageLookupByLibrary.simpleMessage(
          "Eliminar Etiqueta",
        ),
        "delete_tag_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "Al eliminar esta etiqueta, las monedas se marcarán automáticamente como sin etiquetar.",
        ),
        "delete_wallet_for_good_error_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no ha podido ponerse en contacto con el servidor de Foundation para eliminar los datos encriptados de tu cartera. Por favor, vuelve a intentarlo o ponte en contacto con el servicio técnico.",
        ),
        "delete_wallet_for_good_error_title":
            MessageLookupByLibrary.simpleMessage(
          "Error al Eliminar",
        ),
        "delete_wallet_for_good_instant_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Android realiza automáticamente una copia de seguridad de tus datos de Envoy cada 24 horas.\n\nPara eliminar tu Semilla Envoy de la Copia de Seguridad de Android de manera inmediata, puedes realizar una copia de seguridad manual en los [[Ajustes]] de tu dispositivo.",
        ),
        "delete_wallet_for_good_loading_heading":
            MessageLookupByLibrary.simpleMessage("Eliminando tu Cartera Envoy"),
        "delete_wallet_for_good_modal_cta2":
            MessageLookupByLibrary.simpleMessage(
          "Eliminar Cartera",
        ),
        "delete_wallet_for_good_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "¿Estás seguro de que quieres ELIMINAR tu Cartera Envoy?",
        ),
        "delete_wallet_for_good_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Tu cartera se ha eliminado con éxito",
        ),
        "descriptor_toast_descriptorCopied":
            MessageLookupByLibrary.simpleMessage(
          "Descriptor copiado al portapapeles.",
        ),
        "descriptor_toast_signatureCopied":
            MessageLookupByLibrary.simpleMessage(
          "Firma copiada al portapapeles.",
        ),
        "device_deviceDetailsPrimeRemoved_accessoryRemoved":
            MessageLookupByLibrary.simpleMessage(
          "Accesorio eliminado, reconecta Passport.",
        ),
        "device_deviceDetailsPrimeRemoved_completeAccessorySetup":
            MessageLookupByLibrary.simpleMessage(
          "Terminar de Configurar Accesorio",
        ),
        "device_deviceDetailsPrimeRemoved_pairPassportAgain":
            MessageLookupByLibrary.simpleMessage("Emparejar Passport de Nuevo"),
        "device_deviceDetailsPrimeRemoved_reconnectPassport":
            MessageLookupByLibrary.simpleMessage("Reconectar Passport"),
        "device_deviceDetailsPrime_connected":
            MessageLookupByLibrary.simpleMessage(
          "Conectado",
        ),
        "device_deviceDetailsPrime_connection":
            MessageLookupByLibrary.simpleMessage("Conexión"),
        "device_deviceDetailsPrime_disconnected":
            MessageLookupByLibrary.simpleMessage("Desconectado"),
        "device_deviceDetailsPrime_securityCheck":
            MessageLookupByLibrary.simpleMessage("Test de Seguridad"),
        "devices_connectingToPrime_content":
            MessageLookupByLibrary.simpleMessage(
          "Mantén ambos dispositivos cerca.",
        ),
        "devices_connectingToPrime_header":
            MessageLookupByLibrary.simpleMessage(
          "Conectando con Passport",
        ),
        "devices_connectionFailedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no pudo conectarse a Passport Prime. Asegúrate de que Passport Prime esté encendido, Bluetooth esté activado y no esté conectado a otro dispositivo.",
        ),
        "devices_connectionFailedModal_header":
            MessageLookupByLibrary.simpleMessage("Conexión Fallida"),
        "devices_empty_modal_video_cta1": MessageLookupByLibrary.simpleMessage(
          "Comprar Passport",
        ),
        "devices_empty_modal_video_cta2": MessageLookupByLibrary.simpleMessage(
          "Ver Más Tarde",
        ),
        "devices_empty_text_explainer": MessageLookupByLibrary.simpleMessage(
          "Asegura tus Bitcoin con Passport.",
        ),
        "devices_firmwareUpdateModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Las actualizaciones de firmware de Passport Prime deben iniciarse en el dispositivo. Ve a Ajustes > Actualizar.",
        ),
        "devices_firmwareUpdateModal_header":
            MessageLookupByLibrary.simpleMessage(
          "Comenzar en Passport Prime",
        ),
        "devices_reconnectedSuccess_content":
            MessageLookupByLibrary.simpleMessage(
          "Tu dispositivo está listo.",
        ),
        "devices_reconnectedSuccess_header":
            MessageLookupByLibrary.simpleMessage(
          "¡Dispositivo Reconectado!",
        ),
        "devices_reconnecting_content": MessageLookupByLibrary.simpleMessage(
          "Conectando con Passport Prime",
        ),
        "devices_reconnecting_header": MessageLookupByLibrary.simpleMessage(
          "Reconectando",
        ),
        "empty_tag_modal_subheading": m4,
        "envoy_account_tos_cta": MessageLookupByLibrary.simpleMessage("Acepto"),
        "envoy_account_tos_heading": MessageLookupByLibrary.simpleMessage(
          "Por favor, revisa y acepta los Términos de Uso de Passport",
        ),
        "envoy_cameraPermissionRequest": MessageLookupByLibrary.simpleMessage(
          "Envoy requiere acceso a la cámara para escanear códigos QR. Ve a Ajustes y concede los permisos de la cámara.",
        ),
        "envoy_cameraPermissionRequest_Header":
            MessageLookupByLibrary.simpleMessage("Permiso necesario"),
        "envoy_faq_answer_1": MessageLookupByLibrary.simpleMessage(
          "Envoy es una cartera móvil de Bitcoin y una aplicación complementaria a Passport, disponible en iOS y Android.",
        ),
        "envoy_faq_answer_10": MessageLookupByLibrary.simpleMessage(
          "No, cualquiera puede descargar, verificar e instalar manualmente firmware nuevo. Ver [[aquí]] para más información.",
        ),
        "envoy_faq_answer_11": MessageLookupByLibrary.simpleMessage(
          "Por supuesto, no hay límite a la cantidad de Passports que puedes gestionar o con los que interactuar utilizando Envoy.",
        ),
        "envoy_faq_answer_12": MessageLookupByLibrary.simpleMessage(
          "Sí, Envoy facilita la gestión de múltiples cuentas.",
        ),
        "envoy_faq_answer_13": MessageLookupByLibrary.simpleMessage(
          "Envoy se comunica principalmente a través de códigos QR, pero las actualizaciones de firmware se transmiten desde tu teléfono utilizando una tarjeta microSD. Passport incluye adaptadores de microSD para tu teléfono.",
        ),
        "envoy_faq_answer_14": MessageLookupByLibrary.simpleMessage(
          "Sí, simplemente ten en cuenta que cualquier información específica de la cartera, como las etiquetas de direcciones o de UTXO, no se copiará hacia o desde Envoy.",
        ),
        "envoy_faq_answer_15": MessageLookupByLibrary.simpleMessage(
          "Es posible, ya que la mayoría de las carteras de hardware que utilizan códigos QR se comunican de manera muy similar. Sin embargo, no es algo que esté explícitamente soportado. Como Envoy es de código abierto, ¡invitamos a otras carteras de hardware basadas en QR a que añadan el soporte!",
        ),
        "envoy_faq_answer_16": MessageLookupByLibrary.simpleMessage(
          "De momento, Envoy solo funciona con Bitcoin ‘onchain’. Planeamos soportar Lightning en el futuro.",
        ),
        "envoy_faq_answer_17": MessageLookupByLibrary.simpleMessage(
          "Cualquier persona que encuentre tu teléfono primero tendría que superar el código PIN del sistema operativo de tu teléfono o la autenticación biométrica para acceder a Envoy. En el improbable caso de que logre esto, el atacante podría enviar fondos desde tu Cartera Móvil de Envoy y ver la cantidad de Bitcoin almacenada en cualquier cuenta de Passport conectada. Sin embargo, estos fondos de Passport no estarían en peligro ya que cualquier transacción debe ser autorizada por el dispositivo Passport emparejado.",
        ),
        "envoy_faq_answer_18": MessageLookupByLibrary.simpleMessage(
          "Si se utiliza con un Passport, Envoy actúa como una cartera de ‘solo lectura’ conectada a tu cartera de hardware. Esto significa que Envoy puede preparar transacciones, pero son inútiles sin la autorización relevante, que solo Passport puede proporcionar. Passport es el \'almacenamiento en frío\', ¡y Envoy es simplemente la interfaz conectada a Internet! Si utilizas Envoy para crear una cartera móvil, donde la clave se almacena de forma segura en tu teléfono, esa cartera móvil no se consideraría almacenamiento en frío. Esto no tiene ningún efecto en la seguridad de las cuentas conectadas a Passport.",
        ),
        "envoy_faq_answer_19": MessageLookupByLibrary.simpleMessage(
          "Sí, Envoy puede conectarse a nodos personales utilizando los protocolos de servidor Electrum o Esplora. Para conectarte a tu propio servidor, escanea el código QR o escribe la URL proporcionada en la configuración de red en Envoy.",
        ),
        "envoy_faq_answer_2": MessageLookupByLibrary.simpleMessage(
          "Envoy está diseñada para ser la cartera de Bitcoin más fácil de utilizar, sin comprometer tu privacidad. Con las Copias de Seguridad Mágicas de Envoy, puedes configurar una cartera móvil de Bitcoin en 60 segundos, ¡sin palabras semilla y custodiada por ti! Los usuarios de Passport pueden conectar sus dispositivos a Envoy para una configuración fácil, actualizaciones de firmware y una experiencia sencilla de cartera de Bitcoin.",
        ),
        "envoy_faq_answer_20": MessageLookupByLibrary.simpleMessage(
          "Descargar e instalar Envoy no requiere ningún dato personal y Envoy puede conectarse a Internet a través de Tor, un protocolo que preserva la privacidad. Esto significa que Foundation no tiene forma de saber quién eres. Envoy también brinda a los usuarios más avanzados la capacidad de conectarse a su propio nodo de Bitcoin para eliminar cualquier dependencia de los servidores de Foundation por completo.",
        ),
        "envoy_faq_answer_21": MessageLookupByLibrary.simpleMessage(
          "Sí. A partir de la versión 1.4.0, Envoy permite hacer una selección completa de monedas, así como el \'etiquetado\' de monedas.",
        ),
        "envoy_faq_answer_22": MessageLookupByLibrary.simpleMessage(
          "En este momento Envoy no admite gastos por lotes (\"Batch spending\").",
        ),
        "envoy_faq_answer_23": MessageLookupByLibrary.simpleMessage(
          "Sí. A partir de la versión 1.4.0, Envoy permite personalizar la comisión de minería totalmente, y mantiene dos opciones rápidas de selección de comisión: ‘Estándar’ y ‘Más rápido’. \'Estándar\' tiene como objetivo finalizar tu transacción en un plazo de 60 minutos y \'Más rápido\' en unos 10 minutos. Estas son estimaciones basadas en la congestión de la red en el momento en que se construye la transacción y siempre se te mostrará el coste de cada una de las opciones antes de finalizar la transacción.",
        ),
        "envoy_faq_answer_24": MessageLookupByLibrary.simpleMessage(
          "¡Sí! A partir de la versión 1.7.0, ya puedes comprar Bitcoin en Envoy y hacer que se depositen automáticamente en tu cuenta móvil o en cualquier cuenta de Passport conectada. Solo tienes que hacer clic en el botón de compra de la pantalla principal de Cuentas.",
        ),
        "envoy_faq_answer_3": MessageLookupByLibrary.simpleMessage(
          "Envoy es una cartera de Bitcoin simple con funciones potentes de gestión de cuentas y privacidad, incluyendo Copias de Seguridad Mágicas. Usa Envoy junto con tu Passport para su configuración, actualizaciones de firmware y más.",
        ),
        "envoy_faq_answer_4": MessageLookupByLibrary.simpleMessage(
          "La Copia de Seguridad Mágica es la forma más fácil de configurar y hacer una copia de seguridad de una cartera móvil de Bitcoin. La Copia de Seguridad Mágica almacena la semilla de tu cartera móvil encriptada de extremo a extremo en tu Llavero iCloud o Copia de Seguridad de Android. Todos los datos de la aplicación están encriptados por tu semilla y se almacenan en los servidores de Foundation. ¡Configura tu cartera en 60 segundos y restáurala automáticamente si pierdes tu teléfono!",
        ),
        "envoy_faq_answer_5": MessageLookupByLibrary.simpleMessage(
          "Las Copias de Seguridad Mágicas son completamente opcionales para los usuarios que deseen utilizar Envoy como cartera móvil. Si prefieres gestionar tus propias palabras semilla y copias de seguridad de la cartera móvil, elige \'Configurar Semilla Manualmente\' en la etapa de configuración de la cartera.",
        ),
        "envoy_faq_answer_6": MessageLookupByLibrary.simpleMessage(
          "La Copia de Seguridad de Envoy contiene la configuración de la aplicación, información sobre la cuenta y etiquetas de las transacciones. El archivo está encriptado con las palabras semilla de tu cartera móvil. Para los usuarios que habiliten la Copia de Seguridad Mágica, toda esta información se almacena completamente encriptada en el servidor de Foundation. Los usuarios de Envoy que hayan decidido gestionar las palabras semilla de forma manual pueden descargar y almacenar su copia de seguridad donde deseen. Esto podría ser cualquiera, o múltiples, de las siguientes opciones: un teléfono, un servidor de nube personal, o algún dispositivo físico como una tarjeta microSD o un dispositivo de almacenamiento USB.",
        ),
        "envoy_faq_answer_7": MessageLookupByLibrary.simpleMessage(
          "No, las características principales de Envoy siempre serán gratuitas. En el futuro es posible que introduzcamos servicios o suscripciones opcionales de pago.",
        ),
        "envoy_faq_answer_8": MessageLookupByLibrary.simpleMessage(
          "Sí, al igual que todo lo que hacemos en Foundation, Envoy es completamente de código abierto. Envoy tiene la misma licencia [[GPLv3]] que nuestro Firmware de Passport. Para aquellos que deseen verificar nuestro código fuente, pueden hacer clic [[aquí]].",
        ),
        "envoy_faq_answer_9": MessageLookupByLibrary.simpleMessage(
          "No, nos enorgullecemos de garantizar que Passport sea compatible con tantas carteras de software diferentes como sea posible. Puedes ver nuestra lista completa, incluidos los tutoriales, [[aquí]].",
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
          "¿Qué es Envoy?",
        ),
        "envoy_faq_question_10": MessageLookupByLibrary.simpleMessage(
          "¿Tengo que usar Envoy para actualizar el firmware de Passport?",
        ),
        "envoy_faq_question_11": MessageLookupByLibrary.simpleMessage(
          "¿Puedo gestionar más de un Passport con Envoy?",
        ),
        "envoy_faq_question_12": MessageLookupByLibrary.simpleMessage(
          "¿Puedo gestionar varias cuentas desde un único Passport?",
        ),
        "envoy_faq_question_13": MessageLookupByLibrary.simpleMessage(
          "¿Cómo se comunica Envoy con Passport?",
        ),
        "envoy_faq_question_14": MessageLookupByLibrary.simpleMessage(
          "¿Puedo usar Envoy en paralelo con otro software como Sparrow Wallet?",
        ),
        "envoy_faq_question_15": MessageLookupByLibrary.simpleMessage(
          "¿Puedo gestionar otras carteras de hardware con Envoy?",
        ),
        "envoy_faq_question_16": MessageLookupByLibrary.simpleMessage(
          "¿Es Envoy compatible con la Lightning Network?",
        ),
        "envoy_faq_question_17": MessageLookupByLibrary.simpleMessage(
          "¿Qué pasa si pierdo mi teléfono con Envoy instalado?",
        ),
        "envoy_faq_question_18": MessageLookupByLibrary.simpleMessage(
          "¿Se considera Envoy ‘Almacenamiento en Frío’?",
        ),
        "envoy_faq_question_19": MessageLookupByLibrary.simpleMessage(
          "¿Puedo conectar Envoy a mi propio nodo Bitcoin?",
        ),
        "envoy_faq_question_2": MessageLookupByLibrary.simpleMessage(
          "¿Por qué debería utilizar Envoy?",
        ),
        "envoy_faq_question_20": MessageLookupByLibrary.simpleMessage(
          "¿Cómo protege Envoy mi privacidad?",
        ),
        "envoy_faq_question_21": MessageLookupByLibrary.simpleMessage(
          "¿Ofrece Envoy un control de monedas?",
        ),
        "envoy_faq_question_22": MessageLookupByLibrary.simpleMessage(
          "¿Admite Envoy el envío por lotes?",
        ),
        "envoy_faq_question_23": MessageLookupByLibrary.simpleMessage(
          "¿Permite Envoy la selección de comisiones de minería personalizadas?",
        ),
        "envoy_faq_question_24": MessageLookupByLibrary.simpleMessage(
          "¿Puedo comprar Bitcoin en Envoy?",
        ),
        "envoy_faq_question_3": MessageLookupByLibrary.simpleMessage(
          "¿Qué puede hacer Envoy?",
        ),
        "envoy_faq_question_4": MessageLookupByLibrary.simpleMessage(
          "¿Qué es la Copia de Seguridad Mágica de Envoy?",
        ),
        "envoy_faq_question_5": MessageLookupByLibrary.simpleMessage(
          "¿Tengo que utilizar una Copia de Seguridad Mágica de Envoy?",
        ),
        "envoy_faq_question_6": MessageLookupByLibrary.simpleMessage(
          "¿Qué es la Copia de Seguridad de Envoy?",
        ),
        "envoy_faq_question_7": MessageLookupByLibrary.simpleMessage(
          "¿Tengo que pagar por Envoy?",
        ),
        "envoy_faq_question_8": MessageLookupByLibrary.simpleMessage(
          "¿Es Envoy de Código Abierto?",
        ),
        "envoy_faq_question_9": MessageLookupByLibrary.simpleMessage(
          "¿Tengo que utilizar Envoy para realizar transacciones con Passport?",
        ),
        "envoy_fw_fail_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy no pudo copiar el firmware en la tarjeta microSD.",
        ),
        "envoy_fw_fail_subheading": MessageLookupByLibrary.simpleMessage(
          "Asegúrate de que la tarjeta microSD esté insertada correctamente en el teléfono e inténtalo de nuevo. Si esto no funciona, el firmware puede descargarse desde nuestro [[GitHub]].",
        ),
        "envoy_fw_intro_cta": MessageLookupByLibrary.simpleMessage(
          "Descargar Firmware",
        ),
        "envoy_fw_intro_heading": MessageLookupByLibrary.simpleMessage(
          "A continuación, actualicemos el firmware de Passport",
        ),
        "envoy_fw_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Envoy te permite actualizar Passport desde tu teléfono utilizando el adaptador microSD incluido.\n\nLos usuarios avanzados pueden descargar su propio firmware [[desde aquí]] y verificarlo en un ordenador.",
        ),
        "envoy_fw_ios_instructions_heading":
            MessageLookupByLibrary.simpleMessage(
          "Permitir que Envoy acceda a la tarjeta microSD",
        ),
        "envoy_fw_ios_instructions_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Permite a Envoy copiar archivos en la tarjeta microSD. Pulsa Explorar, luego PASSPORT-SD y después Abrir.",
        ),
        "envoy_fw_microsd_fails_cta2": MessageLookupByLibrary.simpleMessage(
          "Descargar desde Github",
        ),
        "envoy_fw_microsd_fails_heading": MessageLookupByLibrary.simpleMessage(
          "Lo sentimos, no podemos obtener la actualización de firmware en este momento.",
        ),
        "envoy_fw_microsd_heading": MessageLookupByLibrary.simpleMessage(
          "Inserta la tarjeta microSD en el teléfono",
        ),
        "envoy_fw_microsd_subheading": MessageLookupByLibrary.simpleMessage(
          "Mete el adaptador de tarjeta microSD provisto en tu teléfono, y después inserta la tarjeta microSD en el adaptador.",
        ),
        "envoy_fw_passport_heading": MessageLookupByLibrary.simpleMessage(
          "Extrae la tarjeta microSD e insértala en Passport",
        ),
        "envoy_fw_passport_onboarded_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Mete la tarjeta microSD en Passport y ve a Settings -> Firmware -> Update Firmware.\n\nAsegúrate de que Passport tenga una carga adecuada de la batería antes de realizar esta operación.",
        ),
        "envoy_fw_passport_subheading": MessageLookupByLibrary.simpleMessage(
          "Mete la tarjeta microSD en Passport y luego sigue las instrucciones. \n\nAsegúrate de que Passport tenga una carga adecuada de la batería antes de realizar esta operación.",
        ),
        "envoy_fw_progress_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy está copiando el firmware en la\ntarjeta microSD",
        ),
        "envoy_fw_progress_subheading": MessageLookupByLibrary.simpleMessage(
          "Esto puede tardar unos segundos. Por favor, no extraigas la tarjeta microSD.",
        ),
        "envoy_fw_success_heading": MessageLookupByLibrary.simpleMessage(
          "El firmware se copió correctamente en la\ntarjeta microSD",
        ),
        "envoy_fw_success_subheading": MessageLookupByLibrary.simpleMessage(
          "Asegúrate de utilizar la función de Expulsar tarjeta SD de tu administrador de archivos antes de sacar la tarjeta microSD del teléfono.",
        ),
        "envoy_fw_success_subheading_ios": MessageLookupByLibrary.simpleMessage(
          "El firmware más reciente se ha copiado en la tarjeta microSD y está listo para aplicarse a Passport.",
        ),
        "envoy_pin_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Escribe un PIN de 6 a 12 dígitos en tu Passport",
        ),
        "envoy_pin_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Passport siempre te pedirá el PIN al encender. Recomendamos usar un PIN único y anotarlo.\n\nSi olvidas tu PIN, no hay forma de recuperar Passport y el dispositivo quedará permanentemente inutilizable.",
        ),
        "envoy_pp_new_seed_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "Ahora, crea una copia de seguridad encriptada de tu semilla",
        ),
        "envoy_pp_new_seed_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport hará una copia de seguridad de tu semilla y de la configuración del dispositivo en una tarjeta microSD encriptada.",
        ),
        "envoy_pp_new_seed_heading": MessageLookupByLibrary.simpleMessage(
          "En Passport, selecciona \nCreate New Seed",
        ),
        "envoy_pp_new_seed_subheading": MessageLookupByLibrary.simpleMessage(
          "Avalanche Noise Source de Passport, un generador de números verdaderamente aleatorios de código abierto, ayuda a crear una semilla fuerte.",
        ),
        "envoy_pp_new_seed_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Enhorabuena, tu nueva semilla ha sido creada",
        ),
        "envoy_pp_new_seed_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "A continuación, conectaremos Envoy y Passport.",
        ),
        "envoy_pp_restore_backup_heading": MessageLookupByLibrary.simpleMessage(
          "En Passport, selecciona\nRestore Backup",
        ),
        "envoy_pp_restore_backup_password_heading":
            MessageLookupByLibrary.simpleMessage(
          "Desencripta tu Copia de Seguridad",
        ),
        "envoy_pp_restore_backup_password_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Para desencriptar la copia de seguridad, introduce el código de 20 dígitos que se mostró al crear la copia de seguridad.\n\nSi has perdido u olvidado este código, puedes restaurar tu cartera utilizando las palabras semilla en su lugar.",
        ),
        "envoy_pp_restore_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Utiliza esta función para restaurar Passport utilizando una copia de seguridad microSD encriptada de otro Passport.\n\nNecesitarás la contraseña para desencriptar la copia de seguridad.",
        ),
        "envoy_pp_restore_backup_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Tu Copia de Seguridad se ha restaurado con éxito",
        ),
        "envoy_pp_restore_seed_heading": MessageLookupByLibrary.simpleMessage(
          "En Passport, selecciona\nRestore Seed",
        ),
        "envoy_pp_restore_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Usa esta función para restaurar una semilla de 12 o 24 palabras.",
        ),
        "envoy_pp_restore_seed_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Tu semilla ha sido restaurada con éxito",
        ),
        "envoy_pp_setup_intro_cta1": MessageLookupByLibrary.simpleMessage(
          "Crear Nueva Semilla",
        ),
        "envoy_pp_setup_intro_cta2": MessageLookupByLibrary.simpleMessage(
          "Usar Semilla",
        ),
        "envoy_pp_setup_intro_cta3": MessageLookupByLibrary.simpleMessage(
          "Restaurar Copia de Seguridad",
        ),
        "envoy_pp_setup_intro_heading": MessageLookupByLibrary.simpleMessage(
          "¿Cómo te gustaría configurar tu Passport?",
        ),
        "envoy_pp_setup_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Con tu nuevo Passport, crea una semilla, restaura una cartera con palabras semilla o una copia de seguridad de otro Passport.",
        ),
        "envoy_scv_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Primero, asegurémonos de que tu Passport es seguro",
        ),
        "envoy_scv_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Este test de seguridad garantizará que tu Passport no haya sido manipulado durante el envío.",
        ),
        "envoy_scv_result_error_heading": MessageLookupByLibrary.simpleMessage(
          "No se Puede Conectar",
        ),
        "envoy_scv_result_error_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no pudo contactar con el servidor del test de seguridad. Comprueba tu conexión y reinténtalo.",
        ),
        "envoy_scv_result_fail_cta1": MessageLookupByLibrary.simpleMessage(
          "Contáctanos",
        ),
        "envoy_scv_result_fail_heading": MessageLookupByLibrary.simpleMessage(
          "Tu Passport puede ser inseguro",
        ),
        "envoy_scv_result_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no pudo validar la seguridad de tu Passport. Ponte en contacto con nosotros para obtener ayuda.",
        ),
        "envoy_scv_result_ok_heading": MessageLookupByLibrary.simpleMessage(
          "Tu Passport es seguro",
        ),
        "envoy_scv_result_ok_subheading": MessageLookupByLibrary.simpleMessage(
          "A continuación, crea un PIN para proteger tu Passport",
        ),
        "envoy_scv_scan_qr_heading": MessageLookupByLibrary.simpleMessage(
          "A continuación, escanea el código QR en la pantalla de Passport",
        ),
        "envoy_scv_scan_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "Este código QR completa la validación y comparte cierta información del Passport con Envoy.",
        ),
        "envoy_scv_show_qr_heading": MessageLookupByLibrary.simpleMessage(
          "En Passport, selecciona Envoy App y escanea este código QR",
        ),
        "envoy_scv_show_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "Este código QR contiene información para validar y configurar.",
        ),
        "envoy_support_community": MessageLookupByLibrary.simpleMessage(
          "COMUNIDAD",
        ),
        "envoy_support_documentation": MessageLookupByLibrary.simpleMessage(
          "Documentación",
        ),
        "envoy_support_email": MessageLookupByLibrary.simpleMessage("Email"),
        "envoy_support_telegram":
            MessageLookupByLibrary.simpleMessage("Telegram"),
        "envoy_welcome_screen_cta1": MessageLookupByLibrary.simpleMessage(
          "Activar Copia Mágica",
        ),
        "envoy_welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "Configurar Semilla Manualmente",
        ),
        "envoy_welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Crear Nueva Cartera",
        ),
        "envoy_welcome_screen_subheading": MessageLookupByLibrary.simpleMessage(
          "Para una configuración fluida, recomendamos habilitar la [[Copia de Seguridad Mágica]].\n\nLos usuarios avanzados pueden crear o restaurar manualmente una semilla.",
        ),
        "erase_wallet_with_balance_modal_CTA1":
            MessageLookupByLibrary.simpleMessage("Volver a mis Cuentas"),
        "erase_wallet_with_balance_modal_CTA2":
            MessageLookupByLibrary.simpleMessage("Eliminar Cuentas aun así"),
        "erase_wallet_with_balance_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Por favor, vacía tus Cuentas antes de eliminar la Cartera Envoy. \nVe a Copias de seguridad > Borrar Carteras y Copias de Seguridad una vez que lo hayas hecho.",
        ),
        "exploreAddresses_listFilter_unused":
            MessageLookupByLibrary.simpleMessage(
          "Sin utilizar",
        ),
        "exploreAddresses_listFilter_used":
            MessageLookupByLibrary.simpleMessage(
          "Utilizadas",
        ),
        "exploreAddresses_listFilter_zeroBalance":
            MessageLookupByLibrary.simpleMessage("Saldo 0"),
        "exploreAddresses_listModal_backToList":
            MessageLookupByLibrary.simpleMessage("Volver a la Lista"),
        "exploreAddresses_listModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Esta dirección se ha utilizado al menos una vez. Cuando recibas Bitcoin, es una buena práctica de privacidad utilizar una nueva dirección.",
        ),
        "exploreAddresses_listModal_showAddress":
            MessageLookupByLibrary.simpleMessage("Mostrar Dirección"),
        "exploreAddresses_list_header": MessageLookupByLibrary.simpleMessage(
          "Explorar Direcciones",
        ),
        "exploreAddresses_qr_derivationPath":
            MessageLookupByLibrary.simpleMessage(
          "Ruta de Derivación",
        ),
        "exploreAddresses_qr_header": m5,
        "exploreAddresses_qr_warningReused":
            MessageLookupByLibrary.simpleMessage(
          "Esta dirección ya se ha utilizado. Evita reutilizar direcciones por privacidad.",
        ),
        "exploreAddresses_searchError_continueSearching":
            MessageLookupByLibrary.simpleMessage("Seguir Buscando"),
        "exploreAddresses_searchError_notFound": m6,
        "exploreAdresses_activityOptions_deleteAccount":
            MessageLookupByLibrary.simpleMessage("Eliminar Cuenta"),
        "exploreAdresses_activityOptions_editAccountName":
            MessageLookupByLibrary.simpleMessage("Editar Nombre de Cuenta"),
        "exploreAdresses_activityOptions_exploreAddresses":
            MessageLookupByLibrary.simpleMessage("Explorar Direcciones"),
        "exploreAdresses_activityOptions_showDescriptor":
            MessageLookupByLibrary.simpleMessage("Mostrar Descriptor"),
        "exploreAdresses_activityOptions_signMessage":
            MessageLookupByLibrary.simpleMessage("Firmar Mensaje"),
        "export_backup_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "Este archivo encriptado contiene datos útiles de la cartera, como etiquetas, cuentas y configuración.\nEste archivo está encriptado con la Semilla de tu Cartera Móvil. Asegúrate de que tienes copias de seguridad seguras de tu semilla. ",
        ),
        "export_backup_send_CTA1": MessageLookupByLibrary.simpleMessage(
          "Descargar Copia de Seguridad",
        ),
        "export_backup_send_CTA2": MessageLookupByLibrary.simpleMessage(
          "Descartar",
        ),
        "export_seed_modal_12_words_CTA2": MessageLookupByLibrary.simpleMessage(
          "Ver como Código QR",
        ),
        "export_seed_modal_QR_code_CTA2": MessageLookupByLibrary.simpleMessage(
          "Ver Semilla",
        ),
        "export_seed_modal_QR_code_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Para usar este código QR en Envoy en un teléfono nuevo, ve a Configurar Cartera Envoy > Recuperar Copia de Seguridad Mágica > Recuperar con código QR",
        ),
        "export_seed_modal_QR_code_subheading_passphrase":
            MessageLookupByLibrary.simpleMessage(
          "Esta semilla está protegida por una Passphrase. Necesitas las palabras semilla y la Passphrase para recuperar tus fondos.",
        ),
        "export_seed_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "La siguiente pantalla muestra información altamente confidencial.\n\nCualquier persona con acceso a estos datos puede robar tus Bitcoin. Procede con extrema precaución.",
        ),
        "filter_sortBy_aToZ": MessageLookupByLibrary.simpleMessage("A a Z"),
        "filter_sortBy_highest": MessageLookupByLibrary.simpleMessage(
          "Valor más alto",
        ),
        "filter_sortBy_lowest": MessageLookupByLibrary.simpleMessage(
          "Valor más bajo",
        ),
        "filter_sortBy_newest": MessageLookupByLibrary.simpleMessage(
          "Más recientes primero",
        ),
        "filter_sortBy_oldest": MessageLookupByLibrary.simpleMessage(
          "Más antiguos primero",
        ),
        "filter_sortBy_zToA": MessageLookupByLibrary.simpleMessage("Z a A"),
        "finalize_catchAll_backUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
          "Respaldar Clave Maestra",
        ),
        "finalize_catchAll_backingUpMasterKey":
            MessageLookupByLibrary.simpleMessage("Respaldando Clave Maestra"),
        "finalize_catchAll_connectAccount":
            MessageLookupByLibrary.simpleMessage(
          "Conectar Cuenta",
        ),
        "finalize_catchAll_connectingAccount":
            MessageLookupByLibrary.simpleMessage(
          "Conectando Cuenta",
        ),
        "finalize_catchAll_creatingPin": MessageLookupByLibrary.simpleMessage(
          "Creando PIN",
        ),
        "finalize_catchAll_header": MessageLookupByLibrary.simpleMessage(
          "Continúa en Passport Prime",
        ),
        "finalize_catchAll_masterKeyBackedUp":
            MessageLookupByLibrary.simpleMessage(
          "Clave Maestra Respaldada",
        ),
        "finalize_catchAll_masterKeySetUp":
            MessageLookupByLibrary.simpleMessage(
          "Clave Maestra Configurada",
        ),
        "finalize_catchAll_pinCreated": MessageLookupByLibrary.simpleMessage(
          "PIN creado",
        ),
        "finalize_catchAll_setUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
          "Configurar Clave Maestra",
        ),
        "finalize_catchAll_settingUpMasterKey":
            MessageLookupByLibrary.simpleMessage("Configurando Clave Maestra"),
        "finish_connectedSuccess_content": MessageLookupByLibrary.simpleMessage(
          "¡Envoy está configurado y listo para tus Bitcoin!",
        ),
        "finish_connectedSuccess_header": MessageLookupByLibrary.simpleMessage(
          "Cartera Conectada con Éxito",
        ),
        "firmware_connectionModalCancelUpdate_cancelUpdate":
            MessageLookupByLibrary.simpleMessage("Cancelar Actualización"),
        "firmware_connectionModalCancelUpdate_content":
            MessageLookupByLibrary.simpleMessage(
          "Esto cancelará la actualización del firmware. Passport Prime permanecerá en la versión actual.",
        ),
        "firmware_connectionModalCancelUpdate_header":
            MessageLookupByLibrary.simpleMessage("¿Cancelar Actualización?"),
        "firmware_downloadingUpdate_aboutOneMin":
            MessageLookupByLibrary.simpleMessage("Queda aproximadamente 1 min"),
        "firmware_downloadingUpdate_downloaded":
            MessageLookupByLibrary.simpleMessage("Actualización Descargada"),
        "firmware_downloadingUpdate_estimating":
            MessageLookupByLibrary.simpleMessage("Estimando tiempo restante…"),
        "firmware_downloadingUpdate_header":
            MessageLookupByLibrary.simpleMessage(
          "Descargando Actualización",
        ),
        "firmware_downloadingUpdate_timeRemaining": m7,
        "firmware_downloadingUpdate_transferring":
            MessageLookupByLibrary.simpleMessage(
                "Transfiriendo a Passport Prime"),
        "firmware_rebootReconnect_content":
            MessageLookupByLibrary.simpleMessage(
          "Cuando Passport Prime se reinicie, sigue las instrucciones de tu Passport para emparejarlo con Envoy. Escanea el código QR cuando aparezca.",
        ),
        "firmware_rebootSetup_content": MessageLookupByLibrary.simpleMessage(
          "Cuando Passport Prime se reinicie, tendrás que empezar la configuración desde el principio. Sigue las instrucciones de tu Passport y luego escanea el código QR de su pantalla.",
        ),
        "firmware_rebootSetup_header": MessageLookupByLibrary.simpleMessage(
          "Configurar Passport Prime",
        ),
        "firmware_updateAvailable_content2": m8,
        "firmware_updateAvailable_estimatedUpdateTime": m9,
        "firmware_updateAvailable_header": MessageLookupByLibrary.simpleMessage(
          "Actualización Disponible",
        ),
        "firmware_updateAvailable_whatsNew": m10,
        "firmware_updateError_downloadFailed":
            MessageLookupByLibrary.simpleMessage(
          "Error al Descargar",
        ),
        "firmware_updateError_header": MessageLookupByLibrary.simpleMessage(
          "Actualización Fallida",
        ),
        "firmware_updateError_installFailed":
            MessageLookupByLibrary.simpleMessage(
          "Error al Instalar",
        ),
        "firmware_updateError_receivingFailed":
            MessageLookupByLibrary.simpleMessage("Error en la Transferencia"),
        "firmware_updateError_verifyFailed":
            MessageLookupByLibrary.simpleMessage(
          "Error en la Verificación",
        ),
        "firmware_updateModalConnectionLostToast_unableToReconnect":
            MessageLookupByLibrary.simpleMessage(
          "No se puede reconectar con Passport Prime.",
        ),
        "firmware_updateModalConnectionLost_exit":
            MessageLookupByLibrary.simpleMessage("Salir de Inicialización"),
        "firmware_updateModalConnectionLost_header":
            MessageLookupByLibrary.simpleMessage("Conexión Perdida"),
        "firmware_updateModalConnectionLost_reconnecting":
            MessageLookupByLibrary.simpleMessage("Reconectando…"),
        "firmware_updateModalConnectionLost_tryToReconnect":
            MessageLookupByLibrary.simpleMessage("Reintentar Conexión"),
        "firmware_updateSuccess_content1": m11,
        "firmware_updateSuccess_content2": MessageLookupByLibrary.simpleMessage(
          "Continúa con la configuración en Passport Prime.",
        ),
        "firmware_updateSuccess_header": MessageLookupByLibrary.simpleMessage(
          "Actualización Completada",
        ),
        "firmware_updatingDownload_content":
            MessageLookupByLibrary.simpleMessage(
          "Mantén ambos dispositivos cerca.",
        ),
        "firmware_updatingDownload_downloading":
            MessageLookupByLibrary.simpleMessage("Descargando Actualización"),
        "firmware_updatingDownload_header":
            MessageLookupByLibrary.simpleMessage(
          "Actualizando",
        ),
        "firmware_updatingDownload_transfer":
            MessageLookupByLibrary.simpleMessage(
          "Transferir a Passport Prime",
        ),
        "firmware_updatingPrime_content2": MessageLookupByLibrary.simpleMessage(
          "La configuración se reanudará después de que Passport Prime se haya reiniciado.",
        ),
        "firmware_updatingPrime_installUpdate":
            MessageLookupByLibrary.simpleMessage("Instalar Actualización"),
        "firmware_updatingPrime_installingUpdate":
            MessageLookupByLibrary.simpleMessage("Instalando Actualización"),
        "firmware_updatingPrime_primeRestarting":
            MessageLookupByLibrary.simpleMessage("Passport Prime se reinicia"),
        "firmware_updatingPrime_restartPrime":
            MessageLookupByLibrary.simpleMessage(
          "Reiniciar Passport Prime",
        ),
        "firmware_updatingPrime_updateInstalled":
            MessageLookupByLibrary.simpleMessage("Versión Instalada"),
        "firmware_updatingPrime_verified": MessageLookupByLibrary.simpleMessage(
          "Versión Verificada",
        ),
        "firmware_updatingPrime_verifying":
            MessageLookupByLibrary.simpleMessage(
          "Verificando Actualización",
        ),
        "header_buyBitcoin": MessageLookupByLibrary.simpleMessage(
          "Comprar Bitcoin",
        ),
        "header_chooseAccount": MessageLookupByLibrary.simpleMessage(
          "ELIGE UNA CUENTA",
        ),
        "hide_amount_first_time_text": MessageLookupByLibrary.simpleMessage(
          "Desliza para mostrar u ocultar tu saldo.",
        ),
        "hot_wallet_accounts_creation_done_text_explainer":
            MessageLookupByLibrary.simpleMessage(
          "Pulsa la tarjeta de arriba para recibir Bitcoin.",
        ),
        "hot_wallet_accounts_creation_done_text_explainer_more_than_1_accnt":
            MessageLookupByLibrary.simpleMessage(
          "Pulsa cualquier tarjeta de arriba para recibir Bitcoin.",
        ),
        "invalid_qr_heading": MessageLookupByLibrary.simpleMessage(
          "Código QR No Válido",
        ),
        "invalid_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "El código QR no contiene una transacción Bitcoin válida (PSBT). Revísalo e inténtalo de nuevo.",
        ),
        "launch_screen_faceID_fail_CTA": MessageLookupByLibrary.simpleMessage(
          "Intentar de Nuevo",
        ),
        "launch_screen_faceID_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Error de Autenticación",
        ),
        "launch_screen_faceID_fail_subheading":
            MessageLookupByLibrary.simpleMessage("Inténtalo de nuevo"),
        "launch_screen_lockedout_heading": MessageLookupByLibrary.simpleMessage(
          "Bloqueado",
        ),
        "launch_screen_lockedout_wait_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Autenticación biométrica desactivada. Cierra Envoy, espera 30 segundos e inténtalo de nuevo.",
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
          "Los filtros ocultan todos los resultados.\nModifica o restablece los filtros para ver más.",
        ),
        "learning_center_filter_all":
            MessageLookupByLibrary.simpleMessage("Todos"),
        "learning_center_results_title": MessageLookupByLibrary.simpleMessage(
          "Resultados",
        ),
        "learning_center_search_input": MessageLookupByLibrary.simpleMessage(
          "Buscar...",
        ),
        "learning_center_title_blog":
            MessageLookupByLibrary.simpleMessage("Blog"),
        "learning_center_title_faq": MessageLookupByLibrary.simpleMessage(
          "Preguntas frecuentes",
        ),
        "learning_center_title_video": MessageLookupByLibrary.simpleMessage(
          "Vídeos",
        ),
        "learningcenter_status_read":
            MessageLookupByLibrary.simpleMessage("Leído"),
        "learningcenter_status_watched": MessageLookupByLibrary.simpleMessage(
          "Visto",
        ),
        "magic_setup_generate_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "Encriptando Copia de Seguridad",
        ),
        "magic_setup_generate_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está encriptando tu copia de seguridad.\n\nEsta copia de seguridad contiene datos útiles de la cartera como etiquetas, notas, cuentas y configuración.",
        ),
        "magic_setup_generate_envoy_key_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está creando una semilla de cartera Bitcoin de forma segura, que se almacenará encriptada de extremo a extremo en tu copia de seguridad de Android.",
        ),
        "magic_setup_generate_envoy_key_heading":
            MessageLookupByLibrary.simpleMessage("Creando Semilla Envoy"),
        "magic_setup_generate_envoy_key_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está creando una semilla de cartera Bitcoin de forma segura, que se almacenará encriptada de extremo a extremo en tu Llavero iCloud.",
        ),
        "magic_setup_recovery_fail_Android_CTA1":
            MessageLookupByLibrary.simpleMessage("Reintentar"),
        "magic_setup_recovery_fail_Android_CTA2":
            MessageLookupByLibrary.simpleMessage("Recuperar con Código QR"),
        "magic_setup_recovery_fail_Android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede encontrar una Copia de Seguridad Mágica.\n\nPor favor, confirma que has iniciado sesión con la cuenta de Google correcta y que has restaurado la última copia de seguridad de tu dispositivo.",
        ),
        "magic_setup_recovery_fail_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "Copia de Seguridad Mágica No Encontrada",
        ),
        "magic_setup_recovery_fail_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede localizar una Copia de Seguridad Mágica en los servidores de Foundation.\n\nAsegúrate de que estás recuperando una cartera que anteriormente usaba la Copia de Seguridad Mágica.",
        ),
        "magic_setup_recovery_fail_connectivity_heading":
            MessageLookupByLibrary.simpleMessage("Error de Conexión"),
        "magic_setup_recovery_fail_connectivity_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede conectarse a los servidores de Foundation para recuperar los datos de tu Copia de Seguridad Mágica.\n\nPuedes volver a intentarlo, importar tu propio archivo de Copia de Seguridad de Envoy o continuar sin copia de seguridad.",
        ),
        "magic_setup_recovery_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Recuperación Fallida",
        ),
        "magic_setup_recovery_fail_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede encontrar una Copia de Seguridad Mágica.\n\nConfirma que has iniciado sesión con la cuenta de Apple correcta y que has restaurado tu última copia de seguridad de iCloud.",
        ),
        "magic_setup_recovery_retry_header":
            MessageLookupByLibrary.simpleMessage(
          "Recuperando tu cartera Envoy",
        ),
        "magic_setup_send_backup_to_envoy_server_heading":
            MessageLookupByLibrary.simpleMessage("Subiendo Copia de Seguridad"),
        "magic_setup_send_backup_to_envoy_server_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está subiendo la copia de seguridad encriptada de tu cartera a los servidores de Foundation.\n\nComo la copia de seguridad está encriptada de extremo a extremo, Foundation no tiene acceso a la copia de seguridad ni conocimiento de su contenido.",
        ),
        "magic_setup_tutorial_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La forma más fácil de crear una cartera nueva de Bitcoin manteniendo tu soberanía.\n\nLa Copia de Seguridad Mágica guarda automáticamente tu cartera y configuración en la Copia de Seguridad de Android, 100% encriptada de extremo a extremo. \n\n[[Más información]].",
        ),
        "magic_setup_tutorial_heading": MessageLookupByLibrary.simpleMessage(
          "Copias Mágicas",
        ),
        "magic_setup_tutorial_ios_CTA1": MessageLookupByLibrary.simpleMessage(
          "Crear Copia Mágica",
        ),
        "magic_setup_tutorial_ios_CTA2": MessageLookupByLibrary.simpleMessage(
          "Recuperar Copia Mágica",
        ),
        "magic_setup_tutorial_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La forma más fácil de crear una cartera nueva de Bitcoin manteniendo tu soberanía.\n\nLa Copia de Seguridad Mágica guarda automáticamente tu cartera y configuración en tu Llavero iCloud, 100% encriptada de extremo a extremo. \n\n[[Más información]].",
        ),
        "magic_setup_upload_failed_heading":
            MessageLookupByLibrary.simpleMessage(
          "Error al Subir la Copia",
        ),
        "magic_setup_upload_failed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Tu cartera está en este dispositivo. Puedes subir la copia más tarde en Ajustes.",
        ),
        "manage_account_address_card_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy generará una nueva dirección cuando se use la de abajo.",
        ),
        "manage_account_address_heading": MessageLookupByLibrary.simpleMessage(
          "DETALLES DE CUENTA",
        ),
        "manage_account_descriptor_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Asegúrate de no compartir este descriptor a menos que quieras que tus transacciones sean públicas.",
        ),
        "manage_account_menu_editAccountName":
            MessageLookupByLibrary.simpleMessage(
          "RENOMBRAR CUENTA",
        ),
        "manage_account_menu_showDescriptor":
            MessageLookupByLibrary.simpleMessage(
          "MOSTRAR DESCRIPTOR",
        ),
        "manage_account_remove_heading": MessageLookupByLibrary.simpleMessage(
          "¿Estás seguro?",
        ),
        "manage_account_remove_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Esto solo elimina la cuenta de Envoy.",
        ),
        "manage_account_rename_heading": MessageLookupByLibrary.simpleMessage(
          "Renombrar Cuenta",
        ),
        "manage_deviceDetailsModalDisconnectExistingPassport_content":
            MessageLookupByLibrary.simpleMessage(
          "En la versión actual, Envoy solo admite una conexión con Passport Prime.\nEsto cambiará en una próxima actualización, pero por ahora debes desconectar tu Passport Prime actual antes de configurar uno nuevo.",
        ),
        "manage_deviceDetailsModalDisconnectExistingPassport_disconnect":
            MessageLookupByLibrary.simpleMessage("Desconectar"),
        "manage_deviceDetailsModalDisconnectExistingPassport_header":
            MessageLookupByLibrary.simpleMessage("Desvincular Prime Existente"),
        "manage_deviceDetailsReconnectQL_reconnect":
            MessageLookupByLibrary.simpleMessage("Reconectar QuantumLink"),
        "manage_deviceDetailsUnpairedModalWarning_content":
            MessageLookupByLibrary.simpleMessage(
          "La conexión QuantumLink de tu Passport Prime {0} ya no está disponible. Si has borrado el dispositivo o desvinculado Envoy hace poco, es normal. Si no, contacta con soporte.\nEnvoy eliminará este dispositivo de la lista de accesorios Bluetooth de tu teléfono.",
        ),
        "manage_deviceDetailsUnpairedModalWarning_header":
            MessageLookupByLibrary.simpleMessage("QuantumLink Desconectado"),
        "manage_deviceDetailsUnpairedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime {0} se ha desvinculado. Envoy ahora eliminará el dispositivo de la lista de accesorios Bluetooth de tu teléfono.",
        ),
        "manage_deviceDetailsUnpairedModal_header":
            MessageLookupByLibrary.simpleMessage("Passport Desvinculado"),
        "manage_deviceDetailsUnpaired_pairAgain":
            MessageLookupByLibrary.simpleMessage("Emparejar de Nuevo"),
        "manage_device_deletePassportWarning":
            MessageLookupByLibrary.simpleMessage(
          "¿Estás seguro de que quieres desvincular Passport?\nEsto eliminará el dispositivo de Envoy junto con todas las cuentas conectadas.",
        ),
        "manage_device_details_QuantumLink":
            MessageLookupByLibrary.simpleMessage(
          "QuantumLink",
        ),
        "manage_device_details_active": MessageLookupByLibrary.simpleMessage(
          "Activo",
        ),
        "manage_device_details_devicePaired":
            MessageLookupByLibrary.simpleMessage(
          "Emparejado",
        ),
        "manage_device_details_deviceSerial":
            MessageLookupByLibrary.simpleMessage(
          "Número de serie",
        ),
        "manage_device_details_disconnected":
            MessageLookupByLibrary.simpleMessage(
          "Desconectado",
        ),
        "manage_device_details_heading": MessageLookupByLibrary.simpleMessage(
          "DETALLES DEL DISPOSITIVO",
        ),
        "manage_device_details_inactive": MessageLookupByLibrary.simpleMessage(
          "Inactivo",
        ),
        "manage_device_details_menu_disconnectDevice":
            MessageLookupByLibrary.simpleMessage("Desconectar"),
        "manage_device_details_menu_editDevice":
            MessageLookupByLibrary.simpleMessage(
                "Editar Nombre de Dispositivo"),
        "manage_device_details_menu_unpairPassport":
            MessageLookupByLibrary.simpleMessage("Desvincular Passport"),
        "manage_device_details_unpaired": MessageLookupByLibrary.simpleMessage(
          "Desvinculado",
        ),
        "manage_device_rename_modal_connectionRequired":
            MessageLookupByLibrary.simpleMessage(
          "Conéctate a Passport Prime e inténtalo de nuevo.",
        ),
        "manage_device_rename_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "Renombrar Passport",
        ),
        "manualToggleOnSeed_toastHeading_failedText":
            MessageLookupByLibrary.simpleMessage(
          "Error al hacer copia de seguridad. Inténtalo de nuevo más tarde.",
        ),
        "manual_coin_preselection_dialog_description":
            MessageLookupByLibrary.simpleMessage(
          "Esto descartará cualquier cambio en la selección de monedas. ¿Quieres continuar?",
        ),
        "manual_onboardDisableMB_magicBackupDetected_heading":
            MessageLookupByLibrary.simpleMessage("Cartera Existente Detectada"),
        "manual_onboardDisableMB_magicBackupDetected_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy encontró una cartera existente en tu nube personal y la recuperará ahora. Para desactivar la Copia de Seguridad Mágica o borrar esta cartera permanentemente, visita el menú de copias de seguridad.",
        ),
        "manual_setup_change_from_magic_header":
            MessageLookupByLibrary.simpleMessage(
          "Copia de Seguridad Mágica desactivada",
        ),
        "manual_setup_change_from_magic_modal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Tu Copia de Seguridad Mágica está a punto de borrarse de forma permanente. Asegúrate de tener una copia de seguridad segura de tu semilla y de descargar tu Copia de Seguridad de Envoy.\n\nEsta acción eliminará permanentemente tu semilla de Envoy de tu cuenta de Apple o Google, y también eliminará tus datos encriptados de Envoy de los servidores de Foundation tras un periodo de 24 horas.",
        ),
        "manual_setup_change_from_magic_subheaderApple":
            MessageLookupByLibrary.simpleMessage(
          "Los datos de tu Copia de Seguridad Mágica de Envoy se han eliminado correctamente de tu cuenta Apple y de los servidores de Foundation.",
        ),
        "manual_setup_change_from_magic_subheaderGoogle":
            MessageLookupByLibrary.simpleMessage(
          "Los datos de tu Copia de Seguridad Mágica de Envoy se han eliminado correctamente de tu cuenta Google y de los servidores de Foundation.",
        ),
        "manual_setup_create_and_store_backup_CTA":
            MessageLookupByLibrary.simpleMessage("Elegir Destino"),
        "manual_setup_create_and_store_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "Guardar Copia de Seguridad de Envoy",
        ),
        "manual_setup_create_and_store_backup_modal_CTA":
            MessageLookupByLibrary.simpleMessage("Entendido"),
        "manual_setup_create_and_store_backup_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Tu Copia de Seguridad de Envoy está encriptada por tus palabras semilla. \n\nSi pierdes el acceso a tus palabras semilla, no podrás recuperar la copia de seguridad.",
        ),
        "manual_setup_create_and_store_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ha encriptado tu copia de seguridad. Esta copia de seguridad contiene datos útiles de la cartera, como Etiquetas, Notas, cuentas y configuración.\n\nPuedes optar por protegerla en la nube, en otro dispositivo o en algún almacenamiento externo como una tarjeta microSD.",
        ),
        "manual_setup_generate_seed_CTA": MessageLookupByLibrary.simpleMessage(
          "Generar Semilla",
        ),
        "manual_setup_generate_seed_heading":
            MessageLookupByLibrary.simpleMessage(
          "Mantén Tu Semilla en Privado",
        ),
        "manual_setup_generate_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Recuerda mantener siempre tus palabras semilla en privado. ¡Cualquiera con acceso a esta semilla puede gastar tus Bitcoin!",
        ),
        "manual_setup_generate_seed_verify_seed_again_quiz_infotext":
            MessageLookupByLibrary.simpleMessage(
          "Elige una palabra para continuar",
        ),
        "manual_setup_generate_seed_verify_seed_heading":
            MessageLookupByLibrary.simpleMessage("Verifiquemos Tu Semilla"),
        "manual_setup_generate_seed_verify_seed_quiz_1_4_heading":
            MessageLookupByLibrary.simpleMessage("Verifica Tu Semilla"),
        "manual_setup_generate_seed_verify_seed_quiz_fail_invalid":
            MessageLookupByLibrary.simpleMessage("Entrada No Válida"),
        "manual_setup_generate_seed_verify_seed_quiz_fail_warning_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no puede verificar la semilla. Por favor, confirma que has escrito correctamente tu semilla e inténtalo de nuevo.",
        ),
        "manual_setup_generate_seed_verify_seed_quiz_question":
            MessageLookupByLibrary.simpleMessage(
          "¿Cuál es tu palabra semilla número",
        ),
        "manual_setup_generate_seed_verify_seed_quiz_success_correct":
            MessageLookupByLibrary.simpleMessage("Correcto"),
        "manual_setup_generate_seed_verify_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy te hará algunas preguntas para verificar que registraste correctamente tu semilla.",
        ),
        "manual_setup_generate_seed_write_words_24_heading":
            MessageLookupByLibrary.simpleMessage("Escribe Estas 24 Palabras"),
        "manual_setup_generate_seed_write_words_heading":
            MessageLookupByLibrary.simpleMessage("Escribe Estas 12 Palabras"),
        "manual_setup_generatingSeedLoadingInfo":
            MessageLookupByLibrary.simpleMessage("Generando Semilla"),
        "manual_setup_import_backup_CTA1": MessageLookupByLibrary.simpleMessage(
          "Crear Copia de Seguridad de Envoy",
        ),
        "manual_setup_import_backup_CTA2": MessageLookupByLibrary.simpleMessage(
          "Importar Copia de Seguridad de Envoy",
        ),
        "manual_setup_import_backup_fails_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "No podemos leer la Copia de Seguridad de Envoy",
        ),
        "manual_setup_import_backup_fails_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Asegúrate de haber seleccionado el archivo correcto.",
        ),
        "manual_setup_import_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "¿Quieres restaurar una Copia de Seguridad de Envoy existente?\n\nDe lo contrario, Envoy creará una nueva copia de seguridad encriptada.",
        ),
        "manual_setup_import_seed_12_words_fail_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Esa semilla parece no ser válida. Comprueba las palabras introducidas, incluido el orden en el que se encuentran, e inténtalo de nuevo.",
        ),
        "manual_setup_import_seed_12_words_heading":
            MessageLookupByLibrary.simpleMessage("Escribe tu Semilla"),
        "manual_setup_import_seed_CTA1": MessageLookupByLibrary.simpleMessage(
          "Importar con código QR",
        ),
        "manual_setup_import_seed_CTA2": MessageLookupByLibrary.simpleMessage(
          "24 Palabras Semilla",
        ),
        "manual_setup_import_seed_CTA3": MessageLookupByLibrary.simpleMessage(
          "12 Palabras Semilla",
        ),
        "manual_setup_import_seed_checkbox":
            MessageLookupByLibrary.simpleMessage(
          "Mi semilla tiene una Passphrase",
        ),
        "manual_setup_import_seed_heading":
            MessageLookupByLibrary.simpleMessage(
          "Importa Tu Semilla",
        ),
        "manual_setup_import_seed_passport_warning":
            MessageLookupByLibrary.simpleMessage(
          "Nunca importes tu semilla de Passport en las siguientes pantallas.",
        ),
        "manual_setup_import_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Continúa debajo para importar una semilla existente.\n\nTendrás la opción de importar una Copia de Seguridad de Envoy más adelante.",
        ),
        "manual_setup_importingSeedLoadingInfo":
            MessageLookupByLibrary.simpleMessage("Importando Semilla"),
        "manual_setup_magicBackupDetected_heading":
            MessageLookupByLibrary.simpleMessage(
          "Copia de Seguridad Mágica Detectada",
        ),
        "manual_setup_magicBackupDetected_ignore":
            MessageLookupByLibrary.simpleMessage("Ignorar"),
        "manual_setup_magicBackupDetected_restore":
            MessageLookupByLibrary.simpleMessage("Restaurar"),
        "manual_setup_magicBackupDetected_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Se ha encontrado una Copia de Seguridad Mágica en el servidor.  \n¿Quieres restaurarla?",
        ),
        "manual_setup_recovery_fail_cta2": MessageLookupByLibrary.simpleMessage(
          "Importar Palabras Semilla",
        ),
        "manual_setup_recovery_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "No se puede escanear el código QR",
        ),
        "manual_setup_recovery_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Intenta escanear de nuevo o importa manualmente tus palabras semilla.",
        ),
        "manual_setup_recovery_import_backup_modal_fail_connectivity_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si continúas sin una copia de seguridad, la configuración de tu cartera, las cuentas adicionales, Etiquetas y Notas no se restaurarán.",
        ),
        "manual_setup_recovery_import_backup_modal_fail_cta1":
            MessageLookupByLibrary.simpleMessage("Reescribe Passphrase"),
        "manual_setup_recovery_import_backup_modal_fail_cta2":
            MessageLookupByLibrary.simpleMessage(
                "Elegir otra Copia de Seguridad"),
        "manual_setup_recovery_import_backup_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no abre esta Copia de Seguridad de Envoy",
        ),
        "manual_setup_recovery_import_backup_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Puede deberse a que importaste un archivo de copia de seguridad de otra Cartera Envoy, o a que introdujiste mal la Passphrase.",
        ),
        "manual_setup_recovery_import_backup_re_enter_passphrase_heading":
            MessageLookupByLibrary.simpleMessage("Reescribe tu\nPassphrase"),
        "manual_setup_recovery_import_backup_re_enter_passphrase_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Reescribe tu Passphrase con cuidado para que Envoy abra la copia de seguridad de Envoy.",
        ),
        "manual_setup_recovery_passphrase_modal_heading":
            MessageLookupByLibrary.simpleMessage("Escribe tu Passphrase"),
        "manual_setup_recovery_passphrase_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Esta semilla está protegida por una Passphrase. Introdúcela para importar tu Cartera Envoy.",
        ),
        "manual_setup_recovery_success_heading":
            MessageLookupByLibrary.simpleMessage("Importando tu Semilla"),
        "manual_setup_tutorial_CTA1": MessageLookupByLibrary.simpleMessage(
          "Generar Nueva Semilla",
        ),
        "manual_setup_tutorial_CTA2": MessageLookupByLibrary.simpleMessage(
          "Importar Semilla",
        ),
        "manual_setup_tutorial_heading": MessageLookupByLibrary.simpleMessage(
          "Configuración Manual de Semilla",
        ),
        "manual_setup_tutorial_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si prefieres gestionar tus propias palabras semilla, continúa debajo para crear o importar una semilla nueva.\n\nRecuerda que solo tú serás responsable de gestionar las copias de seguridad. No se usarán servicios en la nube.",
        ),
        "manual_setup_verify_enterYourPassphrase":
            MessageLookupByLibrary.simpleMessage("Escribe tu Passphrase"),
        "manual_setup_verify_seed_12_words_enter_passphrase_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Mayúsculas, minúsculas y espacios cuentan. Escríbela con cuidado.",
        ),
        "manual_setup_verify_seed_12_words_passphrase_warning_modal_heading_2":
            MessageLookupByLibrary.simpleMessage(
          "Las [[Passphrases]] son una función avanzada.",
        ),
        "manual_setup_verify_seed_12_words_passphrase_warning_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si no entiendes las implicaciones de usar una, cierra este aviso y continúa sin una.\n\nFoundation no puede recuperar una Passphrase perdida o incorrecta.",
        ),
        "manual_setup_verify_seed_12_words_verify_passphrase_modal_heading":
            MessageLookupByLibrary.simpleMessage("Verifica tu Passphrase"),
        "manual_setup_verify_seed_12_words_verify_passphrase_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Reescribe tu Passphrase con cuidado.",
        ),
        "manual_toggle_off_disabled_for_manual_seed_configuration":
            MessageLookupByLibrary.simpleMessage(
          "Deshabilitado con Semilla Manual ",
        ),
        "manual_toggle_off_download_wallet_data":
            MessageLookupByLibrary.simpleMessage("Descargar Copia de Envoy"),
        "manual_toggle_off_view_wallet_seed":
            MessageLookupByLibrary.simpleMessage(
          "Ver Semilla Envoy",
        ),
        "manual_toggle_on_seed_backedup_android_stored":
            MessageLookupByLibrary.simpleMessage(
          "Guardada en la Copia de Seguridad de Android",
        ),
        "manual_toggle_on_seed_backedup_android_wallet_data":
            MessageLookupByLibrary.simpleMessage("Copia de Envoy"),
        "manual_toggle_on_seed_backedup_android_wallet_seed":
            MessageLookupByLibrary.simpleMessage("Semilla Envoy"),
        "manual_toggle_on_seed_backedup_iOS_backup_now":
            MessageLookupByLibrary.simpleMessage("Realizar copia de seguridad"),
        "manual_toggle_on_seed_backedup_iOS_stored_in_cloud":
            MessageLookupByLibrary.simpleMessage(
          "Copia guardada en el Llavero iCloud",
        ),
        "manual_toggle_on_seed_backedup_iOS_toFoundationServers":
            MessageLookupByLibrary.simpleMessage(
                "a los servidores de Foundation"),
        "manual_toggle_on_seed_backingup": MessageLookupByLibrary.simpleMessage(
          "Respaldando…",
        ),
        "manual_toggle_on_seed_backup_in_progress_ios_backup_in_progress":
            MessageLookupByLibrary.simpleMessage("Copia de Seguridad en Curso"),
        "manual_toggle_on_seed_backup_in_progress_toast_heading":
            MessageLookupByLibrary.simpleMessage(
          "Copia de Seguridad de Envoy realizada.",
        ),
        "manual_toggle_on_seed_backup_now_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "Subiendo Copia de Seguridad de Envoy",
        ),
        "manual_toggle_on_seed_backup_now_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Esta copia de seguridad contiene información sobre los dispositivos y cuentas vinculados, etiquetas y configuración de la aplicación. No contiene información sobre la clave privada.\n\nLas copias de seguridad de Envoy están encriptadas de extremo a extremo, Foundation no tiene acceso ni conocimiento de su contenido. \n\nEnvoy te notificará cuando se complete la carga.",
        ),
        "manual_toggle_on_seed_not_backedup_android_open_settings":
            MessageLookupByLibrary.simpleMessage("Abrir Ajustes de Android"),
        "manual_toggle_on_seed_not_backedup_pending_android_seed_pending_backup":
            MessageLookupByLibrary.simpleMessage(
          "Copia de Android pendiente (diaria)",
        ),
        "manual_toggle_on_seed_not_backedup_pending_iOS_seed_pending_backup":
            MessageLookupByLibrary.simpleMessage(
          "Copia pendiente en Llavero iCloud",
        ),
        "manual_toggle_on_seed_uploading_foundation_servers":
            MessageLookupByLibrary.simpleMessage(
          "Subiendo a los Servidores de Foundation",
        ),
        "menu_about": MessageLookupByLibrary.simpleMessage("Acerca de"),
        "menu_backups":
            MessageLookupByLibrary.simpleMessage("Copias de Seguridad"),
        "menu_heading": MessageLookupByLibrary.simpleMessage("ENVOY"),
        "menu_privacy": MessageLookupByLibrary.simpleMessage("Privacidad"),
        "menu_settings": MessageLookupByLibrary.simpleMessage("Ajustes"),
        "menu_support":
            MessageLookupByLibrary.simpleMessage("Servicio Técnico"),
        "menu_toast_accountAlreadyConnected":
            MessageLookupByLibrary.simpleMessage(
          "Cuenta ya conectada.",
        ),
        "menu_toast_couldntDeleteEnvoySeed":
            MessageLookupByLibrary.simpleMessage(
          "No se pudo eliminar la semilla Envoy.",
        ),
        "menu_toast_developerModeEnabled": MessageLookupByLibrary.simpleMessage(
          "Modo Desarrollador Activado.",
        ),
        "menu_toast_envoySeedDeleted": MessageLookupByLibrary.simpleMessage(
          "Semilla Envoy eliminada.",
        ),
        "menu_toast_logsCopied": MessageLookupByLibrary.simpleMessage(
          "Registros copiados al portapapeles.",
        ),
        "menu_toast_securityCheckDisabled":
            MessageLookupByLibrary.simpleMessage(
          "Test de seguridad desactivado",
        ),
        "menu_toast_unexpectedError": MessageLookupByLibrary.simpleMessage(
          "Ha ocurrido un error inesperado. Inténtalo de nuevo.",
        ),
        "onboardin_unifiedAccountsModal_content":
            MessageLookupByLibrary.simpleMessage(
          "A partir de la versión 2.0.0, todos los tipos de dirección son accesibles desde una única cuenta.\n\nEl tipo de dirección de recepción por defecto se puede cambiar en Ajustes.",
        ),
        "onboardin_unifiedAccountsModal_tilte":
            MessageLookupByLibrary.simpleMessage(
                "Tipos de Dirección Unificados"),
        "onboarding_advancedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Si continúas sin una Copia de Seguridad Mágica, serás responsable de almacenar tu propia semilla y datos de recuperación.",
        ),
        "onboarding_advancedModal_header": MessageLookupByLibrary.simpleMessage(
          "¿Estás seguro?",
        ),
        "onboarding_advanced_magicBackupSwitchText":
            MessageLookupByLibrary.simpleMessage(
          "Copia y recuperación sencillas y seguras",
        ),
        "onboarding_advanced_magicBackups":
            MessageLookupByLibrary.simpleMessage(
          "Copias de Seguridad Mágicas",
        ),
        "onboarding_advanced_magicBackupsContent":
            MessageLookupByLibrary.simpleMessage(
          "Copias de seguridad encriptadas y automáticas de tus datos, para una recuperación instantánea y sin estrés.",
        ),
        "onboarding_advanced_title": MessageLookupByLibrary.simpleMessage(
          "Avanzado",
        ),
        "onboarding_appclip_header": MessageLookupByLibrary.simpleMessage(
          "Bienvenido a Passport",
        ),
        "onboarding_appclip_subheaderCore":
            MessageLookupByLibrary.simpleMessage(
          "Instala Envoy para configurar Passport Core.",
        ),
        "onboarding_appclip_subheaderPrime":
            MessageLookupByLibrary.simpleMessage(
          "Instala Envoy para configurar Passport Prime.",
        ),
        "onboarding_bluetoothApproval_content":
            MessageLookupByLibrary.simpleMessage(
          "Aprueba la solicitud de conexión en Passport Prime.",
        ),
        "onboarding_bluetoothApproval_dismissOnPassport":
            MessageLookupByLibrary.simpleMessage(
          "Si la solicitud de conexión sigue en Passport Prime, ciérrala antes de volver a intentarlo.",
        ),
        "onboarding_bluetoothApproval_finishing":
            MessageLookupByLibrary.simpleMessage("Finalizando conexión…"),
        "onboarding_bluetoothApproval_timeout":
            MessageLookupByLibrary.simpleMessage(
          "La solicitud de conexión caducó. Inténtalo de nuevo.",
        ),
        "onboarding_bluetoothDisabled_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime necesita Bluetooth para la configuración inicial con QuantumLink. Esto permite sincronizar fecha y hora, actualizaciones de firmware, tests de seguridad, copias de seguridad y más.\n\nPor favor, habilita los permisos de Bluetooth en los ajustes de Envoy.",
        ),
        "onboarding_bluetoothDisabled_enable":
            MessageLookupByLibrary.simpleMessage(
          "Habilitar en Ajustes",
        ),
        "onboarding_bluetoothDisabled_header":
            MessageLookupByLibrary.simpleMessage(
          "Activar Bluetooth para la Conexión QuantumLink",
        ),
        "onboarding_bluetoothIntro_connect":
            MessageLookupByLibrary.simpleMessage(
          "Conectar con QuantumLink",
        ),
        "onboarding_bluetoothIntro_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime utiliza un nuevo protocolo seguro basado en Bluetooth para la comunicación en tiempo real con Envoy.\n\nQuantumLink crea un túnel encriptado de extremo a extremo entre Passport y Envoy, garantizando una conexión segura.",
        ),
        "onboarding_bluetoothIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Bluetooth Seguro con\nQuantumLink",
        ),
        "onboarding_connectionChecking_SecurityPassed":
            MessageLookupByLibrary.simpleMessage("Test de Seguridad Superado"),
        "onboarding_connectionChecking_forUpdates":
            MessageLookupByLibrary.simpleMessage("Buscando Actualizaciones"),
        "onboarding_connectionIntroError2_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy no pudo conectar con los Servidores de Foundation. Asegúrate de estar conectado a internet.",
        ),
        "onboarding_connectionIntroErrorInternet_content":
            MessageLookupByLibrary.simpleMessage(
          "No se pudo comunicar con el servidor de seguridad. Comprueba tu conexión a internet e inténtalo de nuevo.",
        ),
        "onboarding_connectionIntroErrorInternet_securityCheckIncomplete":
            MessageLookupByLibrary.simpleMessage(
                "Test de Seguridad Incompleto"),
        "onboarding_connectionIntroErrorInternet_securityCheckPending":
            MessageLookupByLibrary.simpleMessage("Test de Seguridad Pendiente"),
        "onboarding_connectionIntroErrorSecurityIncomplete_content":
            MessageLookupByLibrary.simpleMessage(
          "Mantén Passport cerca, comprueba tu conexión a Internet y asegúrate de que la fecha y la hora del teléfono estén configuradas automáticamente. Después, inténtalo de nuevo.",
        ),
        "onboarding_connectionIntroError_content":
            MessageLookupByLibrary.simpleMessage(
          "Este dispositivo podría no ser genuino o haber sido manipulado durante el envío. Pide ayuda al Servicio Técnico.",
        ),
        "onboarding_connectionIntroError_exitSetup":
            MessageLookupByLibrary.simpleMessage("Salir de la Configuración"),
        "onboarding_connectionIntroError_securityCheckFailed":
            MessageLookupByLibrary.simpleMessage("Test de Seguridad Fallido"),
        "onboarding_connectionIntroError_securityCheckPending":
            MessageLookupByLibrary.simpleMessage("Test de Seguridad Pendiente"),
        "onboarding_connectionIntroWarning_content":
            MessageLookupByLibrary.simpleMessage(
          "Asegúrate de que Passport Prime esté encendido y cerca de tu teléfono.",
        ),
        "onboarding_connectionIntroWarning_header":
            MessageLookupByLibrary.simpleMessage("Configuración Pausada"),
        "onboarding_connectionIntro_checkForUpdates":
            MessageLookupByLibrary.simpleMessage("Buscar Actualizaciones"),
        "onboarding_connectionIntro_checkingDeviceSecurity":
            MessageLookupByLibrary.simpleMessage(
          "Comprobando la Seguridad del Dispositivo",
        ),
        "onboarding_connectionIntro_connectedToPrime":
            MessageLookupByLibrary.simpleMessage("Conectado a Passport Prime"),
        "onboarding_connectionIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime Conectado",
        ),
        "onboarding_connectionModalAbort_content":
            MessageLookupByLibrary.simpleMessage(
          "Continúa solo si quieres perder todo el progreso y reiniciar la inicialización de Passport desde cero.",
        ),
        "onboarding_connectionModalAbort_header":
            MessageLookupByLibrary.simpleMessage("¿Dejar Inicialización?"),
        "onboarding_connectionModalExitOnboarding_content":
            MessageLookupByLibrary.simpleMessage(
          "Esto eliminará todo el progreso de inicialización. Tendrás que iniciar la configuración de Passport Prime desde el principio.",
        ),
        "onboarding_connectionModalExitOnboarding_header":
            MessageLookupByLibrary.simpleMessage("¿Dejar Inicialización?"),
        "onboarding_connectionNoUpdates_noUpdates":
            MessageLookupByLibrary.simpleMessage("No Hay Actualizaciones"),
        "onboarding_connectionUpdatesAvailable_updatesAvailable":
            MessageLookupByLibrary.simpleMessage("Hay Nueva Actualización"),
        "onboarding_magicUserMobileCreating_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está creando una clave segura para utilizar con tu Cartera Móvil de Bitcoin, que se almacenará encriptada de extremo a extremo en tu cuenta de Apple o Google.",
        ),
        "onboarding_magicUserMobileCreating_header":
            MessageLookupByLibrary.simpleMessage(
                "Creando Clave de Cartera Móvil"),
        "onboarding_magicUserMobileEncrypting_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está encriptando tu copia de seguridad.\n\nEsta copia de seguridad contiene datos útiles de la cartera como etiquetas, notas, cuentas y configuración.",
        ),
        "onboarding_magicUserMobileEncrypting_header":
            MessageLookupByLibrary.simpleMessage(
          "Encriptando Copia de Seguridad de Cartera",
        ),
        "onboarding_magicUserMobileIntro_content1":
            MessageLookupByLibrary.simpleMessage(
          "También conocida como “cartera caliente”. Para poder gastar de esta cartera, solo se requiere la autorización del teléfono.",
        ),
        "onboarding_magicUserMobileIntro_content2":
            MessageLookupByLibrary.simpleMessage(
          "Tu Clave de Cartera Móvil se guardará en el enclave seguro del teléfono, encriptada y con copia en tu cuenta de Apple o Google.",
        ),
        "onboarding_magicUserMobileIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Configura una Cartera Móvil con Copias de Seguridad Mágicas",
        ),
        "onboarding_magicUserMobileIntro_learnMoreMagicBackups":
            MessageLookupByLibrary.simpleMessage(
          "Más información sobre las Copias Mágicas",
        ),
        "onboarding_magicUserMobileSuccess_content":
            MessageLookupByLibrary.simpleMessage(
          "¡Envoy está configurado y listo para tus Bitcoin!",
        ),
        "onboarding_magicUserMobileSuccess_header":
            MessageLookupByLibrary.simpleMessage("Tu Cartera Móvil Está Lista"),
        "onboarding_magicUserMobileUploading_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está subiendo la copia de seguridad encriptada de tu cartera a los servidores de Foundation.\n\nComo la copia de seguridad está encriptada de extremo a extremo, Foundation no tiene acceso a la copia de seguridad ni conocimiento de su contenido.",
        ),
        "onboarding_magicUserMobileUploading_header":
            MessageLookupByLibrary.simpleMessage("Subiendo Copia de Seguridad"),
        "onboarding_migrating_xOfYSynced": m12,
        "onboarding_modalBluetoothUnableConnect_content":
            MessageLookupByLibrary.simpleMessage(
          "Asegúrate de que Bluetooth esté activado en Passport y en tu teléfono, y de que ambos dispositivos estén cerca.",
        ),
        "onboarding_modalBluetoothUnableConnect_header":
            MessageLookupByLibrary.simpleMessage("No se Puede Conectar"),
        "onboarding_passpportSelectCamera_sub235VersionAlert":
            MessageLookupByLibrary.simpleMessage(
          "¿Estás configurando un Passport Core en la versión 2.3.5 o anterior?",
        ),
        "onboarding_passpportSelectCamera_tapHere":
            MessageLookupByLibrary.simpleMessage("Pulsa aquí"),
        "onboarding_primeIntroError_content":
            MessageLookupByLibrary.simpleMessage(
          "No se pudo conectar a internet. Comprueba tu conexión.",
        ),
        "onboarding_primeIntro_content": MessageLookupByLibrary.simpleMessage(
          "Enhorabuena por dar el primer paso para asegurar toda tu vida digital.\n\nConfigurar tu Passport Prime solo te llevará entre 5 y 10 minutos. ¡Coge tu dispositivo y empecemos!",
        ),
        "onboarding_primeIntro_header": MessageLookupByLibrary.simpleMessage(
          "Configura tu Passport Prime",
        ),
        "onboarding_sovereignUserMobileIntro_content1":
            MessageLookupByLibrary.simpleMessage(
          "También conocida como “cartera caliente”. Para poder gastar de esta cartera, solo se requiere la autorización del teléfono.",
        ),
        "onboarding_sovereignUserMobileIntro_content2":
            MessageLookupByLibrary.simpleMessage(
          "Tus claves de Bitcoin se almacenarán en el enclave seguro de tu teléfono. Solo tú eres responsable de mantener una copia de seguridad de tu semilla.",
        ),
        "onboarding_sovereignUserMobileIntro_header":
            MessageLookupByLibrary.simpleMessage("Configurar Cartera Móvil"),
        "onboarding_tutorialColdWallet_content":
            MessageLookupByLibrary.simpleMessage(
          "También conocida como “cartera fría”. Para autorizar gastos con esta cartera necesitas utilizar tu Passport. \n\nTu Clave Maestra de Passport siempre se guarda de forma segura sin conexión a Internet.\n\nUsa esta cartera para asegurar la mayoría de tus ahorros en Bitcoin.",
        ),
        "onboarding_tutorialColdWallet_header":
            MessageLookupByLibrary.simpleMessage("Cartera Passport"),
        "onboarding_tutorialHotWallet_content":
            MessageLookupByLibrary.simpleMessage(
          "También conocida como “cartera caliente”. Para autorizar gastos desde esta cartera, solo necesitas tu teléfono.\n\nComo tu Cartera Móvil está conectada a Internet, utilízala para almacenar pequeñas cantidades de Bitcoin para transacciones frecuentes.",
        ),
        "onboarding_tutorialHotWallet_header":
            MessageLookupByLibrary.simpleMessage(
          "Cartera Móvil",
        ),
        "onboarding_welcome_content": MessageLookupByLibrary.simpleMessage(
          "Recupera tu soberanía con Envoy, una cartera de Bitcoin sencilla pero con funciones potentes de administración de cuentas y privacidad.",
        ),
        "onboarding_welcome_createMobileWallet":
            MessageLookupByLibrary.simpleMessage("Crea una \nCartera Móvil"),
        "onboarding_welcome_header": MessageLookupByLibrary.simpleMessage(
          "Bienvenido a Envoy",
        ),
        "onboarding_welcome_setUpPassport":
            MessageLookupByLibrary.simpleMessage(
          "Configura un \nPassport",
        ),
        "pair_existing_device_intro_heading":
            MessageLookupByLibrary.simpleMessage(
          "Conectar Passport\ncon Envoy",
        ),
        "pair_existing_device_intro_subheading":
            MessageLookupByLibrary.simpleMessage(
          "En Passport, selecciona Manage Account > Connect Wallet > Envoy.",
        ),
        "pair_new_device_QR_code_heading": MessageLookupByLibrary.simpleMessage(
          "Escanea este código QR con Passport para validarlo",
        ),
        "pair_new_device_QR_code_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Esta es una dirección de Bitcoin que pertenece a tu Passport.",
        ),
        "pair_new_device_address_cta2": MessageLookupByLibrary.simpleMessage(
          "Contactar Servicio Técnico",
        ),
        "pair_new_device_address_heading": MessageLookupByLibrary.simpleMessage(
          "¿Dirección validada?",
        ),
        "pair_new_device_address_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si recibes un mensaje de éxito en Passport, significa que la configuración se ha completado.\n\nSi Passport no pudo verificar la dirección, inténtalo de nuevo o ponte en contacto con el servicio técnico.",
        ),
        "pair_new_device_intro_connect_envoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Este paso permite a Envoy generar direcciones de recepción para Passport y proponer transacciones de gasto que Passport debe autorizar. ",
        ),
        "pair_new_device_scan_heading": MessageLookupByLibrary.simpleMessage(
          "Escanea el código QR que genera Passport",
        ),
        "pair_new_device_scan_subheading": MessageLookupByLibrary.simpleMessage(
          "El código QR contiene la información necesaria para que Envoy interactúe de forma segura con Passport.",
        ),
        "pair_new_device_success_cta1": MessageLookupByLibrary.simpleMessage(
          "Validar dirección de recepción",
        ),
        "pair_new_device_success_cta2": MessageLookupByLibrary.simpleMessage(
          "Continuar a la pantalla de inicio",
        ),
        "pair_new_device_success_heading": MessageLookupByLibrary.simpleMessage(
          "Conectado con éxito",
        ),
        "pair_new_device_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está conectado a tu Passport.",
        ),
        "passport_welcome_screen_cta1": MessageLookupByLibrary.simpleMessage(
          "Configurar un nuevo Passport",
        ),
        "passport_welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "Conectar un Passport existente",
        ),
        "passport_welcome_screen_cta3": MessageLookupByLibrary.simpleMessage(
          "No tengo un Passport. [[Más información.]]",
        ),
        "passport_welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Bienvenido a Passport",
        ),
        "passport_welcome_screen_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy ofrece configuración segura de Passport, actualizaciones fáciles de firmware y una cartera Bitcoin zen.",
        ),
        "prime_info_color": m13,
        "prime_info_firmware": m14,
        "prime_info_serialNumber": m15,
        "privacySetting_nodeConnected": MessageLookupByLibrary.simpleMessage(
          "Nodo Conectado",
        ),
        "privacy_applicationLock_title": MessageLookupByLibrary.simpleMessage(
          "Bloqueo de aplicación",
        ),
        "privacy_applicationLock_unlock": MessageLookupByLibrary.simpleMessage(
          "Desbloqueo con biometría o PIN",
        ),
        "privacy_blockExplorer_couldNotReachBlockExplorer":
            MessageLookupByLibrary.simpleMessage(
          "No se pudo acceder al Explorador de Bloques",
        ),
        "privacy_blockExplorer_success": MessageLookupByLibrary.simpleMessage(
          "Conexión correcta al Explorador de Bloques",
        ),
        "privacy_blockExplorer_urlError": MessageLookupByLibrary.simpleMessage(
          "Falta el prefijo http:// o https:// en la URL",
        ),
        "privacy_explorer_configure": MessageLookupByLibrary.simpleMessage(
          "Mejora tu privacidad con tu propio explorador de bloques. Pulsa Más información arriba.",
        ),
        "privacy_explorer_explorerAddress":
            MessageLookupByLibrary.simpleMessage(
          "Dirección de tu explorador",
        ),
        "privacy_explorer_explorerType_personal":
            MessageLookupByLibrary.simpleMessage(
                "Explorador de Bloques Personal"),
        "privacy_explorer_title": MessageLookupByLibrary.simpleMessage(
          "Explorador de Bloques",
        ),
        "privacy_invalidCertificateModal_connectAnyway":
            MessageLookupByLibrary.simpleMessage("Conectar Igual"),
        "privacy_invalidCertificateModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Este nodo tiene un certificado no válido o autofirmado. Tu conexión podría no ser segura.\n¿Quieres conectar de todos modos?",
        ),
        "privacy_invalidCertificateModal_header":
            MessageLookupByLibrary.simpleMessage("Certificado No Válido"),
        "privacy_node_configure": MessageLookupByLibrary.simpleMessage(
          "Mejora tu privacidad con tu propio nodo. Pulsa Más información arriba. ",
        ),
        "privacy_node_configure_blockHeight":
            MessageLookupByLibrary.simpleMessage(
          "Altura de bloque:",
        ),
        "privacy_node_configure_connectedToEsplora":
            MessageLookupByLibrary.simpleMessage("Servidor Esplora conectado"),
        "privacy_node_configure_noConnectionEsplora":
            MessageLookupByLibrary.simpleMessage(
          "No se pudo conectar al servidor Esplora.",
        ),
        "privacy_node_connectedTo": MessageLookupByLibrary.simpleMessage(
          "Conectado a",
        ),
        "privacy_node_connection_couldNotReach":
            MessageLookupByLibrary.simpleMessage(
          "Problema al establecer conexión con el nodo.",
        ),
        "privacy_node_connection_localAddress_warning":
            MessageLookupByLibrary.simpleMessage(
          "Incluso con la opción ‘Mejor Privacidad’ activada, Envoy no puede evitar las interferencias en caso de que haya algún dispositivo comprometido en tu red local.",
        ),
        "privacy_node_nodeAddress": MessageLookupByLibrary.simpleMessage(
          "Introduce la dirección de tu nodo",
        ),
        "privacy_node_nodeType_foundation":
            MessageLookupByLibrary.simpleMessage(
          "Foundation (Predeterminado)",
        ),
        "privacy_node_nodeType_personal": MessageLookupByLibrary.simpleMessage(
          "Nodo Personal",
        ),
        "privacy_node_nodeType_publicServers":
            MessageLookupByLibrary.simpleMessage(
          "Servidores públicos",
        ),
        "privacy_node_title": MessageLookupByLibrary.simpleMessage("Nodo"),
        "privacy_privacyMode_betterPerformance":
            MessageLookupByLibrary.simpleMessage("Mejor \nRendimiento"),
        "privacy_privacyMode_improvedPrivacy":
            MessageLookupByLibrary.simpleMessage(
          "Mejor\nPrivacidad",
        ),
        "privacy_privacyMode_title": MessageLookupByLibrary.simpleMessage(
          "Modo de privacidad",
        ),
        "privacy_privacyMode_torSuggestionOff":
            MessageLookupByLibrary.simpleMessage(
          "La conexión de Envoy será estable con Tor [[DESACTIVADO]]. Recomendado para nuevos usuarios.",
        ),
        "privacy_privacyMode_torSuggestionOn":
            MessageLookupByLibrary.simpleMessage(
          "Tor se [[ACTIVARÁ]] para mejorar la privacidad. Es posible que la conexión de Envoy no sea del todo estable.",
        ),
        "privacy_setting_add_node_modal_heading":
            MessageLookupByLibrary.simpleMessage("Añadir Nodo"),
        "privacy_setting_clearnet_node_edit_note":
            MessageLookupByLibrary.simpleMessage("Editar Nodo"),
        "privacy_setting_clearnet_node_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Tu nodo está conectado vía Clearnet.",
        ),
        "privacy_setting_connecting_node_fails_modal_failed":
            MessageLookupByLibrary.simpleMessage(
          "No hemos podido conectar el nodo",
        ),
        "privacy_setting_connecting_node_modal_cta":
            MessageLookupByLibrary.simpleMessage("Conectar"),
        "privacy_setting_connecting_node_modal_loading":
            MessageLookupByLibrary.simpleMessage("Conectando Tu Nodo"),
        "privacy_setting_onion_node_sbheading":
            MessageLookupByLibrary.simpleMessage(
          "Tu nodo está conectado a través de Tor.",
        ),
        "privacy_setting_perfomance_heading":
            MessageLookupByLibrary.simpleMessage(
          "Elige Tu Privacidad",
        ),
        "privacy_setting_perfomance_subheading":
            MessageLookupByLibrary.simpleMessage(
          "¿Cómo te gustaría que Envoy se conectase a Internet?",
        ),
        "qrTooBig_warning_subheading": MessageLookupByLibrary.simpleMessage(
          "El código QR escaneado contiene una gran cantidad de datos y podría hacer que Envoy fuera inestable. ¿Estás seguro de que quieres continuar?",
        ),
        "ramp_note": MessageLookupByLibrary.simpleMessage("Compra de Ramp"),
        "ramp_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Compra de Ramp Pendiente",
        ),
        "receive_QR_code_receive_QR_code_taproot_on_taproot_toggle":
            MessageLookupByLibrary.simpleMessage("Usar Dirección Taproot"),
        "receive_mobileWallet_multiplePassportContent":
            MessageLookupByLibrary.simpleMessage(
          "Los fondos enviados a esta dirección solo pueden gastarse con tu teléfono. Para protegerlos offline, elige una cuenta de Passport [[aquí]].",
        ),
        "receive_mobileWallet_singlePassportContent":
            MessageLookupByLibrary.simpleMessage(
          "Los fondos enviados a esta dirección solo pueden gastarse con tu teléfono. Para protegerlos offline con Passport, [[pulsa aquí]].",
        ),
        "receive_qr_code_heading":
            MessageLookupByLibrary.simpleMessage("RECIBIR"),
        "receive_qr_copy": MessageLookupByLibrary.simpleMessage("Copiar"),
        "receive_qr_rescanAccount": MessageLookupByLibrary.simpleMessage(
          "Volver a Escanear Cuenta",
        ),
        "receive_qr_share": MessageLookupByLibrary.simpleMessage("Compartir"),
        "receive_qr_signMessage": MessageLookupByLibrary.simpleMessage(
          "Firmar Mensaje",
        ),
        "receive_toast_addressCopied": MessageLookupByLibrary.simpleMessage(
          "Dirección copiada al portapapeles.",
        ),
        "receive_tx_list_awaitingConfirmation":
            MessageLookupByLibrary.simpleMessage("Esperando confirmación"),
        "receive_tx_list_change":
            MessageLookupByLibrary.simpleMessage("Cambio"),
        "receive_tx_list_receive":
            MessageLookupByLibrary.simpleMessage("Recibir"),
        "receive_tx_list_scan":
            MessageLookupByLibrary.simpleMessage("Escanear"),
        "receive_tx_list_send": MessageLookupByLibrary.simpleMessage("Enviar"),
        "receive_tx_list_transfer": MessageLookupByLibrary.simpleMessage(
          "Transferir",
        ),
        "receive_verifyModalCore_content": m16,
        "receive_verifyModalPrime_content": m17,
        "recovery_scenario_Android_instruction1":
            MessageLookupByLibrary.simpleMessage(
          "Inicia sesión en Google y restaura tus datos de copia de seguridad",
        ),
        "recovery_scenario_heading": MessageLookupByLibrary.simpleMessage(
          "¿Cómo Recuperar?",
        ),
        "recovery_scenario_instruction2": MessageLookupByLibrary.simpleMessage(
          "Instala Envoy y pulsa “Configurar Cartera Envoy”",
        ),
        "recovery_scenario_ios_instruction1":
            MessageLookupByLibrary.simpleMessage(
          "Inicia sesión en iCloud y restaura tu copia de seguridad de iCloud",
        ),
        "recovery_scenario_ios_instruction3":
            MessageLookupByLibrary.simpleMessage(
          "A continuación, Envoy restaurará automáticamente tu Copia de Seguridad Mágica",
        ),
        "recovery_scenario_subheading": MessageLookupByLibrary.simpleMessage(
          "Para recuperar tu cartera Envoy, sigue estas sencillas instrucciones.",
        ),
        "replaceByFee_boost_chosenFeeAddCoinsWarning":
            MessageLookupByLibrary.simpleMessage(
          "La comisión elegida solo se puede lograr añadiendo más monedas. Envoy lo hace automáticamente y nunca incluirá ninguna moneda bloqueada.",
        ),
        "replaceByFee_boost_confirm_heading":
            MessageLookupByLibrary.simpleMessage(
          "Acelerando transacción",
        ),
        "replaceByFee_boost_fail_header": MessageLookupByLibrary.simpleMessage(
          "Tu transacción no ha podido ser acelerada",
        ),
        "replaceByFee_boost_reviewCoinSelection":
            MessageLookupByLibrary.simpleMessage(
                "Revisar Selección de Monedas"),
        "replaceByFee_boost_success_header":
            MessageLookupByLibrary.simpleMessage(
          "Tu transacción ha sido acelerada",
        ),
        "replaceByFee_boost_tx_boostFee": MessageLookupByLibrary.simpleMessage(
          "Comisión de Aceleración",
        ),
        "replaceByFee_boost_tx_heading": MessageLookupByLibrary.simpleMessage(
          "Tu transacción está lista\npara acelerarse",
        ),
        "replaceByFee_cancelAmountNone_None":
            MessageLookupByLibrary.simpleMessage(
          "Nada",
        ),
        "replaceByFee_cancelAmountNone_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La comisión por cancelar esta transacción es tan grande que no se enviarán fondos de vuelta a tu cartera.\n\n¿Cancelar de todos modos?",
        ),
        "replaceByFee_cancel_confirm_heading":
            MessageLookupByLibrary.simpleMessage(
          "Cancelando transacción",
        ),
        "replaceByFee_cancel_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "Tu transacción no ha podido ser cancelada",
        ),
        "replaceByFee_cancel_overlay_modal_cancelationFees":
            MessageLookupByLibrary.simpleMessage("Comisión de Cancelación"),
        "replaceByFee_cancel_overlay_modal_proceedWithCancelation":
            MessageLookupByLibrary.simpleMessage("Proceder con Cancelación"),
        "replaceByFee_cancel_overlay_modal_receivingAmount":
            MessageLookupByLibrary.simpleMessage("Cantidad a Recibir"),
        "replaceByFee_cancel_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Reemplaza la transacción sin confirmar por una que contenga una comisión más alta y devuelva los fondos a tu cartera.",
        ),
        "replaceByFee_cancel_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "Tu transacción ha sido cancelada",
        ),
        "replaceByFee_cancel_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Este es un intento de cancelación. Existe una pequeña posibilidad de que tu transacción original se confirme antes de este intento de cancelación.",
        ),
        "replaceByFee_coindetails_overlayNotice":
            MessageLookupByLibrary.simpleMessage(
          "Las funciones Acelerar y Cancelar estarán disponibles después de que la transacción haya terminado de transmitirse.",
        ),
        "replaceByFee_coindetails_overlay_boost":
            MessageLookupByLibrary.simpleMessage("Acelerar"),
        "replaceByFee_coindetails_overlay_modal_heading":
            MessageLookupByLibrary.simpleMessage("Acelerar Transacción"),
        "replaceByFee_coindetails_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Aumenta la comisión asociada a tu transacción para acelerar el tiempo de confirmación.",
        ),
        "replaceByFee_edit_transaction_requiredAmount":
            MessageLookupByLibrary.simpleMessage("Necesario para Acelerar"),
        "replaceByFee_modal_deletedInactiveTX_ramp_heading":
            MessageLookupByLibrary.simpleMessage("Transacciones Eliminadas"),
        "replaceByFee_modal_deletedInactiveTX_ramp_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Las compras incompletas con los siguientes IDs de Ramp se eliminaron de la actividad tras 5 días.",
        ),
        "replaceByFee_modal_deletedInactiveTX_stripe_heading":
            MessageLookupByLibrary.simpleMessage("Transacciones Eliminadas"),
        "replaceByFee_modal_deletedInactiveTX_stripe_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Las compras incompletas con estos ID de Stripe se eliminaron de la actividad tras 5 días.",
        ),
        "replaceByFee_newFee_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "Nueva Comisión ",
        ),
        "replaceByFee_newFee_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Para acelerar la transacción original, vas a pagar una nueva comisión de:",
        ),
        "replaceByFee_newFee_modal_subheading_replacing":
            MessageLookupByLibrary.simpleMessage(
          "Esto sustituirá la comisión original de:",
        ),
        "replaceByFee_ramp_incompleteTransactionAutodeleteWarning":
            MessageLookupByLibrary.simpleMessage(
          "Las compras incompletas se eliminarán automáticamente tras 5 días",
        ),
        "replaceByFee_toastCoinSelection_failed":
            MessageLookupByLibrary.simpleMessage(
          "No se puede aplicar esta selección de monedas.",
        ),
        "replaceByFee_toastError_TxConfirmed":
            MessageLookupByLibrary.simpleMessage(
          "Error: la Transacción Ya Está Confirmada.",
        ),
        "replaceByFee_warning_extraUTXO_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "La comisión elegida solo se puede lograr añadiendo más monedas. Envoy lo hace automáticamente y nunca incluirá monedas bloqueadas.\n\nEsta selección se podrá revisar o editar en la siguiente pantalla.",
        ),
        "rescanAccount_pullToSync_pullToSync":
            MessageLookupByLibrary.simpleMessage(
          "Desliza para actualizar",
        ),
        "rescanAccount_rescanning_rescanningAccount":
            MessageLookupByLibrary.simpleMessage(
          "Escaneando la cuenta. Por favor, no cierres Envoy.",
        ),
        "rescanAccount_sizeModal_1000Addresses":
            MessageLookupByLibrary.simpleMessage("1000 Direcciones (~10 min)"),
        "rescanAccount_sizeModal_300Addresses":
            MessageLookupByLibrary.simpleMessage("300 Direcciones (~3 min)"),
        "rescanAccount_sizeModal_500Addresses":
            MessageLookupByLibrary.simpleMessage("500 Direcciones (~5 min)"),
        "rescanAccount_sizeModal_content": MessageLookupByLibrary.simpleMessage(
          "Se escanearon previamente 100 direcciones. Si no aparecen los fondos, prueba un valor de escaneo mayor.",
        ),
        "rescanAccount_sizeModal_header": MessageLookupByLibrary.simpleMessage(
          "Volver a Escanear Cuenta",
        ),
        "rescanAccount_toast_rescanningFailed": m18,
        "rescanAccount_toast_rescanningStarted":
            MessageLookupByLibrary.simpleMessage(
          "Reescaneo iniciado. No cierres Envoy.",
        ),
        "rescanAccount_toast_rescanningSuccessful": m19,
        "scanner_toast_failedConnectPrime":
            MessageLookupByLibrary.simpleMessage(
          "No se pudo conectar a Passport Prime. Inténtalo de nuevo y contacta con soporte si persiste.",
        ),
        "scanner_toast_notValidQr": MessageLookupByLibrary.simpleMessage(
          "QR no válido.",
        ),
        "scv_cameraModalUnexpectedQrFormat_content":
            MessageLookupByLibrary.simpleMessage(
          "Asegúrate de escanear un código QR del test de seguridad de Passport.",
        ),
        "scv_cameraModalUnexpectedQrFormat_header":
            MessageLookupByLibrary.simpleMessage("Formato QR Inesperado"),
        "scv_checkingDeviceSecurity": MessageLookupByLibrary.simpleMessage(
          "Comprobando la Seguridad del Dispositivo",
        ),
        "send_QrReview_viewDetails": MessageLookupByLibrary.simpleMessage(
          "Ver Detalles",
        ),
        "send_QrScan_saveToFile": MessageLookupByLibrary.simpleMessage(
          "Guardar en Archivo",
        ),
        "send_build_amount": MessageLookupByLibrary.simpleMessage("Cantidad"),
        "send_build_header": MessageLookupByLibrary.simpleMessage(
          "Revisar Detalles de Transacción",
        ),
        "send_build_subheader": MessageLookupByLibrary.simpleMessage(
          "Confirma que los detalles de la transacción sean correctos antes de continuar.",
        ),
        "send_build_viewEditDetails": MessageLookupByLibrary.simpleMessage(
          "Ver y Editar Detalles",
        ),
        "send_editTxDetailsSubsatModal_activate":
            MessageLookupByLibrary.simpleMessage("Activar"),
        "send_editTxDetailsSubsatModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Comprueba que el nodo conectado pueda usar tasas de comisión por debajo de 1 sat/vb antes de continuar.",
        ),
        "send_editTxDetailsSubsatModal_header":
            MessageLookupByLibrary.simpleMessage(
                "Tasas de Comisión bajo 1 sat/vb"),
        "send_editTxDetails_addNoteExample":
            MessageLookupByLibrary.simpleMessage(
          "p. ej. Bitcoin P2P comprado",
        ),
        "send_editTxDetails_applyChangeTag":
            MessageLookupByLibrary.simpleMessage(
          "Etiquetar Cambio",
        ),
        "send_editTxDetails_applyChanges": MessageLookupByLibrary.simpleMessage(
          "Aplicar Cambios",
        ),
        "send_editTxDetails_changeAddress":
            MessageLookupByLibrary.simpleMessage(
          "Dirección de Cambio",
        ),
        "send_editTxDetails_changeAmount": MessageLookupByLibrary.simpleMessage(
          "Cantidad de Cambio",
        ),
        "send_editTxDetails_feeNoEstimatePossible":
            MessageLookupByLibrary.simpleMessage("Sin estimación"),
        "send_editTxDetails_spendingFromAccount":
            MessageLookupByLibrary.simpleMessage("Gastando desde Cuenta"),
        "send_editTxDetails_spentFrom": MessageLookupByLibrary.simpleMessage(
          "Gastado desde",
        ),
        "send_editTxDetails_tagDetails": MessageLookupByLibrary.simpleMessage(
          "Detalles de Etiqueta",
        ),
        "send_keyboard_address_confirm": MessageLookupByLibrary.simpleMessage(
          "Confirmar",
        ),
        "send_keyboard_address_loading": MessageLookupByLibrary.simpleMessage(
          "Cargando...",
        ),
        "send_keyboard_amount_enter_valid_address":
            MessageLookupByLibrary.simpleMessage("Dirección no válida"),
        "send_keyboard_amount_insufficient_funds_info":
            MessageLookupByLibrary.simpleMessage("Fondos Insuficientes"),
        "send_keyboard_amount_too_low_info":
            MessageLookupByLibrary.simpleMessage(
          "Importe muy bajo",
        ),
        "send_keyboard_enterAddress": MessageLookupByLibrary.simpleMessage(
          "Introduce una dirección",
        ),
        "send_keyboard_send_max": MessageLookupByLibrary.simpleMessage(
          "Enviar Máximo",
        ),
        "send_keyboard_to": MessageLookupByLibrary.simpleMessage("A:"),
        "send_qrReviewModalCantReadSignedMessage_header":
            MessageLookupByLibrary.simpleMessage(
          "No podemos interpretar el Mensaje Firmado",
        ),
        "send_qrReviewModalCantReadSignedTx_header":
            MessageLookupByLibrary.simpleMessage(
          "No podemos interpretar la Transacción Firmada",
        ),
        "send_qrReview_scanSignedTransaction":
            MessageLookupByLibrary.simpleMessage(
          "Escanear transacción firmada",
        ),
        "send_qrReview_viewDetails": MessageLookupByLibrary.simpleMessage(
          "Ver Detalles",
        ),
        "send_qrScan_header": MessageLookupByLibrary.simpleMessage(
          "Escanea este QR con Passport",
        ),
        "send_qrScan_scanQrWithPassportFirst":
            MessageLookupByLibrary.simpleMessage(
          "Escanea primero el código QR con Passport",
        ),
        "send_qrScan_subheader": MessageLookupByLibrary.simpleMessage(
          "Contiene la transacción para firmarla en tu Passport.",
        ),
        "send_qrScan_verifyOnPassport": MessageLookupByLibrary.simpleMessage(
          "Verificar en Passport",
        ),
        "send_qrSend_header": MessageLookupByLibrary.simpleMessage(
          "Transacción lista para enviar",
        ),
        "send_qrSend_subheader": MessageLookupByLibrary.simpleMessage(
          "Envoy enviará la transacción a la red Bitcoin.",
        ),
        "send_qr_code_card_heading": MessageLookupByLibrary.simpleMessage(
          "Escanea el QR con tu Passport",
        ),
        "send_qr_code_card_subheading": MessageLookupByLibrary.simpleMessage(
          "Contiene la transacción para que tu Passport la firme.",
        ),
        "send_qr_code_subheading": MessageLookupByLibrary.simpleMessage(
          "Ahora puedes escanear el código QR que se muestra en tu Passport con la cámara del teléfono.",
        ),
        "send_quantumBuildOutOfRange_makeSureInRangeUnlocked":
            MessageLookupByLibrary.simpleMessage(
          "Para continuar, asegúrate de que Passport Prime esté encendido, cerca y desbloqueado.",
        ),
        "send_quantumBuildOutOfRange_waitingForPassport":
            MessageLookupByLibrary.simpleMessage("Esperando a Passport"),
        "send_quantumBuild_signWithPassport":
            MessageLookupByLibrary.simpleMessage(
          "Firmar con Passport",
        ),
        "send_quantumReview_connectedToPassport":
            MessageLookupByLibrary.simpleMessage("Conectado a Passport"),
        "send_quantumReview_transactionTransferred":
            MessageLookupByLibrary.simpleMessage("Transacción Transferida"),
        "send_quantumReview_transferringTransaction":
            MessageLookupByLibrary.simpleMessage("Transfiriendo Transacción"),
        "send_quantumReview_waitForSigning":
            MessageLookupByLibrary.simpleMessage(
          "Esperando Firma",
        ),
        "send_quantumReview_waitingForSigning":
            MessageLookupByLibrary.simpleMessage("Esperando Firma"),
        "send_quantumSend_transactionready":
            MessageLookupByLibrary.simpleMessage(
          "Transacción lista",
        ),
        "send_reviewScreen_sendMaxWarning":
            MessageLookupByLibrary.simpleMessage(
          "Envío Máximo - Las comisiones se deducen de la cantidad que se envía.",
        ),
        "send_review_header": MessageLookupByLibrary.simpleMessage(
          "Verificar Detalles de Transacción",
        ),
        "send_review_subheader": MessageLookupByLibrary.simpleMessage(
          "Comprueba que estos detalles coincidan con los mostrados en tu Passport.",
        ),
        "settings_advanced": MessageLookupByLibrary.simpleMessage("Avanzado"),
        "settings_advancedModalReceiveSegwit_content":
            MessageLookupByLibrary.simpleMessage(
          "Con esta opción desactivada, se generarán direcciones Segwit Nativas cuando pulses Recibir. Este es el tipo de dirección por defecto que utilizan la mayoría de las carteras Bitcoin.",
        ),
        "settings_advancedModalReceiveSegwit_title":
            MessageLookupByLibrary.simpleMessage("Recibir a Segwit"),
        "settings_advancedModalReceiveTaproot_content":
            MessageLookupByLibrary.simpleMessage(
          "Con esta opción activada, se generarán direcciones Taproot cuando pulses Recibir. Asegúrate de que las entidades que te envían Bitcoin son compatibles con Taproot antes de continuar.",
        ),
        "settings_advancedModalReceiveTaproot_title":
            MessageLookupByLibrary.simpleMessage("Recibir a Taproot"),
        "settings_advanced_enableBuyRamp": MessageLookupByLibrary.simpleMessage(
          "Comprar en Envoy",
        ),
        "settings_advanced_enabled_signet_modal_link":
            MessageLookupByLibrary.simpleMessage(
          "Más información sobre Signet [[aquí]].",
        ),
        "settings_advanced_enabled_signet_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Activar Signet añade una versión Signet de tu Cartera Envoy. Esta función es utilizada principalmente por desarrolladores y testers y no tiene ningún valor.",
        ),
        "settings_advanced_enabled_testnet_modal_link":
            MessageLookupByLibrary.simpleMessage("Aprende a hacerlo [[aquí]]."),
        "settings_advanced_enabled_testnet_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Al habilitar Testnet, se añade una versión de Testnet4 de tu Cartera Envoy y te permite conectar cuentas de Testnet de tu Passport.",
        ),
        "settings_advanced_receiveToTaproot":
            MessageLookupByLibrary.simpleMessage(
          "Recibir a Taproot",
        ),
        "settings_advanced_resetWarnings": MessageLookupByLibrary.simpleMessage(
          "Restablecer los Avisos",
        ),
        "settings_advanced_signet":
            MessageLookupByLibrary.simpleMessage("Signet"),
        "settings_advanced_taproot": MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "settings_advanced_taproot_modal_cta1":
            MessageLookupByLibrary.simpleMessage("Activar"),
        "settings_advanced_taproot_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Taproot es una función avanzada y el soporte de carteras aún es limitado.\n\nProcede con precaución.",
        ),
        "settings_advanced_testnet": MessageLookupByLibrary.simpleMessage(
          "Testnet",
        ),
        "settings_amount": MessageLookupByLibrary.simpleMessage(
          "Ver Cantidad en Sats",
        ),
        "settings_currency": MessageLookupByLibrary.simpleMessage("Divisa"),
        "settings_show_fiat": MessageLookupByLibrary.simpleMessage(
          "Mostrar Valores Fiat",
        ),
        "settings_viewEnvoyLogs": MessageLookupByLibrary.simpleMessage(
          "Ver Registros de Envoy",
        ),
        "signMessage_mainSignedQr_scanQr": MessageLookupByLibrary.simpleMessage(
          "Escanea el Código QR",
        ),
        "signMessage_mainSignedQr_scanQrSubheader":
            MessageLookupByLibrary.simpleMessage(
                "Contiene el mensaje firmado."),
        "signMessage_mainSigned_copySignature":
            MessageLookupByLibrary.simpleMessage("Copiar Firma"),
        "signMessage_mainSigned_header": MessageLookupByLibrary.simpleMessage(
          "Mensaje Firmado",
        ),
        "signMessage_mainSigned_saveSignatureToFile":
            MessageLookupByLibrary.simpleMessage("Guardar Firma como Archivo"),
        "signMessage_mainSigned_signatureInvalid":
            MessageLookupByLibrary.simpleMessage("Firma no válida"),
        "signMessage_mainSigned_signatureValid":
            MessageLookupByLibrary.simpleMessage("Firma válida"),
        "signMessage_main_addressDoesNotBelong":
            MessageLookupByLibrary.simpleMessage(
          "La dirección no pertenece a esta cuenta.\nPor favor, introduce otra dirección.",
        ),
        "signMessage_main_enterPasteMessage":
            MessageLookupByLibrary.simpleMessage(
          "Introduce o pega el mensaje",
        ),
        "signMessage_main_messageHeader": MessageLookupByLibrary.simpleMessage(
          "Mensaje",
        ),
        "signMessage_main_signatureHeader":
            MessageLookupByLibrary.simpleMessage(
          "Firma",
        ),
        "signMessage_qrCamera_importFromFile":
            MessageLookupByLibrary.simpleMessage(
          "Importar desde Archivo",
        ),
        "signMessage_qr_header": MessageLookupByLibrary.simpleMessage(
          "Escanea el QR con Passport",
        ),
        "signMessage_qr_importSignature": MessageLookupByLibrary.simpleMessage(
          "Importar Firma",
        ),
        "signMessage_qr_saveToFile": MessageLookupByLibrary.simpleMessage(
          "Guardar en Archivo",
        ),
        "signMessage_qr_scannedSignedByPassport":
            MessageLookupByLibrary.simpleMessage(
          "Escaneado y firmado por Passport",
        ),
        "signMessage_qr_subheader": MessageLookupByLibrary.simpleMessage(
          "Contiene el mensaje para que lo firme tu Passport.",
        ),
        "stalls_before_sending_tx_add_note_modal_cta2":
            MessageLookupByLibrary.simpleMessage("No, gracias"),
        "stalls_before_sending_tx_add_note_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Las notas de transacción pueden ser útiles para futuros gastos.",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "No se ha podido enviar la transacción",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Comprueba tu conexión e inténtalo de nuevo",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_fail_subsat_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Asegúrate de que el nodo conectado pueda transmitir transacciones con tasas de comisión sub-sat.",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_success_heading":
            MessageLookupByLibrary.simpleMessage(
                "Transacción enviada con éxito"),
        "stalls_before_sending_tx_scanning_broadcasting_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Revisa los detalles pulsando sobre la transacción desde la pantalla de detalles de cuenta.",
        ),
        "stalls_before_sending_tx_scanning_heading":
            MessageLookupByLibrary.simpleMessage("Enviando transacción"),
        "stalls_before_sending_tx_scanning_subheading":
            MessageLookupByLibrary.simpleMessage(
                "Esto puede tardar unos segundos"),
        "stripe_note": MessageLookupByLibrary.simpleMessage("Compra de Stripe"),
        "stripe_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "Compra de Stripe Pendiente",
        ),
        "tagDetails_EditTagName": MessageLookupByLibrary.simpleMessage(
          "Renombrar Etiqueta",
        ),
        "tagSelection_example1": MessageLookupByLibrary.simpleMessage("Gastos"),
        "tagSelection_example2":
            MessageLookupByLibrary.simpleMessage("Personal"),
        "tagSelection_example3":
            MessageLookupByLibrary.simpleMessage("Ahorros"),
        "tagSelection_example4":
            MessageLookupByLibrary.simpleMessage("Donaciones"),
        "tagSelection_example5": MessageLookupByLibrary.simpleMessage("Viajes"),
        "tagged_coin_details_inputs_fails_cta2":
            MessageLookupByLibrary.simpleMessage("Descartar Cambios"),
        "tagged_coin_details_menu_cta1": MessageLookupByLibrary.simpleMessage(
          "EDITAR NOMBRE DE ETIQUETA",
        ),
        "tagged_tagDetails_emptyState_explainer":
            MessageLookupByLibrary.simpleMessage(
          "No hay monedas asignadas a esta etiqueta.",
        ),
        "tagged_tagDetails_sheet_cta1": MessageLookupByLibrary.simpleMessage(
          "Enviar Selección",
        ),
        "tagged_tagDetails_sheet_cta2": MessageLookupByLibrary.simpleMessage(
          "Etiquetar Selección",
        ),
        "tagged_tagDetails_sheet_retag_cta2":
            MessageLookupByLibrary.simpleMessage(
          "Reetiquetar Selección",
        ),
        "tagged_tagDetails_sheet_transferSelected":
            MessageLookupByLibrary.simpleMessage("Transferir Selección"),
        "tap_and_drag_first_time_text": MessageLookupByLibrary.simpleMessage(
          "Mantén pulsado y arrastra para reordenar tus cuentas.",
        ),
        "taproot_passport_dialog_heading": MessageLookupByLibrary.simpleMessage(
          "Taproot en Passport",
        ),
        "taproot_passport_dialog_later": MessageLookupByLibrary.simpleMessage(
          "Más Tarde",
        ),
        "taproot_passport_dialog_reconnect":
            MessageLookupByLibrary.simpleMessage(
          "Reconectar Passport",
        ),
        "taproot_passport_dialog_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Para habilitar una cuenta Taproot en Passport, asegúrate de ejecutar el firmware 2.3.0 o posterior y reconecta tu Passport.",
        ),
        "toast_foundationServersDown": MessageLookupByLibrary.simpleMessage(
          "Servidores de Foundation no accesibles",
        ),
        "toast_newEnvoyUpdateAvailable": MessageLookupByLibrary.simpleMessage(
          "Actualización de Envoy disponible",
        ),
        "toast_repairingSuccessful_content":
            MessageLookupByLibrary.simpleMessage(
          "Se ha vuelto a emparejar con Prime correctamente.",
        ),
        "torToast_learnMore_retryTorConnection":
            MessageLookupByLibrary.simpleMessage("Reintentar la Conexión Tor"),
        "torToast_learnMore_temporarilyDisableTor":
            MessageLookupByLibrary.simpleMessage(
                "Desactivar Tor Temporalmente"),
        "torToast_learnMore_warningBody": MessageLookupByLibrary.simpleMessage(
          "Es posible que experimentes un rendimiento degradado de la aplicación hasta que Envoy pueda restablecer una conexión con Tor.\n\nDesactivando Tor se establecerá una conexión directa con el servidor de Envoy, [[a cambio]] de reducir la privacidad.",
        ),
        "tor_connectivity_toast_warning": MessageLookupByLibrary.simpleMessage(
          "Problema de conectividad Tor",
        ),
        "transfer_fromTo_transferFrom": MessageLookupByLibrary.simpleMessage(
          "Transferir de",
        ),
        "transfer_fromTo_transferTo": MessageLookupByLibrary.simpleMessage(
          "Transferir a",
        ),
        "video_connectingToTorNetwork": MessageLookupByLibrary.simpleMessage(
          "Conectando a la Red Tor",
        ),
        "video_loadingTorText": MessageLookupByLibrary.simpleMessage(
          "Envoy está cargando el vídeo seleccionado a través de la Red Tor",
        ),
        "video_unableToLoad": MessageLookupByLibrary.simpleMessage(
          "No se puede cargar el vídeo",
        ),
        "wallet_security_modal_1_4_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy realiza una copia de seguridad segura y automática de la semilla de tu cartera móvil en la [[Copia de Seguridad de Android]].\n\nTu semilla siempre está encriptada de extremo a extremo y nunca es visible para Google.",
        ),
        "wallet_security_modal_1_4_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy realiza una copia de seguridad segura y automática de la semilla de tu cartera móvil en tu [[Llavero iCloud]].\n\nTu semilla siempre está encriptada de extremo a extremo y nunca es visible para Apple.",
        ),
        "wallet_security_modal_2_4_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Los datos de tu cartera, incluyendo etiquetas, notas, cuentas y la configuración, se respaldan automáticamente en los servidores de Foundation.\n\nEsta copia de seguridad se encripta primero con la semilla de tu cartera, lo que garantiza que Foundation nunca pueda acceder a tus datos.",
        ),
        "wallet_security_modal_3_4_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Para recuperar tu cartera, inicia sesión en tu cuenta de Google. Envoy descargará automáticamente tu semilla y copia de seguridad.\n\nTe recomendamos que protejas tu cuenta de Google con una contraseña segura y 2FA.",
        ),
        "wallet_security_modal_3_4_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Para recuperar tu cartera, inicia sesión en tu cuenta de iCloud. Envoy descargará automáticamente tu semilla y copia de seguridad.\n\nTe recomendamos que protejas tu cuenta de iCloud con una contraseña segura y 2FA.",
        ),
        "wallet_security_modal_4_4_heading":
            MessageLookupByLibrary.simpleMessage(
          "Cómo Están Protegidos tus Datos",
        ),
        "wallet_security_modal_4_4_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Si prefieres no usar la Copia de Seguridad Mágica y, en su lugar, proteger manualmente la semilla y los datos de tu cartera, ¡no hay problema!\n\nSimplemente vuelve a la pantalla anterior y desactiva la Copia de Seguridad Mágica.",
        ),
        "wallet_security_modal_HowToRecoverYourWallet":
            MessageLookupByLibrary.simpleMessage("Cómo Recuperar tu Cartera"),
        "wallet_security_modal_HowYourDatatIsSecured":
            MessageLookupByLibrary.simpleMessage(
                "Cómo Están Protegidos tus Datos"),
        "wallet_security_modal_HowYourSeedIsSecured":
            MessageLookupByLibrary.simpleMessage("Cómo se Asegura tu Semilla"),
        "wallet_security_modal_HowYourWalletIsSecured":
            MessageLookupByLibrary.simpleMessage(
                "Cómo Está Protegida tu Cartera"),
        "wallet_security_modal_WantToOptOut":
            MessageLookupByLibrary.simpleMessage(
          "¿Quieres Darte de Baja?",
        ),
        "wallet_security_modal__heading": MessageLookupByLibrary.simpleMessage(
          "Consejo de Seguridad",
        ),
        "wallet_security_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy está almacenando más Bitcoin que la cantidad máxima recomendada para una cartera móvil conectada a Internet.\n\nPara un almacenamiento ultraseguro y offline, Foundation sugiere utilizar un Passport.",
        ),
        "wallet_setup_success_heading": MessageLookupByLibrary.simpleMessage(
          "Tu Cartera Está Lista",
        ),
        "wallet_setup_success_subheading": MessageLookupByLibrary.simpleMessage(
          "¡Envoy está configurado y listo para tus Bitcoin!",
        ),
        "welcome_screen_ctA1": MessageLookupByLibrary.simpleMessage(
          "Configurar Cartera Envoy",
        ),
        "welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "Gestionar Passport",
        ),
        "welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Bienvenido a Envoy",
        ),
      };
}
