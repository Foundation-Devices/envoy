// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko_KR locale. All the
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
  String get localeName => 'ko_KR';

  static String m0(MB_name) => "Passport Prime 매직 백업\n”${MB_name}”";

  static String m1(period) =>
      "이 바우처는 ${period}에 만료됐어요.\n\n\n바우처 관련 문의는 발행처에 연락해 주세요.";

  static String m2(AccountName) =>
      "Passport에서 ${AccountName} 계정으로 이동해 ‘Account Tools’ > ‘Verify Address’를 선택한 다음 아래 QR 코드를 스캔하세요.";

  static String m3(number) => "수수료가 총 금액의 ${number}%예요";

  static String m4(tagName) => "${tagName} 태그가 비었어요. 삭제하시겠어요?";

  static String m5(number) => "주소 #${number}";

  static String m6(searchSpace) => "처음 ${searchSpace}개의 주소 중에서 해당 주소를 찾지 못했어요.";

  static String m7(time_remaining) => "${time_remaining} 남음";

  static String m8(current_keyOS_version) =>
      "현재 Passport Prime은 ${current_keyOS_version} 버전을 실행 중이에요.\n\n지금 업데이트하고 최신 버그 수정 사항과 기능을 만나 보세요.";

  static String m9(est_upd_time) => "예상 업데이트 시간: ${est_upd_time}";

  static String m10(new_keyOS_version) => "${new_keyOS_version}의 새로운 기능";

  static String m11(new_keyOS_version) =>
      "Passport Prime이 \n${new_keyOS_version} 버전으로 업데이트됐어요";

  static String m12(amount, total_amount) =>
      "마이그레이션 진행 중이에요.\nEnvoy를 닫지 마세요.\n\n${total_amount}개 중 ${amount}개 처리 완료.";

  static String m13(passport_color) => "색상: ${passport_color}";

  static String m14(firmware_version) => "펌웨어: ${firmware_version}";

  static String m15(serial_number) => "일련번호: ${serial_number}";

  static String m16(AccountName) =>
      "Passport에서 ${AccountName} 계정으로 이동해 ‘Account Tools’ > ‘Verify Address’를 선택한 후 아래 QR 코드를 스캔해 주세요.";

  static String m17(AccountName) =>
      "Passport에서 ${AccountName} 계정을 탭하고 ‘Verify Address’ 선택 후 아래 QR 코드를 스캔하세요.";

  static String m18(accoutname) => "${accoutname} 재스캔에 실패했어요 ";

  static String m19(accoutname) => "${accoutname} 재스캔에 성공했어요 ";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "_": MessageLookupByLibrary.simpleMessage("6:15"),
        "about_appVersion": MessageLookupByLibrary.simpleMessage("앱 버전"),
        "about_openSourceLicences": MessageLookupByLibrary.simpleMessage(
          "오픈 소스 라이선스",
        ),
        "about_privacyPolicy":
            MessageLookupByLibrary.simpleMessage("개인정보 처리방침"),
        "about_show": MessageLookupByLibrary.simpleMessage("보기"),
        "about_termsOfUse": MessageLookupByLibrary.simpleMessage("이용 약관"),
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
            MessageLookupByLibrary.simpleMessage("Wrapped Segwit"),
        "account_details_filter_tags_sortBy":
            MessageLookupByLibrary.simpleMessage(
          "정렬 기준",
        ),
        "account_details_untagged_card": MessageLookupByLibrary.simpleMessage(
          "태그 없음",
        ),
        "account_emptyTxHistoryTextExplainer_FilteredView":
            MessageLookupByLibrary.simpleMessage(
          "적용된 필터로 인해 모든 거래가 숨겨져 있어요.\n거래를 보려면 필터를 변경하거나 초기화해 주세요.",
        ),
        "account_empty_tx_history_text_explainer":
            MessageLookupByLibrary.simpleMessage(
          "이 계정에 거래가 없어요.\n아래에서 첫 거래를 받아 보세요.",
        ),
        "account_type_label_taproot": MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "account_type_sublabel_testnet": MessageLookupByLibrary.simpleMessage(
          "Testnet",
        ),
        "accounts_empty_text_explainer": MessageLookupByLibrary.simpleMessage(
          "매직 백업으로 모바일 지갑을 만들어 보세요.",
        ),
        "accounts_empty_text_learn_more": MessageLookupByLibrary.simpleMessage(
          "시작하기",
        ),
        "accounts_forceUpdate_cta": MessageLookupByLibrary.simpleMessage(
          "Envoy 업데이트",
        ),
        "accounts_forceUpdate_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy 업데이트 필요",
        ),
        "accounts_forceUpdate_subheading": MessageLookupByLibrary.simpleMessage(
          "중요한 개선 사항과 수정 사항이 포함된 새 Envoy 업데이트가 있어요. \n\nEnvoy를 계속 사용하려면 최신 버전으로 업데이트해 주세요. 감사합니다.",
        ),
        "accounts_loading_loadingAccount": MessageLookupByLibrary.simpleMessage(
          "계정을 불러오는 중…",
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
            MessageLookupByLibrary.simpleMessage("모바일 지갑"),
        "accounts_switchDefault": MessageLookupByLibrary.simpleMessage("기본"),
        "accounts_switchPassphrase":
            MessageLookupByLibrary.simpleMessage("패스프레이즈"),
        "accounts_toastNewUpdate_content": MessageLookupByLibrary.simpleMessage(
          "새 업데이트 - 변경 사항을 확인하세요.",
        ),
        "accounts_toast_newUpdate": MessageLookupByLibrary.simpleMessage(
          "새 업데이트 - 변경 사항을 확인하세요.",
        ),
        "accounts_toast_paymentCopied": MessageLookupByLibrary.simpleMessage(
          "결제 ID가 클립보드에 복사됐어요.",
        ),
        "accounts_toast_txidCopied": MessageLookupByLibrary.simpleMessage(
          "트랜잭션 ID가 클립보드에 복사됐어요.",
        ),
        "accounts_upgradeBdkSignetModal_content":
            MessageLookupByLibrary.simpleMessage(
          "이제 Envoy는 Mutinynet 대신 Global Signet을 사용해요. 기존 Signet 계정은 제거됐어요. \n\n설정에서 Signet 토글을 켜고 Global Signet을 사용해 보세요.",
        ),
        "accounts_upgradeBdkSignetModal_header":
            MessageLookupByLibrary.simpleMessage("Global Signet"),
        "accounts_upgradeBdkTestnetModal_content":
            MessageLookupByLibrary.simpleMessage(
          "‘Testnet3’ 지원이 종료되어 이제 Envoy는 ‘testnet4’를 사용해요. 기존 testnet3 계정은 제거됐어요. \n\n설정에서 Testnet 토글을 켜고 testnet4를 사용해 보세요.",
        ),
        "accounts_upgradeBdkTestnetModal_header":
            MessageLookupByLibrary.simpleMessage("새로운 testnet4 소개"),
        "activity_boosted": MessageLookupByLibrary.simpleMessage("가속됨"),
        "activity_canceling": MessageLookupByLibrary.simpleMessage("취소 중"),
        "activity_emptyState_label": MessageLookupByLibrary.simpleMessage(
          "표시할 활동이 없어요.",
        ),
        "activity_envoyUpdate": MessageLookupByLibrary.simpleMessage(
          "Envoy 앱 업데이트됨",
        ),
        "activity_envoyUpdateAvailable": MessageLookupByLibrary.simpleMessage(
          "Envoy 업데이트 가능",
        ),
        "activity_firmwareUpdate": MessageLookupByLibrary.simpleMessage(
          "펌웨어 업데이트 가능",
        ),
        "activity_incomingPurchase": MessageLookupByLibrary.simpleMessage(
          "구매 입금 중",
        ),
        "activity_listHeader_Today": MessageLookupByLibrary.simpleMessage("오늘"),
        "activity_passportUpdate": MessageLookupByLibrary.simpleMessage(
          "Passport 업데이트 가능",
        ),
        "activity_pending": MessageLookupByLibrary.simpleMessage("대기 중"),
        "activity_received": MessageLookupByLibrary.simpleMessage("받음"),
        "activity_sent": MessageLookupByLibrary.simpleMessage("보냄"),
        "activity_sent_boosted":
            MessageLookupByLibrary.simpleMessage("보냄 (가속됨)"),
        "activity_sent_canceled": MessageLookupByLibrary.simpleMessage("취소됨"),
        "add_note_modal_heading": MessageLookupByLibrary.simpleMessage("메모 추가"),
        "add_note_modal_ie_text_field": MessageLookupByLibrary.simpleMessage(
          "Passport 하드웨어 지갑 구매",
        ),
        "add_note_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "이 거래에 대한 세부 정보를 기록해 두세요.",
        ),
        "android_backup_info_heading": MessageLookupByLibrary.simpleMessage(
          "Android는 24시간마다 백업해요",
        ),
        "android_backup_info_subheading": MessageLookupByLibrary.simpleMessage(
          "Android는 24시간마다 Envoy 데이터를 자동으로 백업해요.\n\n첫 매직 백업을 확실히 완료하려면 기기 [[설정]]에서 수동으로 백업하는 것이 좋아요.",
        ),
        "appstore_description": MessageLookupByLibrary.simpleMessage(
          "Envoy는 강력한 계정 관리 및 프라이버시 기능을 갖춘 간편한 비트코인 지갑이에요.\n\nPassport 하드웨어 지갑과 함께 Envoy를 사용해 설정, 펌웨어 업데이트 등을 해 보세요.\n\nEnvoy가 제공하는 기능:\n\n1. 매직 백업. 자동 암호화 백업으로 단 60초 만에 자기 수탁을 시작하세요. 시드 단어는 선택 사항이에요.\n\n2. 모바일 지갑과 Passport 하드웨어 지갑 계정을 한 앱에서 관리하세요.\n\n3. 차분하고 간결한 인터페이스에서 비트코인을 보내고 받으세요.\n\n4. Passport 하드웨어 지갑을 연결해 설정, 펌웨어 업데이트, 지원 영상을 이용하세요. Envoy를 Passport에 연결된 소프트웨어 지갑으로 사용하세요.\n\n5. 완전한 오픈 소스이며 프라이버시를 보호해요. 최대한의 프라이버시를 위해 Envoy를 Tor로 인터넷에 연결할 수도 있어요.\n\n6. 자체 비트코인 노드에 연결할 수도 있어요.",
        ),
        "azteco_account_tx_history_pending_voucher":
            MessageLookupByLibrary.simpleMessage("대기 중인 Azteco 바우처"),
        "azteco_connection_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage("연결 실패"),
        "azteco_connection_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 Azteco에 연결할 수 없어요.\n\nsupport@azte.co로 문의하거나 나중에 다시 시도해 주세요.",
        ),
        "azteco_note": MessageLookupByLibrary.simpleMessage("Azteco 바우처"),
        "azteco_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "대기 중인 Azteco 바우처",
        ),
        "azteco_redeem_modal__voucher_code":
            MessageLookupByLibrary.simpleMessage(
          "바우처 코드",
        ),
        "azteco_redeem_modal_amount":
            MessageLookupByLibrary.simpleMessage("금액"),
        "azteco_redeem_modal_cta1": MessageLookupByLibrary.simpleMessage("사용"),
        "azteco_redeem_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "바우처 사용 실패",
        ),
        "azteco_redeem_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "바우처가 아직 유효한지 확인해 주세요.\n\n바우처 관련 문의는 support@azte.co로 연락해 주세요.",
        ),
        "azteco_redeem_modal_heading": MessageLookupByLibrary.simpleMessage(
          "바우처를 사용하시겠어요?",
        ),
        "azteco_redeem_modal_saleDate":
            MessageLookupByLibrary.simpleMessage("판매일"),
        "azteco_redeem_modal_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "바우처 사용 완료",
        ),
        "azteco_redeem_modal_success_subheading":
            MessageLookupByLibrary.simpleMessage("곧 계정에 들어오는 거래가 표시돼요."),
        "backup_toast_envoyBackupComplete":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 백업이 완료됐어요.",
        ),
        "backups_advancedBackups":
            MessageLookupByLibrary.simpleMessage("고급 백업"),
        "backups_downloadBIP329BackupFile":
            MessageLookupByLibrary.simpleMessage(
          "태그 및 라벨 내보내기 (BIP-329)",
        ),
        "backups_downloadSettingsDataBackupFile":
            MessageLookupByLibrary.simpleMessage("설정 및 데이터 백업 파일 다운로드"),
        "backups_downloadSettingsMetadataBackupFile":
            MessageLookupByLibrary.simpleMessage("설정 및 메타데이터 백업 파일 다운로드"),
        "backups_erase_mobile_wallet": MessageLookupByLibrary.simpleMessage(
          "모바일 지갑 지우기",
        ),
        "backups_erase_wallets_and_backups":
            MessageLookupByLibrary.simpleMessage(
          "모바일 지갑 및 백업 지우기",
        ),
        "backups_erase_wallets_and_backups_modal_1_2_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 지갑을 영구적으로 삭제하려고 해요. \n\n매직 백업을 사용 중이라면 Envoy 시드도 Android 자동 백업에서 삭제돼요. ",
        ),
        "backups_erase_wallets_and_backups_modal_1_2_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 지갑을 영구적으로 삭제하려고 해요.\n\n매직 백업을 사용 중이라면 Envoy 시드도 iCloud 키체인에서 삭제돼요. ",
        ),
        "backups_erase_wallets_and_backups_modal_2_2_subheading":
            MessageLookupByLibrary.simpleMessage(
          "연결된 Passport 계정은 이 과정에서 제거되지 않아요.\n\nEnvoy 지갑을 삭제하기 전에 시드와 백업 파일이 저장되어 있는지 확인해 볼게요.\n",
        ),
        "backups_erase_wallets_and_backups_show_seed_CTA":
            MessageLookupByLibrary.simpleMessage("시드 보기"),
        "backups_erase_wallets_and_backups_show_seed_heading":
            MessageLookupByLibrary.simpleMessage("시드를 비공개로 보관하세요"),
        "backups_erase_wallets_and_backups_show_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "시드 단어는 항상 비공개로 보관하세요. 이 시드에 접근할 수 있는 사람은 누구나 비트코인을 사용할 수 있어요!",
        ),
        "backups_magicToManualErrorModal_header":
            MessageLookupByLibrary.simpleMessage("계속할 수 없어요"),
        "backups_magicToManualErrorModal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime 매직 백업이 활성화되어 있는 동안에는 Envoy 매직 백업을 비활성화할 수 없어요.\n\n계속하려면 먼저 기기에서 Passport Prime 매직 백업을 비활성화해 주세요.",
        ),
        "backups_manualToMagicrModal_header":
            MessageLookupByLibrary.simpleMessage(
          "매직 백업 활성화",
        ),
        "backups_manualToMagicrModal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 지갑의 매직 백업을 활성화해요. Envoy 시드는 암호화되어 Apple 또는 Google 계정에 백업돼요. Envoy 데이터는 암호화되어 Foundation 서버로 전송돼요.",
        ),
        "backups_primeMagicBackups": m0,
        "backups_primeMasterKeyBackup": MessageLookupByLibrary.simpleMessage(
          "마스터 키 백업 (3개 중 1번째)",
        ),
        "backups_settingsAndData":
            MessageLookupByLibrary.simpleMessage("설정 및 데이터"),
        "backups_settingsAndMetadata": MessageLookupByLibrary.simpleMessage(
          "설정 및 메타데이터",
        ),
        "backups_settingsAndMetadata_pendingServer":
            MessageLookupByLibrary.simpleMessage("Foundation 서버에 백업 대기 중"),
        "backups_toggle_envoy_magic_backups":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 매직 백업",
        ),
        "backups_toggle_envoy_mobile_wallet_key":
            MessageLookupByLibrary.simpleMessage("모바일 지갑 키"),
        "backups_viewMobileWalletSeed": MessageLookupByLibrary.simpleMessage(
          "모바일 지갑 시드 보기",
        ),
        "bottomNav_accounts": MessageLookupByLibrary.simpleMessage("계정"),
        "bottomNav_activity": MessageLookupByLibrary.simpleMessage("활동"),
        "bottomNav_devices": MessageLookupByLibrary.simpleMessage("기기"),
        "bottomNav_learn": MessageLookupByLibrary.simpleMessage("학습"),
        "bottomNav_privacy": MessageLookupByLibrary.simpleMessage("프라이버시"),
        "bottomNav_transfer": MessageLookupByLibrary.simpleMessage("이체"),
        "btcpay_connection_modal_expired_subheading": m1,
        "btcpay_connection_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage("바우처가 만료됐어요"),
        "btcpay_connection_modal_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 발행처의 BTCPay 스토어에 연결할 수 없어요.\n\n발행처에 문의하거나 나중에 다시 시도해 주세요.",
        ),
        "btcpay_connection_modal_onchainOnly_subheading":
            MessageLookupByLibrary.simpleMessage(
          "스캔한 바우처는 온체인 지원 없이 생성됐어요.\n\n바우처 생성자에게 문의해 주세요.",
        ),
        "btcpay_note": MessageLookupByLibrary.simpleMessage("BTCPay 바우처"),
        "btcpay_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "대기 중인 BTCPay 바우처",
        ),
        "btcpay_redeem_modal_description": MessageLookupByLibrary.simpleMessage(
          "설명:",
        ),
        "btcpay_redeem_modal_name": MessageLookupByLibrary.simpleMessage("이름:"),
        "btcpay_redeem_modal_wrongNetwork_heading":
            MessageLookupByLibrary.simpleMessage("잘못된 네트워크"),
        "btcpay_redeem_modal_wrongNetwork_subheading":
            MessageLookupByLibrary.simpleMessage(
          "온체인 바우처예요. Testnet 또는 Signet 계정으로는 사용할 수 없어요.",
        ),
        "btn_firmware_version": MessageLookupByLibrary.simpleMessage("펌웨어"),
        "buy_bitcoin_accountSelection_chooseAccount":
            MessageLookupByLibrary.simpleMessage("다른 계정 선택"),
        "buy_bitcoin_accountSelection_heading":
            MessageLookupByLibrary.simpleMessage("비트코인을 어디로 보낼까요?"),
        "buy_bitcoin_accountSelection_modal_heading":
            MessageLookupByLibrary.simpleMessage("Envoy에서 나가기"),
        "buy_bitcoin_accountSelection_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "비트코인을 구매하기 위해 Envoy에서 파트너 서비스로 이동해요. Foundation은 구매 정보를 전혀 알 수 없어요.",
        ),
        "buy_bitcoin_accountSelection_subheading":
            MessageLookupByLibrary.simpleMessage("비트코인이 이 주소로 전송돼요:"),
        "buy_bitcoin_accountSelection_verify":
            MessageLookupByLibrary.simpleMessage(
          "Passport로 주소 확인",
        ),
        "buy_bitcoin_accountSelection_verify_modal_heading": m2,
        "buy_bitcoin_buyOptions_atms_heading":
            MessageLookupByLibrary.simpleMessage(
          "어떻게 구매하시겠어요?",
        ),
        "buy_bitcoin_buyOptions_atms_map_modal_openingHours":
            MessageLookupByLibrary.simpleMessage("영업시간:"),
        "buy_bitcoin_buyOptions_atms_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "ATM 업체마다 요구하는 개인 정보의 양이 달라요. 이 정보는 Foundation과 절대 공유되지 않아요.",
        ),
        "buy_bitcoin_buyOptions_atms_subheading":
            MessageLookupByLibrary.simpleMessage(
          "근처의 비트코인 ATM을 찾아 현금으로 비트코인을 구매하세요.",
        ),
        "buy_bitcoin_buyOptions_card_atms":
            MessageLookupByLibrary.simpleMessage(
          "ATM",
        ),
        "buy_bitcoin_buyOptions_card_commingSoon":
            MessageLookupByLibrary.simpleMessage("거주 지역에 곧 제공될 예정이에요."),
        "buy_bitcoin_buyOptions_card_disabledInSettings":
            MessageLookupByLibrary.simpleMessage("설정에서 비활성화되어 있어요."),
        "buy_bitcoin_buyOptions_card_inEnvoy_heading":
            MessageLookupByLibrary.simpleMessage("Envoy에서 구매"),
        "buy_bitcoin_buyOptions_card_inEnvoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport 계정이나 모바일 지갑으로 몇 초 만에 비트코인을 구매하세요.",
        ),
        "buy_bitcoin_buyOptions_card_peerToPeer":
            MessageLookupByLibrary.simpleMessage("P2P"),
        "buy_bitcoin_buyOptions_card_vouchers":
            MessageLookupByLibrary.simpleMessage("바우처"),
        "buy_bitcoin_buyOptions_inEnvoy_heading":
            MessageLookupByLibrary.simpleMessage("어떻게 구매하시겠어요?"),
        "buy_bitcoin_buyOptions_inEnvoy_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이 방법으로 비트코인을 구매하면 Ramp와 공유되는 정보예요. 이 정보는 Foundation과 절대 공유되지 않아요.",
        ),
        "buy_bitcoin_buyOptions_inEnvoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "신용카드, Apple Pay, Google Pay 또는 계좌 이체로 구매하고 Passport 계정이나 모바일 지갑으로 바로 받으세요.",
        ),
        "buy_bitcoin_buyOptions_modal_address":
            MessageLookupByLibrary.simpleMessage("주소"),
        "buy_bitcoin_buyOptions_modal_bankingInfo":
            MessageLookupByLibrary.simpleMessage("은행 정보"),
        "buy_bitcoin_buyOptions_modal_email":
            MessageLookupByLibrary.simpleMessage(
          "이메일",
        ),
        "buy_bitcoin_buyOptions_modal_identification":
            MessageLookupByLibrary.simpleMessage("신분증"),
        "buy_bitcoin_buyOptions_modal_poweredBy":
            MessageLookupByLibrary.simpleMessage("제공 업체 "),
        "buy_bitcoin_buyOptions_notSupported_subheading":
            MessageLookupByLibrary.simpleMessage("비트코인을 구매하는 다른 방법을 확인해 보세요."),
        "buy_bitcoin_buyOptions_peerToPeer_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "대부분의 거래는 정보 공유가 필요 없지만, 거래 상대방이 은행 정보를 알게 될 수 있어요. 이 정보는 Foundation과 절대 공유되지 않아요.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_options_agoraDesk":
            MessageLookupByLibrary.simpleMessage("AgoraDesk"),
        "buy_bitcoin_buyOptions_peerToPeer_options_agoraDesk_subheading":
            MessageLookupByLibrary.simpleMessage("비수탁형, P2P 비트코인 구매."),
        "buy_bitcoin_buyOptions_peerToPeer_options_bisq":
            MessageLookupByLibrary.simpleMessage("Bisq"),
        "buy_bitcoin_buyOptions_peerToPeer_options_bisq_subheading":
            MessageLookupByLibrary.simpleMessage("비수탁형, P2P 비트코인 구매."),
        "buy_bitcoin_buyOptions_peerToPeer_options_card_hodlHodl":
            MessageLookupByLibrary.simpleMessage("Hodl Hodl"),
        "buy_bitcoin_buyOptions_peerToPeer_options_card_hodlHodl_subheading":
            MessageLookupByLibrary.simpleMessage("비수탁형, P2P 비트코인 구매."),
        "buy_bitcoin_buyOptions_peerToPeer_options_heading":
            MessageLookupByLibrary.simpleMessage("옵션 선택"),
        "buy_bitcoin_buyOptions_peerToPeer_options_peach":
            MessageLookupByLibrary.simpleMessage("Peach"),
        "buy_bitcoin_buyOptions_peerToPeer_options_peach_subheading":
            MessageLookupByLibrary.simpleMessage("비수탁형, P2P 비트코인 구매."),
        "buy_bitcoin_buyOptions_peerToPeer_options_robosats":
            MessageLookupByLibrary.simpleMessage("Robosats"),
        "buy_bitcoin_buyOptions_peerToPeer_options_robosats_subheading":
            MessageLookupByLibrary.simpleMessage(
          "비수탁형, Lightning 네이티브, P2P 비트코인 구매.",
        ),
        "buy_bitcoin_buyOptions_peerToPeer_subheading":
            MessageLookupByLibrary.simpleMessage(
          "중개자 없이 Envoy 밖에서 비트코인을 구매하세요. 단계는 더 많지만 프라이버시를 더 지킬 수 있어요.",
        ),
        "buy_bitcoin_buyOptions_vouchers_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "판매처마다 요구하는 개인 정보의 양이 달라요. 이 정보는 Foundation과 절대 공유되지 않아요.",
        ),
        "buy_bitcoin_buyOptions_vouchers_subheading":
            MessageLookupByLibrary.simpleMessage(
          "온라인 또는 매장에서 비트코인 바우처를 구매하세요. 어느 계정에서든 스캐너로 사용할 수 있어요.",
        ),
        "buy_bitcoin_defineLocation_heading":
            MessageLookupByLibrary.simpleMessage(
          "거주 지역",
        ),
        "buy_bitcoin_defineLocation_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 이용 가능한 구매 옵션을 표시할 수 있도록 지역을 선택해 주세요.  이 정보는 Envoy 밖으로 전송되지 않아요.",
        ),
        "buy_bitcoin_details_menu_editRegion":
            MessageLookupByLibrary.simpleMessage(
          "지역 편집",
        ),
        "buy_bitcoin_exit_modal_heading": MessageLookupByLibrary.simpleMessage(
          "구매 취소",
        ),
        "buy_bitcoin_exit_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "구매 과정을 취소하려고 해요. 정말 취소하시겠어요?",
        ),
        "buy_bitcoin_mapLoadingError_header":
            MessageLookupByLibrary.simpleMessage(
          "지도를 불러오지 못했어요",
        ),
        "buy_bitcoin_mapLoadingError_subheader":
            MessageLookupByLibrary.simpleMessage(
          "현재 Envoy에서 지도 데이터를 불러올 수 없어요. 연결을 확인하거나 나중에 다시 시도해 주세요.",
        ),
        "buy_bitcoin_purchaseComplete_heading":
            MessageLookupByLibrary.simpleMessage("구매 완료"),
        "buy_bitcoin_purchaseComplete_subheading":
            MessageLookupByLibrary.simpleMessage(
          "결제 방법과 네트워크 혼잡도에 따라 처리가 완료되기까지 시간이 걸릴 수 있어요.",
        ),
        "buy_bitcoin_purchaseError_contactRamp":
            MessageLookupByLibrary.simpleMessage("Ramp 고객 지원에 문의해 주세요."),
        "buy_bitcoin_purchaseError_contactStripe":
            MessageLookupByLibrary.simpleMessage("Stripe 고객 지원에 문의해 주세요."),
        "buy_bitcoin_purchaseError_heading":
            MessageLookupByLibrary.simpleMessage(
          "문제가 발생했어요",
        ),
        "buy_bitcoin_purchaseError_purchaseID":
            MessageLookupByLibrary.simpleMessage("구매 ID:"),
        "buy_defineLocation_selectState": MessageLookupByLibrary.simpleMessage(
          "주 선택",
        ),
        "camera_toast_couldntDecodeUr": MessageLookupByLibrary.simpleMessage(
          "UR을 디코딩하지 못했어요.",
        ),
        "camera_toast_invalidPairPayload": MessageLookupByLibrary.simpleMessage(
          "유효하지 않은 페어링 페이로드예요.",
        ),
        "camera_toast_notAValidAddress": MessageLookupByLibrary.simpleMessage(
          "유효한 주소가 아니에요.",
        ),
        "camera_toast_notAValidSeed": MessageLookupByLibrary.simpleMessage(
          "유효한 시드가 아니에요.",
        ),
        "card_coin_locked": MessageLookupByLibrary.simpleMessage("코인 잠김"),
        "card_coin_selected": MessageLookupByLibrary.simpleMessage("코인 선택됨"),
        "card_coin_unselected": MessageLookupByLibrary.simpleMessage("코인"),
        "card_coins_locked": MessageLookupByLibrary.simpleMessage("코인 잠김"),
        "card_coins_selected": MessageLookupByLibrary.simpleMessage("코인 선택됨"),
        "card_coins_unselected": MessageLookupByLibrary.simpleMessage("코인"),
        "card_label_of": MessageLookupByLibrary.simpleMessage("/"),
        "change_output_from_multiple_tags_modal_heading":
            MessageLookupByLibrary.simpleMessage("태그 선택"),
        "change_output_from_multiple_tags_modal_subehading":
            MessageLookupByLibrary.simpleMessage(
          "이 거래는 여러 태그의 코인을 사용해요. 잔돈에 어떤 태그를 지정하시겠어요?",
        ),
        "coinDetails_tagDetails":
            MessageLookupByLibrary.simpleMessage("태그 세부 정보"),
        "coincontrol_coin_change_spendable_tate_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "트랜잭션 ID가 클립보드에 복사되며 휴대폰의 다른 앱에서 볼 수 있어요.",
        ),
        "coincontrol_edit_transaction_available_balance":
            MessageLookupByLibrary.simpleMessage("사용 가능 잔액"),
        "coincontrol_edit_transaction_requiredAmount":
            MessageLookupByLibrary.simpleMessage("필요 금액"),
        "coincontrol_edit_transaction_selectedAmount":
            MessageLookupByLibrary.simpleMessage("선택한 금액"),
        "coincontrol_lock_coin_modal_cta1":
            MessageLookupByLibrary.simpleMessage(
          "잠금",
        ),
        "coincontrol_lock_coin_modal_subheading":
            MessageLookupByLibrary.simpleMessage("코인을 잠그면 거래에 사용할 수 없게 돼요"),
        "coincontrol_subsat_selectorWarning":
            MessageLookupByLibrary.simpleMessage(
          "1 sat/vb 미만은 고급 기능이에요.",
        ),
        "coincontrol_switchActivity":
            MessageLookupByLibrary.simpleMessage("활동"),
        "coincontrol_switchTags": MessageLookupByLibrary.simpleMessage("태그"),
        "coincontrol_txDetail_ReviewTransaction":
            MessageLookupByLibrary.simpleMessage("거래 검토"),
        "coincontrol_txDetail_cta1_passport":
            MessageLookupByLibrary.simpleMessage(
          "Passport로 서명하기",
        ),
        "coincontrol_txDetail_heading_passport":
            MessageLookupByLibrary.simpleMessage("거래에 서명할 \n준비가 됐어요"),
        "coincontrol_txDetail_subheading_passport":
            MessageLookupByLibrary.simpleMessage(
          "Passport로 서명하기 전에 거래 세부 정보가 올바른지 확인해 주세요.",
        ),
        "coincontrol_tx_add_note_subheading":
            MessageLookupByLibrary.simpleMessage(
          "거래에 대한 세부 정보를 저장해 두세요.",
        ),
        "coincontrol_tx_detail_amount_details":
            MessageLookupByLibrary.simpleMessage("세부 정보 보기"),
        "coincontrol_tx_detail_amount_to_sent":
            MessageLookupByLibrary.simpleMessage("보낼 금액"),
        "coincontrol_tx_detail_change": MessageLookupByLibrary.simpleMessage(
          "받은 잔돈",
        ),
        "coincontrol_tx_detail_cta1": MessageLookupByLibrary.simpleMessage(
          "거래 보내기",
        ),
        "coincontrol_tx_detail_cta2":
            MessageLookupByLibrary.simpleMessage("거래 편집"),
        "coincontrol_tx_detail_custom_fee_cta":
            MessageLookupByLibrary.simpleMessage("수수료 확인"),
        "coincontrol_tx_detail_custom_fee_insufficients_funds_25_prompt":
            MessageLookupByLibrary.simpleMessage("25% 초과"),
        "coincontrol_tx_detail_destination":
            MessageLookupByLibrary.simpleMessage(
          "수신처",
        ),
        "coincontrol_tx_detail_destination_details":
            MessageLookupByLibrary.simpleMessage("주소 보기"),
        "coincontrol_tx_detail_expand_changeReceived":
            MessageLookupByLibrary.simpleMessage("받은 잔돈"),
        "coincontrol_tx_detail_expand_coin":
            MessageLookupByLibrary.simpleMessage(
          "코인",
        ),
        "coincontrol_tx_detail_expand_coins":
            MessageLookupByLibrary.simpleMessage(
          "코인",
        ),
        "coincontrol_tx_detail_expand_heading":
            MessageLookupByLibrary.simpleMessage("거래 세부 정보"),
        "coincontrol_tx_detail_expand_spentFrom":
            MessageLookupByLibrary.simpleMessage("사용 출처"),
        "coincontrol_tx_detail_fee":
            MessageLookupByLibrary.simpleMessage("수수료"),
        "coincontrol_tx_detail_feeChange_information":
            MessageLookupByLibrary.simpleMessage(
          "수수료를 변경하면 코인 선택이 바뀔 수 있어요. 변경 후 다시 확인해 주세요.",
        ),
        "coincontrol_tx_detail_fee_alert": m3,
        "coincontrol_tx_detail_fee_custom":
            MessageLookupByLibrary.simpleMessage(
          "사용자 지정",
        ),
        "coincontrol_tx_detail_fee_fast": MessageLookupByLibrary.simpleMessage(
          "빠름",
        ),
        "coincontrol_tx_detail_fee_faster":
            MessageLookupByLibrary.simpleMessage(
          "빠름",
        ),
        "coincontrol_tx_detail_fee_slow": MessageLookupByLibrary.simpleMessage(
          "느림",
        ),
        "coincontrol_tx_detail_fee_standard":
            MessageLookupByLibrary.simpleMessage(
          "보통",
        ),
        "coincontrol_tx_detail_heading": MessageLookupByLibrary.simpleMessage(
          "거래를 보낼 \n준비가 됐어요",
        ),
        "coincontrol_tx_detail_high_fee_info_overlay_subheading":
            MessageLookupByLibrary.simpleMessage(
          "일부 소액 코인이 이 거래에서 제외됐어요. 선택한 수수료율에서는 포함하는 비용이 코인의 가치보다 커요.",
        ),
        "coincontrol_tx_detail_newFee": MessageLookupByLibrary.simpleMessage(
          "새 수수료",
        ),
        "coincontrol_tx_detail_no_change": MessageLookupByLibrary.simpleMessage(
          "잔돈 없음",
        ),
        "coincontrol_tx_detail_passport_cta2":
            MessageLookupByLibrary.simpleMessage(
          "거래 취소",
        ),
        "coincontrol_tx_detail_passport_subheading":
            MessageLookupByLibrary.simpleMessage("취소하면 거래 진행 상황이 모두 사라져요."),
        "coincontrol_tx_detail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "보내기 전에 거래 세부 정보가 올바른지 확인해 주세요.",
        ),
        "coincontrol_tx_detail_total":
            MessageLookupByLibrary.simpleMessage("합계"),
        "coincontrol_tx_history_tx_detail_note":
            MessageLookupByLibrary.simpleMessage("메모"),
        "coincontrol_unlock_coin_modal_cta1":
            MessageLookupByLibrary.simpleMessage(
          "잠금 해제",
        ),
        "coincontrol_unlock_coin_modal_subheading":
            MessageLookupByLibrary.simpleMessage("코인을 잠금 해제하면 거래에 사용할 수 있어요."),
        "coindetails_overlay_address":
            MessageLookupByLibrary.simpleMessage("주소"),
        "coindetails_overlay_at": MessageLookupByLibrary.simpleMessage("·"),
        "coindetails_overlay_block": MessageLookupByLibrary.simpleMessage("블록"),
        "coindetails_overlay_boostedFees": MessageLookupByLibrary.simpleMessage(
          "가속 수수료",
        ),
        "coindetails_overlay_confirmation":
            MessageLookupByLibrary.simpleMessage(
          "확인까지 남은 시간",
        ),
        "coindetails_overlay_confirmationIn":
            MessageLookupByLibrary.simpleMessage(
          "확인까지",
        ),
        "coindetails_overlay_confirmationIn_day":
            MessageLookupByLibrary.simpleMessage("일"),
        "coindetails_overlay_confirmationIn_days":
            MessageLookupByLibrary.simpleMessage("일"),
        "coindetails_overlay_confirmationIn_month":
            MessageLookupByLibrary.simpleMessage("개월"),
        "coindetails_overlay_confirmationIn_week":
            MessageLookupByLibrary.simpleMessage("주"),
        "coindetails_overlay_confirmationIn_weeks":
            MessageLookupByLibrary.simpleMessage("주"),
        "coindetails_overlay_confirmation_boost":
            MessageLookupByLibrary.simpleMessage("가속"),
        "coindetails_overlay_confirmations":
            MessageLookupByLibrary.simpleMessage(
          "승인 수",
        ),
        "coindetails_overlay_date": MessageLookupByLibrary.simpleMessage("날짜"),
        "coindetails_overlay_explorer":
            MessageLookupByLibrary.simpleMessage("탐색기"),
        "coindetails_overlay_heading": MessageLookupByLibrary.simpleMessage(
          "코인 세부 정보",
        ),
        "coindetails_overlay_modal_explorer_heading":
            MessageLookupByLibrary.simpleMessage("탐색기에서 열기"),
        "coindetails_overlay_modal_explorer_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy를 떠나 Foundation이 호스팅하는 블록체인 탐색기에서 이 거래를 확인하게 돼요. 계속하기 전에 프라이버시 측면의 장단점을 꼭 이해해 주세요. ",
        ),
        "coindetails_overlay_noBoostNoFunds_heading":
            MessageLookupByLibrary.simpleMessage("거래를 가속할 수 없어요"),
        "coindetails_overlay_noBoostNoFunds_subheading":
            MessageLookupByLibrary.simpleMessage(
          "선택할 수 있는 승인된 코인이나 잠금 해제된 코인이 부족하기 때문이에요. \n\n가능하다면 대기 중인 코인이 승인될 때까지 기다리거나 일부 코인의 잠금을 해제한 후 다시 시도해 주세요.",
        ),
        "coindetails_overlay_noCancelNoFunds_heading":
            MessageLookupByLibrary.simpleMessage("거래를 취소할 수 없어요"),
        "coindetails_overlay_noCanceltNoFunds_subheading":
            MessageLookupByLibrary.simpleMessage(
          "확인된 코인이나 잠금 해제된 코인이 부족해 이 거래를 취소할 수 없어요. \n\n가능하면 대기 중인 코인이 확인될 때까지 기다리거나, 일부 코인을 잠금 해제한 후 다시 시도해 주세요.",
        ),
        "coindetails_overlay_notes": MessageLookupByLibrary.simpleMessage("메모"),
        "coindetails_overlay_paymentID": MessageLookupByLibrary.simpleMessage(
          "결제 ID",
        ),
        "coindetails_overlay_rampFee": MessageLookupByLibrary.simpleMessage(
          "Ramp 수수료",
        ),
        "coindetails_overlay_rampID": MessageLookupByLibrary.simpleMessage(
          "Ramp ID",
        ),
        "coindetails_overlay_status":
            MessageLookupByLibrary.simpleMessage("상태"),
        "coindetails_overlay_status_confirmed":
            MessageLookupByLibrary.simpleMessage("확인됨"),
        "coindetails_overlay_status_pending":
            MessageLookupByLibrary.simpleMessage(
          "대기 중",
        ),
        "coindetails_overlay_stripeFee": MessageLookupByLibrary.simpleMessage(
          "Stripe 수수료",
        ),
        "coindetails_overlay_stripeID": MessageLookupByLibrary.simpleMessage(
          "Stripe ID",
        ),
        "coindetails_overlay_tag": MessageLookupByLibrary.simpleMessage("태그"),
        "coindetails_overlay_transactionID":
            MessageLookupByLibrary.simpleMessage(
          "트랜잭션 ID",
        ),
        "common_button_contactSupport": MessageLookupByLibrary.simpleMessage(
          "고객 지원 문의",
        ),
        "common_button_retry": MessageLookupByLibrary.simpleMessage("재시도"),
        "component_12WordSeed": MessageLookupByLibrary.simpleMessage("12단어 시드"),
        "component_24WordSeed": MessageLookupByLibrary.simpleMessage("24단어 시드"),
        "component_Apply": MessageLookupByLibrary.simpleMessage("적용"),
        "component_advanced": MessageLookupByLibrary.simpleMessage("고급"),
        "component_apply": MessageLookupByLibrary.simpleMessage("적용"),
        "component_areYouSure":
            MessageLookupByLibrary.simpleMessage("정말 계속하시겠어요?"),
        "component_back": MessageLookupByLibrary.simpleMessage("뒤로"),
        "component_cancel": MessageLookupByLibrary.simpleMessage("취소"),
        "component_confirm": MessageLookupByLibrary.simpleMessage("확인"),
        "component_content": MessageLookupByLibrary.simpleMessage("내용"),
        "component_continue": MessageLookupByLibrary.simpleMessage("계속"),
        "component_delete": MessageLookupByLibrary.simpleMessage("삭제"),
        "component_device": MessageLookupByLibrary.simpleMessage("기기"),
        "component_dismiss": MessageLookupByLibrary.simpleMessage("닫기"),
        "component_done": MessageLookupByLibrary.simpleMessage("완료"),
        "component_dontShowAgain": MessageLookupByLibrary.simpleMessage(
          "다시 표시하지 않기",
        ),
        "component_exit": MessageLookupByLibrary.simpleMessage("나가기"),
        "component_filter": MessageLookupByLibrary.simpleMessage("필터"),
        "component_filter_button_all":
            MessageLookupByLibrary.simpleMessage("전체"),
        "component_goToSettings":
            MessageLookupByLibrary.simpleMessage("설정으로 이동"),
        "component_learnMore": MessageLookupByLibrary.simpleMessage("더 알아보기"),
        "component_minishield_buy": MessageLookupByLibrary.simpleMessage("구매"),
        "component_next": MessageLookupByLibrary.simpleMessage("다음"),
        "component_no": MessageLookupByLibrary.simpleMessage("아니요"),
        "component_notificationText": MessageLookupByLibrary.simpleMessage(
          "Tor 연결에 문제가 있어요",
        ),
        "component_ok": MessageLookupByLibrary.simpleMessage("확인"),
        "component_recover": MessageLookupByLibrary.simpleMessage("복구하기"),
        "component_recoverWithQR": MessageLookupByLibrary.simpleMessage(
          "QR 코드로 복구하기",
        ),
        "component_redeem": MessageLookupByLibrary.simpleMessage("사용"),
        "component_reset": MessageLookupByLibrary.simpleMessage("초기화"),
        "component_resetFilter": MessageLookupByLibrary.simpleMessage("필터 초기화"),
        "component_resetSorting":
            MessageLookupByLibrary.simpleMessage("정렬 초기화"),
        "component_retry": MessageLookupByLibrary.simpleMessage("재시도"),
        "component_save": MessageLookupByLibrary.simpleMessage("저장"),
        "component_searching": MessageLookupByLibrary.simpleMessage("검색 중"),
        "component_skip": MessageLookupByLibrary.simpleMessage("건너뛰기"),
        "component_sortBy": MessageLookupByLibrary.simpleMessage("정렬 기준"),
        "component_tryAgain": MessageLookupByLibrary.simpleMessage("다시 시도"),
        "component_unpair": MessageLookupByLibrary.simpleMessage("페어링 해제"),
        "component_update": MessageLookupByLibrary.simpleMessage("업데이트"),
        "component_warning": MessageLookupByLibrary.simpleMessage("경고"),
        "component_yes": MessageLookupByLibrary.simpleMessage("예"),
        "componet_disconnect": MessageLookupByLibrary.simpleMessage("연결 해제"),
        "contactRampForSupport": MessageLookupByLibrary.simpleMessage(
          "Ramp 고객 지원 문의",
        ),
        "contactStripeForSupport": MessageLookupByLibrary.simpleMessage(
          "Stripe 고객 지원 문의",
        ),
        "copyToClipboard_address": MessageLookupByLibrary.simpleMessage(
          "주소가 클립보드에 복사되며 휴대폰의 다른 앱에서 볼 수 있어요.",
        ),
        "copyToClipboard_txid": MessageLookupByLibrary.simpleMessage(
          "트랜잭션 ID가 클립보드에 복사되며 휴대폰의 다른 앱에서 볼 수 있어요.",
        ),
        "create_first_tag_modal_1_2_subheading":
            MessageLookupByLibrary.simpleMessage(
                "태그를 사용하면 코인을 편리하게 정리할 수 있어요."),
        "create_first_tag_modal_2_2_ie_text_field":
            MessageLookupByLibrary.simpleMessage("새 태그 입력 예: 거래소"),
        "create_first_tag_modal_2_2_suggest":
            MessageLookupByLibrary.simpleMessage(
          "추천",
        ),
        "create_second_tag_modal_2_2_mostUsed":
            MessageLookupByLibrary.simpleMessage("자주 사용"),
        "delete_emptyTag_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이 태그를 정말 삭제하시겠어요?",
        ),
        "delete_tag_modal_cta2": MessageLookupByLibrary.simpleMessage("태그 삭제"),
        "delete_tag_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "이 태그를 삭제하면 해당 코인은 자동으로 태그 없음으로 표시돼요.",
        ),
        "delete_wallet_for_good_error_content":
            MessageLookupByLibrary.simpleMessage(
          "암호화된 지갑 데이터를 삭제하려 했지만 Envoy가 Foundation 서버에 연결하지 못했어요. 다시 시도하거나 고객 지원에 문의해 주세요.",
        ),
        "delete_wallet_for_good_error_title":
            MessageLookupByLibrary.simpleMessage(
          "삭제 실패",
        ),
        "delete_wallet_for_good_instant_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Android는 24시간마다 Envoy 데이터를 자동으로 백업해요.\n\nAndroid 자동 백업에서 Envoy 시드를 즉시 제거하려면 기기 [[설정]]에서 수동으로 백업할 수 있어요.",
        ),
        "delete_wallet_for_good_loading_heading":
            MessageLookupByLibrary.simpleMessage("Envoy 지갑 삭제 중"),
        "delete_wallet_for_good_modal_cta2":
            MessageLookupByLibrary.simpleMessage(
          "지갑 삭제",
        ),
        "delete_wallet_for_good_modal_subheading":
            MessageLookupByLibrary.simpleMessage("Envoy 지갑을 정말 삭제하시겠어요?"),
        "delete_wallet_for_good_success_heading":
            MessageLookupByLibrary.simpleMessage("지갑을 삭제했어요"),
        "descriptor_toast_descriptorCopied":
            MessageLookupByLibrary.simpleMessage(
          "디스크립터가 클립보드에 복사됐어요.",
        ),
        "descriptor_toast_signatureCopied":
            MessageLookupByLibrary.simpleMessage(
          "서명이 클립보드에 복사됐어요.",
        ),
        "device_deviceDetailsPrimeRemoved_accessoryRemoved":
            MessageLookupByLibrary.simpleMessage(
                "액세서리 제거됨. Passport를 다시 연결하세요."),
        "device_deviceDetailsPrimeRemoved_completeAccessorySetup":
            MessageLookupByLibrary.simpleMessage("액세서리 설정 완료하기"),
        "device_deviceDetailsPrimeRemoved_pairPassportAgain":
            MessageLookupByLibrary.simpleMessage("Passport 다시 페어링"),
        "device_deviceDetailsPrimeRemoved_reconnectPassport":
            MessageLookupByLibrary.simpleMessage("Passport 다시 연결"),
        "device_deviceDetailsPrime_connected":
            MessageLookupByLibrary.simpleMessage(
          "연결됨",
        ),
        "device_deviceDetailsPrime_connection":
            MessageLookupByLibrary.simpleMessage("연결"),
        "device_deviceDetailsPrime_disconnected":
            MessageLookupByLibrary.simpleMessage("연결 해제됨"),
        "device_deviceDetailsPrime_securityCheck":
            MessageLookupByLibrary.simpleMessage("보안 점검"),
        "devices_connectingToPrime_content":
            MessageLookupByLibrary.simpleMessage(
          "두 기기를 가까이 두세요.",
        ),
        "devices_connectingToPrime_header":
            MessageLookupByLibrary.simpleMessage(
          "Passport에 연결 중",
        ),
        "devices_connectionFailedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 Passport Prime에 연결하지 못했어요. Passport Prime이 켜져 있고, Bluetooth가 활성화되어 있으며, 다른 기기에 이미 연결되어 있지 않은지 확인해 주세요.",
        ),
        "devices_connectionFailedModal_header":
            MessageLookupByLibrary.simpleMessage("연결 실패"),
        "devices_empty_modal_video_cta1": MessageLookupByLibrary.simpleMessage(
          "Passport 구매",
        ),
        "devices_empty_modal_video_cta2": MessageLookupByLibrary.simpleMessage(
          "나중에 보기",
        ),
        "devices_empty_text_explainer": MessageLookupByLibrary.simpleMessage(
          "Passport로 비트코인을 안전하게 지키세요.",
        ),
        "devices_firmwareUpdateModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime 펌웨어 업데이트는 기기에서 시작해야 해요. Settings > Update로 이동해 주세요.",
        ),
        "devices_firmwareUpdateModal_header":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime에서 시작하세요",
        ),
        "devices_reconnectedSuccess_content":
            MessageLookupByLibrary.simpleMessage(
          "이제 기기를 사용할 수 있어요.",
        ),
        "devices_reconnectedSuccess_header":
            MessageLookupByLibrary.simpleMessage(
          "기기를 다시 연결했어요!",
        ),
        "devices_reconnecting_content": MessageLookupByLibrary.simpleMessage(
          "Passport Prime에 연결 중",
        ),
        "devices_reconnecting_header": MessageLookupByLibrary.simpleMessage(
          "다시 연결 중",
        ),
        "empty_tag_modal_subheading": m4,
        "envoy_account_tos_cta": MessageLookupByLibrary.simpleMessage("동의합니다"),
        "envoy_account_tos_heading": MessageLookupByLibrary.simpleMessage(
          "Passport 이용 약관을 검토하고 동의해 주세요",
        ),
        "envoy_cameraPermissionRequest": MessageLookupByLibrary.simpleMessage(
          "QR 코드를 스캔하려면 Envoy에 카메라 접근 권한이 필요해요. 설정에서 카메라 권한을 허용해 주세요.",
        ),
        "envoy_cameraPermissionRequest_Header":
            MessageLookupByLibrary.simpleMessage("권한 필요"),
        "envoy_faq_answer_1": MessageLookupByLibrary.simpleMessage(
          "Envoy는 iOS와 Android에서 사용할 수 있는 비트코인 모바일 지갑이자 Passport 컴패니언 앱이에요.",
        ),
        "envoy_faq_answer_10": MessageLookupByLibrary.simpleMessage(
          "아니요, 누구나 새 펌웨어를 직접 다운로드하고 검증해 설치할 수 있어요. 자세한 내용은 [[여기]]를 참고하세요.",
        ),
        "envoy_faq_answer_11": MessageLookupByLibrary.simpleMessage(
          "물론이에요, Envoy로 관리하고 연동할 수 있는 Passport의 수에는 제한이 없어요.",
        ),
        "envoy_faq_answer_12": MessageLookupByLibrary.simpleMessage(
          "네, Envoy를 사용하면 여러 계정을 간편하게 관리할 수 있어요.",
        ),
        "envoy_faq_answer_13": MessageLookupByLibrary.simpleMessage(
          "Envoy는 주로 QR 코드로 통신하지만, 펌웨어 업데이트는 microSD 카드를 통해 휴대폰에서 전달돼요. Passport에는 휴대폰용 microSD 어댑터가 포함되어 있어요.",
        ),
        "envoy_faq_answer_14": MessageLookupByLibrary.simpleMessage(
          "네, 다만 주소나 UTXO 라벨 같은 지갑별 정보는 Envoy로 복사되거나 Envoy에서 복사되지 않는다는 점에 유의하세요.",
        ),
        "envoy_faq_answer_15": MessageLookupByLibrary.simpleMessage(
          "QR을 지원하는 하드웨어 지갑은 대부분 매우 비슷한 방식으로 통신하므로 가능할 수도 있지만, 공식적으로 지원하지는 않아요. Envoy는 오픈 소스이므로 다른 QR 기반 하드웨어 지갑의 지원 추가를 언제든 환영해요!",
        ),
        "envoy_faq_answer_16": MessageLookupByLibrary.simpleMessage(
          "현재 Envoy는 ‘온체인’ 비트코인만 지원해요. 향후 Lightning을 지원할 예정이에요.",
        ),
        "envoy_faq_answer_17": MessageLookupByLibrary.simpleMessage(
          "휴대폰을 습득한 사람이 Envoy에 접근하려면 먼저 휴대폰 운영체제의 PIN이나 생체 인증을 통과해야 해요. 만에 하나 이를 통과하면, 공격자는 Envoy 모바일 지갑에서 자금을 보내고 연결된 Passport 계정에 보관된 비트코인 금액을 볼 수 있어요. 하지만 모든 거래는 페어링된 Passport 기기의 승인을 받아야 하므로 Passport의 자금은 안전해요.",
        ),
        "envoy_faq_answer_18": MessageLookupByLibrary.simpleMessage(
          "Passport와 함께 사용하면 Envoy는 하드웨어 지갑에 연결된 ‘보기 전용’ 지갑으로 작동해요. 즉, Envoy는 거래를 생성할 수 있지만 Passport만 제공할 수 있는 승인 없이는 그 거래를 사용할 수 없어요. Passport가 \'콜드 스토리지\'이고 Envoy는 인터넷에 연결된 인터페이스일 뿐이에요! Envoy로 모바일 지갑을 만들면 키가 휴대폰에 안전하게 저장되지만, 그 모바일 지갑은 콜드 스토리지로 간주되지 않아요. 이는 Passport에 연결된 계정의 보안에 전혀 영향을 주지 않아요.",
        ),
        "envoy_faq_answer_19": MessageLookupByLibrary.simpleMessage(
          "네, Envoy는 Electrum 또는 Esplora 서버 프로토콜을 통해 개인 노드에 연결할 수 있어요. 직접 운영하는 서버에 연결하려면 Envoy의 네트워크 설정에서 제공된 QR을 스캔하거나 URL을 입력하세요.",
        ),
        "envoy_faq_answer_2": MessageLookupByLibrary.simpleMessage(
          "Envoy는 프라이버시를 희생하지 않으면서도 어떤 비트코인 지갑보다 쉽게 사용할 수 있도록 설계됐어요. Envoy 매직 백업을 사용하면 시드 단어 없이 60초 만에 자기 수탁형 비트코인 모바일 지갑을 설정할 수 있어요! Passport 사용자는 기기를 Envoy에 연결해 간편한 설정, 펌웨어 업데이트, 단순한 비트코인 지갑 경험을 누릴 수 있어요.",
        ),
        "envoy_faq_answer_20": MessageLookupByLibrary.simpleMessage(
          "Envoy를 다운로드하고 설치하는 데 개인정보가 전혀 필요하지 않으며, Envoy는 프라이버시를 보호하는 프로토콜인 Tor를 통해 인터넷에 연결할 수 있어요. 따라서 Foundation은 사용자가 누구인지 알 수 없어요. 또한 고급 사용자는 자신의 비트코인 노드에 연결해 Foundation 서버에 대한 의존을 완전히 없앨 수 있어요.",
        ),
        "envoy_faq_answer_21": MessageLookupByLibrary.simpleMessage(
          "네. 버전 1.4.0부터 Envoy는 코인 \'태그 지정\'과 함께 완전한 코인 선택 기능을 지원해요.",
        ),
        "envoy_faq_answer_22": MessageLookupByLibrary.simpleMessage(
          "현재 Envoy는 일괄 송금을 지원하지 않아요.",
        ),
        "envoy_faq_answer_23": MessageLookupByLibrary.simpleMessage(
          "네. 버전 1.4.0부터 Envoy에서는 채굴 수수료를 자유롭게 설정할 수 있으며, ‘보통’과 ‘빠름’ 두 가지 빠른 선택 수수료 옵션도 제공해요. \'보통\'은 60분 이내, \'빠름\'은 10분 이내에 거래가 완료되는 것을 목표로 해요. 이는 거래를 생성할 때의 네트워크 혼잡도를 기준으로 한 예상치이며, 거래를 확정하기 전에 항상 두 옵션의 비용을 확인할 수 있어요.",
        ),
        "envoy_faq_answer_24": MessageLookupByLibrary.simpleMessage(
          "네! v1.7.0부터 Envoy에서 비트코인을 구매해 모바일 계정이나 연결된 Passport 계정으로 자동 입금받을 수 있어요. 메인 계정 화면에서 구매 버튼을 탭하기만 하면 돼요.",
        ),
        "envoy_faq_answer_3": MessageLookupByLibrary.simpleMessage(
          "Envoy는 매직 백업을 비롯해 강력한 계정 관리 및 프라이버시 기능을 갖춘 간편한 비트코인 지갑이에요. Passport 하드웨어 지갑과 함께 Envoy를 사용해 설정, 펌웨어 업데이트 등을 해 보세요.",
        ),
        "envoy_faq_answer_4": MessageLookupByLibrary.simpleMessage(
          "매직 백업은 비트코인 모바일 지갑을 설정하고 백업하는 가장 쉬운 방법이에요. 매직 백업은 모바일 지갑 시드를 종단간 암호화해 iCloud 키체인 또는 Android 자동 백업에 저장해요. 모든 앱 데이터는 시드로 암호화되어 Foundation 서버에 저장돼요. 60초 만에 지갑을 설정하고, 휴대폰을 잃어버려도 자동으로 복원할 수 있어요!",
        ),
        "envoy_faq_answer_5": MessageLookupByLibrary.simpleMessage(
          "Envoy를 모바일 지갑으로 사용하려는 사용자에게 매직 백업은 완전히 선택 사항이에요. 모바일 지갑 시드 단어와 백업 파일을 직접 관리하고 싶다면 지갑 설정 단계에서 \'시드 단어 수동 설정\'을 선택하세요.",
        ),
        "envoy_faq_answer_6": MessageLookupByLibrary.simpleMessage(
          "Envoy 백업 파일에는 앱 설정, 계정 정보, 거래 라벨이 들어 있어요. 이 파일은 모바일 지갑 시드 단어로 암호화돼요. 매직 백업 사용자의 경우 이 파일은 완전히 암호화된 상태로 Foundation 서버에 저장돼요. 수동으로 백업하는 Envoy 사용자는 백업 파일을 다운로드해 원하는 곳에 보관할 수 있어요. 휴대폰, 개인 클라우드 서버, microSD 카드나 USB 드라이브 같은 물리적 저장 매체를 자유롭게 조합해 보관할 수 있어요.",
        ),
        "envoy_faq_answer_7": MessageLookupByLibrary.simpleMessage(
          "아니요, Envoy의 핵심 기능은 항상 무료로 사용할 수 있어요. 향후 선택형 유료 서비스나 구독을 도입할 수도 있어요.",
        ),
        "envoy_faq_answer_8": MessageLookupByLibrary.simpleMessage(
          "네, Foundation의 모든 제품처럼 Envoy도 완전한 오픈 소스예요. Envoy에는 Passport 펌웨어와 동일한 [[GPLv3]] 라이선스가 적용돼요. 소스 코드를 확인하려면 [[여기]]를 탭하세요.",
        ),
        "envoy_faq_answer_9": MessageLookupByLibrary.simpleMessage(
          "아니요, 저희는 Passport가 최대한 다양한 소프트웨어 지갑과 호환되도록 하는 데 자부심을 갖고 있어요. 튜토리얼을 포함한 전체 목록은 [[여기]]에서 확인하세요.",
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
          "Envoy란 무엇인가요?",
        ),
        "envoy_faq_question_10": MessageLookupByLibrary.simpleMessage(
          "Passport 펌웨어를 업데이트하려면 꼭 Envoy를 사용해야 하나요?",
        ),
        "envoy_faq_question_11": MessageLookupByLibrary.simpleMessage(
          "Envoy로 Passport를 두 대 이상 관리할 수 있나요?",
        ),
        "envoy_faq_question_12": MessageLookupByLibrary.simpleMessage(
          "하나의 Passport에서 여러 계정을 관리할 수 있나요?",
        ),
        "envoy_faq_question_13": MessageLookupByLibrary.simpleMessage(
          "Envoy는 Passport와 어떻게 통신하나요?",
        ),
        "envoy_faq_question_14": MessageLookupByLibrary.simpleMessage(
          "Sparrow Wallet 같은 다른 소프트웨어와 Envoy를 함께 사용할 수 있나요?",
        ),
        "envoy_faq_question_15": MessageLookupByLibrary.simpleMessage(
          "Envoy로 다른 하드웨어 지갑을 관리할 수 있나요?",
        ),
        "envoy_faq_question_16": MessageLookupByLibrary.simpleMessage(
          "Envoy는 Lightning 네트워크와 호환되나요?",
        ),
        "envoy_faq_question_17": MessageLookupByLibrary.simpleMessage(
          "Envoy가 설치된 휴대폰을 잃어버리면 어떻게 되나요?",
        ),
        "envoy_faq_question_18": MessageLookupByLibrary.simpleMessage(
          "Envoy는 ‘콜드 스토리지’에 해당하나요?",
        ),
        "envoy_faq_question_19": MessageLookupByLibrary.simpleMessage(
          "Envoy를 내 비트코인 노드에 연결할 수 있나요?",
        ),
        "envoy_faq_question_2": MessageLookupByLibrary.simpleMessage(
          "왜 Envoy를 사용해야 하나요?",
        ),
        "envoy_faq_question_20": MessageLookupByLibrary.simpleMessage(
          "Envoy는 내 프라이버시를 어떻게 보호하나요?",
        ),
        "envoy_faq_question_21": MessageLookupByLibrary.simpleMessage(
          "Envoy는 코인 컨트롤을 지원하나요?",
        ),
        "envoy_faq_question_22": MessageLookupByLibrary.simpleMessage(
          "Envoy는 일괄 송금을 지원하나요?",
        ),
        "envoy_faq_question_23": MessageLookupByLibrary.simpleMessage(
          "Envoy에서 채굴 수수료를 직접 설정할 수 있나요?",
        ),
        "envoy_faq_question_24": MessageLookupByLibrary.simpleMessage(
          "Envoy에서 비트코인을 구매할 수 있나요?",
        ),
        "envoy_faq_question_3": MessageLookupByLibrary.simpleMessage(
          "Envoy로 무엇을 할 수 있나요?",
        ),
        "envoy_faq_question_4": MessageLookupByLibrary.simpleMessage(
          "Envoy 매직 백업이란 무엇인가요?",
        ),
        "envoy_faq_question_5": MessageLookupByLibrary.simpleMessage(
          "Envoy 매직 백업을 꼭 사용해야 하나요?",
        ),
        "envoy_faq_question_6": MessageLookupByLibrary.simpleMessage(
          "Envoy 백업 파일이란 무엇인가요?",
        ),
        "envoy_faq_question_7": MessageLookupByLibrary.simpleMessage(
          "Envoy는 유료인가요?",
        ),
        "envoy_faq_question_8": MessageLookupByLibrary.simpleMessage(
          "Envoy는 오픈 소스인가요?",
        ),
        "envoy_faq_question_9": MessageLookupByLibrary.simpleMessage(
          "Passport로 거래하려면 꼭 Envoy를 사용해야 하나요?",
        ),
        "envoy_fw_fail_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy가 펌웨어를 microSD 카드에 복사하지 못했어요.",
        ),
        "envoy_fw_fail_subheading": MessageLookupByLibrary.simpleMessage(
          "microSD 카드가 휴대폰에 제대로 삽입됐는지 확인한 후 다시 시도해 주세요. 또는 저희 [[GitHub]]에서 펌웨어를 다운로드할 수도 있어요.",
        ),
        "envoy_fw_intro_cta": MessageLookupByLibrary.simpleMessage("펌웨어 다운로드"),
        "envoy_fw_intro_heading": MessageLookupByLibrary.simpleMessage(
          "다음으로 Passport 펌웨어를 업데이트해 볼게요",
        ),
        "envoy_fw_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Envoy를 사용하면 동봉된 microSD 어댑터로 휴대폰에서 Passport를 업데이트할 수 있어요.\n\n고급 사용자는 [[여기를 탭해]] 컴퓨터에서 직접 펌웨어를 다운로드하고 검증할 수 있어요.",
        ),
        "envoy_fw_ios_instructions_heading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy의 microSD 카드 접근을 허용해 주세요",
        ),
        "envoy_fw_ios_instructions_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 microSD 카드에 파일을 복사할 수 있도록 접근을 허용해 주세요. 둘러보기, PASSPORT-SD, 열기 순으로 탭하세요.",
        ),
        "envoy_fw_microsd_fails_cta2": MessageLookupByLibrary.simpleMessage(
          "GitHub에서 다운로드",
        ),
        "envoy_fw_microsd_fails_heading": MessageLookupByLibrary.simpleMessage(
          "죄송해요, 지금은 펌웨어 업데이트를 가져올 수 없어요.",
        ),
        "envoy_fw_microsd_heading": MessageLookupByLibrary.simpleMessage(
          "휴대폰에 microSD 카드를 넣어 주세요",
        ),
        "envoy_fw_microsd_subheading": MessageLookupByLibrary.simpleMessage(
          "제공된 microSD 카드 어댑터를 휴대폰에 꽂은 다음, microSD 카드를 어댑터에 넣어 주세요.",
        ),
        "envoy_fw_passport_heading": MessageLookupByLibrary.simpleMessage(
          "microSD 카드를 빼서 Passport에 넣어 주세요",
        ),
        "envoy_fw_passport_onboarded_subheading":
            MessageLookupByLibrary.simpleMessage(
          "microSD 카드를 Passport에 넣고 Settings -> Firmware -> Update Firmware로 이동해 주세요.\n\n이 작업을 하기 전에 Passport의 배터리가 충분한지 확인해 주세요.",
        ),
        "envoy_fw_passport_subheading": MessageLookupByLibrary.simpleMessage(
          "microSD 카드를 Passport에 넣은 다음 안내에 따라 진행해 주세요. \n\n이 작업을 하기 전에 Passport의 배터리가 충분한지 확인해 주세요.",
        ),
        "envoy_fw_progress_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy가 펌웨어를\nmicroSD 카드에 복사하는 중이에요",
        ),
        "envoy_fw_progress_subheading": MessageLookupByLibrary.simpleMessage(
          "몇 초 정도 걸릴 수 있어요. microSD 카드를 빼지 마세요.",
        ),
        "envoy_fw_success_heading": MessageLookupByLibrary.simpleMessage(
          "펌웨어를\nmicroSD 카드에 복사했어요",
        ),
        "envoy_fw_success_subheading": MessageLookupByLibrary.simpleMessage(
          "휴대폰에서 microSD 카드를 빼기 전에 파일 관리자에서 SD 카드 마운트 해제 버튼을 꼭 탭해 주세요.",
        ),
        "envoy_fw_success_subheading_ios": MessageLookupByLibrary.simpleMessage(
          "최신 펌웨어가 microSD 카드에 복사되었으며 Passport에 적용할 준비가 됐어요.",
        ),
        "envoy_pin_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Passport에 6~12자리 PIN을 입력해 주세요",
        ),
        "envoy_pin_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Passport는 시작할 때마다 PIN을 요구해요. 고유한 PIN을 사용하고 적어 두는 것을 권장해요.\n\nPIN을 잊어버리면 Passport를 복구할 방법이 없으며 기기를 영구적으로 사용할 수 없게 돼요.",
        ),
        "envoy_pp_new_seed_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "이제 시드의 암호화된 백업을 만들어 주세요",
        ),
        "envoy_pp_new_seed_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport가 시드와 기기 설정을 암호화된 microSD 카드에 백업해요.",
        ),
        "envoy_pp_new_seed_heading": MessageLookupByLibrary.simpleMessage(
          "Passport에서 \nCreate New Seed를 선택하세요",
        ),
        "envoy_pp_new_seed_subheading": MessageLookupByLibrary.simpleMessage(
          "오픈 소스 진성 난수 생성기인 Passport의 Avalanche Noise Source가 강력한 시드를 만드는 데 도움을 줘요.",
        ),
        "envoy_pp_new_seed_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "축하해요, 새 시드가 생성됐어요",
        ),
        "envoy_pp_new_seed_success_subheading":
            MessageLookupByLibrary.simpleMessage(
                "다음으로 Envoy와 Passport를 연결할게요."),
        "envoy_pp_restore_backup_heading": MessageLookupByLibrary.simpleMessage(
          "Passport에서\nRestore Backup을 선택해 주세요",
        ),
        "envoy_pp_restore_backup_password_heading":
            MessageLookupByLibrary.simpleMessage("백업 복호화"),
        "envoy_pp_restore_backup_password_subheading":
            MessageLookupByLibrary.simpleMessage(
          "백업 파일을 복호화하려면 백업 파일을 만들 때 표시된 20자리 백업 코드를 입력해 주세요.\n\n이 코드를 잃어버렸거나 잊었다면 대신 시드 단어로 복원할 수 있어요.",
        ),
        "envoy_pp_restore_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이 기능을 사용하면 다른 Passport의 암호화된 microSD 백업으로 Passport를 복원할 수 있어요.\n\n백업을 복호화하려면 비밀번호가 필요해요.",
        ),
        "envoy_pp_restore_backup_success_heading":
            MessageLookupByLibrary.simpleMessage("백업 파일을 복원했어요"),
        "envoy_pp_restore_seed_heading": MessageLookupByLibrary.simpleMessage(
          "Passport에서\nRestore Seed를 선택해 주세요",
        ),
        "envoy_pp_restore_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "기존 12단어 또는 24단어 시드를 복원할 때 이 기능을 사용해 주세요.",
        ),
        "envoy_pp_restore_seed_success_heading":
            MessageLookupByLibrary.simpleMessage("시드를 복원했어요"),
        "envoy_pp_setup_intro_cta1": MessageLookupByLibrary.simpleMessage(
          "새 시드 생성",
        ),
        "envoy_pp_setup_intro_cta2":
            MessageLookupByLibrary.simpleMessage("시드 복원"),
        "envoy_pp_setup_intro_cta3":
            MessageLookupByLibrary.simpleMessage("백업 복원"),
        "envoy_pp_setup_intro_heading": MessageLookupByLibrary.simpleMessage(
          "Passport를 어떻게 설정하시겠어요?",
        ),
        "envoy_pp_setup_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "Passport를 새로 사용하는 경우 새 시드를 생성하거나, 시드 단어로 지갑을 복원하거나, 기존 Passport의 백업을 복원할 수 있어요.",
        ),
        "envoy_scv_intro_heading": MessageLookupByLibrary.simpleMessage(
          "먼저 Passport가 안전한지 확인해 볼게요",
        ),
        "envoy_scv_intro_subheading": MessageLookupByLibrary.simpleMessage(
          "이 보안 점검으로 배송 중 Passport가 변조되지 않았는지 확인해요.",
        ),
        "envoy_scv_result_error_heading": MessageLookupByLibrary.simpleMessage(
          "연결 실패",
        ),
        "envoy_scv_result_error_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 보안 점검 서버에 연결하지 못했어요. 연결 상태를 확인하고 다시 시도해 주세요.",
        ),
        "envoy_scv_result_fail_cta1":
            MessageLookupByLibrary.simpleMessage("문의하기"),
        "envoy_scv_result_fail_heading": MessageLookupByLibrary.simpleMessage(
          "Passport가 안전하지 않을 수 있어요",
        ),
        "envoy_scv_result_fail_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 Passport의 보안을 확인하지 못했어요. 도움이 필요하면 문의해 주세요.",
        ),
        "envoy_scv_result_ok_heading": MessageLookupByLibrary.simpleMessage(
          "Passport가 안전해요",
        ),
        "envoy_scv_result_ok_subheading": MessageLookupByLibrary.simpleMessage(
          "다음으로 Passport를 보호할 PIN을 만들어 주세요",
        ),
        "envoy_scv_scan_qr_heading": MessageLookupByLibrary.simpleMessage(
          "다음으로 Passport 화면의 QR 코드를 스캔해 주세요",
        ),
        "envoy_scv_scan_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "이 QR 코드로 확인을 완료하고 일부 Passport 정보를 Envoy와 공유해요.",
        ),
        "envoy_scv_show_qr_heading": MessageLookupByLibrary.simpleMessage(
          "Passport에서 Envoy App을 선택하고 이 QR 코드를 스캔해 주세요",
        ),
        "envoy_scv_show_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "이 QR 코드는 확인 및 설정에 필요한 정보를 제공해요.",
        ),
        "envoy_support_community": MessageLookupByLibrary.simpleMessage("커뮤니티"),
        "envoy_support_documentation":
            MessageLookupByLibrary.simpleMessage("문서"),
        "envoy_support_email": MessageLookupByLibrary.simpleMessage("이메일"),
        "envoy_support_telegram":
            MessageLookupByLibrary.simpleMessage("Telegram"),
        "envoy_welcome_screen_cta1": MessageLookupByLibrary.simpleMessage(
          "매직 백업 활성화",
        ),
        "envoy_welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "시드 단어 직접 설정",
        ),
        "envoy_welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "새 지갑 만들기",
        ),
        "envoy_welcome_screen_subheading": MessageLookupByLibrary.simpleMessage(
          "원활한 설정을 위해 [[매직 백업]] 활성화를 권장해요.\n\n고급 사용자는 지갑 시드를 직접 생성하거나 복원할 수 있어요.",
        ),
        "erase_wallet_with_balance_modal_CTA1":
            MessageLookupByLibrary.simpleMessage("내 계정으로 돌아가기"),
        "erase_wallet_with_balance_modal_CTA2":
            MessageLookupByLibrary.simpleMessage("그래도 계정 삭제"),
        "erase_wallet_with_balance_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 지갑을 삭제하기 전에 계정을 비워 주세요. \n완료한 후 백업 > 지갑 및 백업 지우기로 이동해 주세요.",
        ),
        "exploreAddresses_listFilter_unused":
            MessageLookupByLibrary.simpleMessage(
          "미사용",
        ),
        "exploreAddresses_listFilter_used":
            MessageLookupByLibrary.simpleMessage(
          "사용됨",
        ),
        "exploreAddresses_listFilter_zeroBalance":
            MessageLookupByLibrary.simpleMessage("잔액 0"),
        "exploreAddresses_listModal_backToList":
            MessageLookupByLibrary.simpleMessage("목록으로 돌아가기"),
        "exploreAddresses_listModal_content":
            MessageLookupByLibrary.simpleMessage(
          "이 주소는 이미 한 번 이상 사용됐어요. 프라이버시를 위해 비트코인을 받을 때는 새 주소를 사용하는 것이 좋아요.",
        ),
        "exploreAddresses_listModal_showAddress":
            MessageLookupByLibrary.simpleMessage("주소 보기"),
        "exploreAddresses_list_header": MessageLookupByLibrary.simpleMessage(
          "주소 탐색",
        ),
        "exploreAddresses_qr_derivationPath":
            MessageLookupByLibrary.simpleMessage(
          "파생 경로",
        ),
        "exploreAddresses_qr_header": m5,
        "exploreAddresses_qr_warningReused":
            MessageLookupByLibrary.simpleMessage(
          "이미 사용된 주소예요. 프라이버시를 지키려면 주소를 재사용하지 마세요. ",
        ),
        "exploreAddresses_searchError_continueSearching":
            MessageLookupByLibrary.simpleMessage("계속 검색"),
        "exploreAddresses_searchError_notFound": m6,
        "exploreAdresses_activityOptions_deleteAccount":
            MessageLookupByLibrary.simpleMessage("계정 삭제"),
        "exploreAdresses_activityOptions_editAccountName":
            MessageLookupByLibrary.simpleMessage("계정 이름 편집"),
        "exploreAdresses_activityOptions_exploreAddresses":
            MessageLookupByLibrary.simpleMessage("주소 탐색"),
        "exploreAdresses_activityOptions_showDescriptor":
            MessageLookupByLibrary.simpleMessage("디스크립터 보기"),
        "exploreAdresses_activityOptions_signMessage":
            MessageLookupByLibrary.simpleMessage("메시지 서명"),
        "export_backup_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "이 암호화된 파일에는 라벨, 계정, 설정 등 유용한 지갑 데이터가 담겨 있어요.\n이 파일은 모바일 지갑 시드로 암호화되어 있어요. 시드를 안전하게 백업해 두세요. ",
        ),
        "export_backup_send_CTA1": MessageLookupByLibrary.simpleMessage(
          "백업 파일 다운로드",
        ),
        "export_backup_send_CTA2": MessageLookupByLibrary.simpleMessage("버리기"),
        "export_seed_modal_12_words_CTA2": MessageLookupByLibrary.simpleMessage(
          "QR 코드로 보기",
        ),
        "export_seed_modal_QR_code_CTA2": MessageLookupByLibrary.simpleMessage(
          "시드 보기",
        ),
        "export_seed_modal_QR_code_subheading":
            MessageLookupByLibrary.simpleMessage(
          "새 휴대폰의 Envoy에서 이 QR 코드를 사용하려면 다음으로 이동하세요: Envoy 지갑 설정 > 매직 백업 복구 > QR 코드로 복구",
        ),
        "export_seed_modal_QR_code_subheading_passphrase":
            MessageLookupByLibrary.simpleMessage(
          "This seed is protected by a passphrase. You need these seed words and the passphrase to recover your funds.",
        ),
        "export_seed_modal_subheading": MessageLookupByLibrary.simpleMessage(
          "다음 화면에는 매우 민감한 정보가 표시돼요.\n\n이 정보에 접근할 수 있는 사람은 누구나 비트코인을 훔칠 수 있어요. 각별히 주의해서 진행해 주세요.",
        ),
        "filter_sortBy_aToZ": MessageLookupByLibrary.simpleMessage("A~Z순"),
        "filter_sortBy_highest": MessageLookupByLibrary.simpleMessage("금액 높은순"),
        "filter_sortBy_lowest": MessageLookupByLibrary.simpleMessage("금액 낮은순"),
        "filter_sortBy_newest": MessageLookupByLibrary.simpleMessage("최신순"),
        "filter_sortBy_oldest": MessageLookupByLibrary.simpleMessage("오래된순"),
        "filter_sortBy_zToA": MessageLookupByLibrary.simpleMessage("Z~A순"),
        "finalize_catchAll_backUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
          "마스터 키 백업",
        ),
        "finalize_catchAll_backingUpMasterKey":
            MessageLookupByLibrary.simpleMessage("마스터 키 백업 중"),
        "finalize_catchAll_connectAccount":
            MessageLookupByLibrary.simpleMessage(
          "계정 연결",
        ),
        "finalize_catchAll_connectingAccount":
            MessageLookupByLibrary.simpleMessage(
          "계정 연결 중",
        ),
        "finalize_catchAll_creatingPin": MessageLookupByLibrary.simpleMessage(
          "PIN 생성 중",
        ),
        "finalize_catchAll_header": MessageLookupByLibrary.simpleMessage(
          "Passport Prime에서 계속해 주세요",
        ),
        "finalize_catchAll_masterKeyBackedUp":
            MessageLookupByLibrary.simpleMessage(
          "마스터 키 백업 완료",
        ),
        "finalize_catchAll_masterKeySetUp":
            MessageLookupByLibrary.simpleMessage(
          "마스터 키 설정 완료",
        ),
        "finalize_catchAll_pinCreated": MessageLookupByLibrary.simpleMessage(
          "PIN 생성 완료",
        ),
        "finalize_catchAll_setUpMasterKey":
            MessageLookupByLibrary.simpleMessage(
          "마스터 키 설정",
        ),
        "finalize_catchAll_settingUpMasterKey":
            MessageLookupByLibrary.simpleMessage("마스터 키 설정 중"),
        "finish_connectedSuccess_content": MessageLookupByLibrary.simpleMessage(
          "Envoy 설정이 완료되어 비트코인을 보관할 준비가 됐어요!",
        ),
        "finish_connectedSuccess_header": MessageLookupByLibrary.simpleMessage(
          "지갑이 연결됐어요",
        ),
        "firmware_connectionModalCancelUpdate_cancelUpdate":
            MessageLookupByLibrary.simpleMessage("업데이트 취소"),
        "firmware_connectionModalCancelUpdate_content":
            MessageLookupByLibrary.simpleMessage(
          "펌웨어 업데이트가 취소돼요. Passport Prime은 현재 버전으로 유지돼요.",
        ),
        "firmware_connectionModalCancelUpdate_header":
            MessageLookupByLibrary.simpleMessage("업데이트를 취소하시겠어요?"),
        "firmware_downloadingUpdate_aboutOneMin":
            MessageLookupByLibrary.simpleMessage("약 1분 남음"),
        "firmware_downloadingUpdate_downloaded":
            MessageLookupByLibrary.simpleMessage("업데이트 다운로드 완료"),
        "firmware_downloadingUpdate_estimating":
            MessageLookupByLibrary.simpleMessage("남은 시간 계산 중…"),
        "firmware_downloadingUpdate_header":
            MessageLookupByLibrary.simpleMessage(
          "업데이트 다운로드 중",
        ),
        "firmware_downloadingUpdate_timeRemaining": m7,
        "firmware_downloadingUpdate_transferring":
            MessageLookupByLibrary.simpleMessage("Passport Prime으로 전송 중"),
        "firmware_rebootReconnect_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime이 재시작되면 Passport의 안내에 따라 Envoy와 페어링해 주세요. QR 코드가 나타나면 스캔해 주세요.",
        ),
        "firmware_rebootSetup_content": MessageLookupByLibrary.simpleMessage(
          "Passport Prime이 재시작되면 처음부터 설정을 다시 시작해야 해요. Passport의 안내에 따라 진행한 후 화면에 표시된 QR 코드를 스캔해 주세요.",
        ),
        "firmware_rebootSetup_header": MessageLookupByLibrary.simpleMessage(
          "Passport Prime 설정",
        ),
        "firmware_updateAvailable_content2": m8,
        "firmware_updateAvailable_estimatedUpdateTime": m9,
        "firmware_updateAvailable_header": MessageLookupByLibrary.simpleMessage(
          "업데이트 가능",
        ),
        "firmware_updateAvailable_whatsNew": m10,
        "firmware_updateError_downloadFailed":
            MessageLookupByLibrary.simpleMessage(
          "다운로드 실패",
        ),
        "firmware_updateError_header": MessageLookupByLibrary.simpleMessage(
          "업데이트 실패",
        ),
        "firmware_updateError_installFailed":
            MessageLookupByLibrary.simpleMessage(
          "설치 실패",
        ),
        "firmware_updateError_receivingFailed":
            MessageLookupByLibrary.simpleMessage("전송 실패"),
        "firmware_updateError_verifyFailed":
            MessageLookupByLibrary.simpleMessage(
          "검증 실패",
        ),
        "firmware_updateModalConnectionLostToast_unableToReconnect":
            MessageLookupByLibrary.simpleMessage(
                "Passport Prime에 다시 연결할 수 없어요."),
        "firmware_updateModalConnectionLost_exit":
            MessageLookupByLibrary.simpleMessage("온보딩 종료"),
        "firmware_updateModalConnectionLost_header":
            MessageLookupByLibrary.simpleMessage("연결이 끊어졌어요"),
        "firmware_updateModalConnectionLost_reconnecting":
            MessageLookupByLibrary.simpleMessage("다시 연결 중…"),
        "firmware_updateModalConnectionLost_tryToReconnect":
            MessageLookupByLibrary.simpleMessage("다시 연결하기"),
        "firmware_updateSuccess_content1": m11,
        "firmware_updateSuccess_content2": MessageLookupByLibrary.simpleMessage(
          "Passport Prime에서 설정을 계속해 주세요.",
        ),
        "firmware_updateSuccess_header": MessageLookupByLibrary.simpleMessage(
          "업데이트 완료",
        ),
        "firmware_updatingDownload_content":
            MessageLookupByLibrary.simpleMessage(
          "두 기기를 가까이 두세요.",
        ),
        "firmware_updatingDownload_downloading":
            MessageLookupByLibrary.simpleMessage("업데이트 다운로드 중"),
        "firmware_updatingDownload_header":
            MessageLookupByLibrary.simpleMessage(
          "업데이트 중",
        ),
        "firmware_updatingDownload_transfer":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime으로 전송",
        ),
        "firmware_updatingPrime_content2": MessageLookupByLibrary.simpleMessage(
          "Prime이 재시작되면 설정이 다시 진행돼요.",
        ),
        "firmware_updatingPrime_installUpdate":
            MessageLookupByLibrary.simpleMessage("업데이트 설치"),
        "firmware_updatingPrime_installingUpdate":
            MessageLookupByLibrary.simpleMessage("업데이트 설치 중"),
        "firmware_updatingPrime_primeRestarting":
            MessageLookupByLibrary.simpleMessage("Passport Prime 재시작 중"),
        "firmware_updatingPrime_restartPrime":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime 재시작",
        ),
        "firmware_updatingPrime_updateInstalled":
            MessageLookupByLibrary.simpleMessage("업데이트 설치 완료"),
        "firmware_updatingPrime_verified": MessageLookupByLibrary.simpleMessage(
          "업데이트 검증 완료",
        ),
        "firmware_updatingPrime_verifying":
            MessageLookupByLibrary.simpleMessage(
          "업데이트 검증 중",
        ),
        "header_buyBitcoin": MessageLookupByLibrary.simpleMessage("비트코인 구매"),
        "header_chooseAccount": MessageLookupByLibrary.simpleMessage("계정 선택"),
        "hide_amount_first_time_text": MessageLookupByLibrary.simpleMessage(
          "스와이프해 잔액을 표시하거나 숨기세요.",
        ),
        "hot_wallet_accounts_creation_done_text_explainer":
            MessageLookupByLibrary.simpleMessage("위 카드를 탭해 비트코인을 받으세요."),
        "hot_wallet_accounts_creation_done_text_explainer_more_than_1_accnt":
            MessageLookupByLibrary.simpleMessage("위 카드 중 하나를 탭해 비트코인을 받으세요."),
        "invalid_qr_heading": MessageLookupByLibrary.simpleMessage("잘못된 QR 코드"),
        "invalid_qr_subheading": MessageLookupByLibrary.simpleMessage(
          "QR 코드에 유효한 비트코인 거래(PSBT)가 없어요. 확인 후 다시 시도해 주세요.",
        ),
        "launch_screen_faceID_fail_CTA": MessageLookupByLibrary.simpleMessage(
          "다시 시도",
        ),
        "launch_screen_faceID_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "인증 실패",
        ),
        "launch_screen_faceID_fail_subheading":
            MessageLookupByLibrary.simpleMessage("다시 시도해 주세요"),
        "launch_screen_lockedout_heading": MessageLookupByLibrary.simpleMessage(
          "앱이 잠겼어요",
        ),
        "launch_screen_lockedout_wait_subheading":
            MessageLookupByLibrary.simpleMessage(
          "생체 인증이 비활성화됐어요. 앱을 닫고 30초 기다린 후 다시 시도해 주세요.",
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
          "적용된 필터로 모든 검색 결과가 숨겨졌어요.\n결과를 더 보려면 필터를 변경하거나 초기화하세요.",
        ),
        "learning_center_filter_all":
            MessageLookupByLibrary.simpleMessage("전체"),
        "learning_center_results_title":
            MessageLookupByLibrary.simpleMessage("결과"),
        "learning_center_search_input":
            MessageLookupByLibrary.simpleMessage("검색…"),
        "learning_center_title_blog":
            MessageLookupByLibrary.simpleMessage("블로그"),
        "learning_center_title_faq": MessageLookupByLibrary.simpleMessage(
          "자주 묻는 질문",
        ),
        "learning_center_title_video":
            MessageLookupByLibrary.simpleMessage("동영상"),
        "learningcenter_status_read":
            MessageLookupByLibrary.simpleMessage("읽음"),
        "learningcenter_status_watched": MessageLookupByLibrary.simpleMessage(
          "시청함",
        ),
        "magic_setup_generate_backup_heading":
            MessageLookupByLibrary.simpleMessage(
          "백업 암호화 중",
        ),
        "magic_setup_generate_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 지갑 백업을 암호화하고 있어요.\n\n이 백업에는 태그, 메모, 계정, 설정 같은 유용한 지갑 데이터가 담겨 있어요.",
        ),
        "magic_setup_generate_envoy_key_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 안전한 비트코인 지갑 시드를 생성하고 있어요. 이 시드는 종단간 암호화되어 Android 백업에 저장돼요.",
        ),
        "magic_setup_generate_envoy_key_heading":
            MessageLookupByLibrary.simpleMessage("Envoy 시드 생성 중"),
        "magic_setup_generate_envoy_key_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 안전한 비트코인 지갑 시드를 생성하고 있어요. 이 시드는 종단간 암호화되어 iCloud 키체인에 저장돼요.",
        ),
        "magic_setup_recovery_fail_Android_CTA1":
            MessageLookupByLibrary.simpleMessage("재시도"),
        "magic_setup_recovery_fail_Android_CTA2":
            MessageLookupByLibrary.simpleMessage("QR 코드로 복구하기"),
        "magic_setup_recovery_fail_Android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 매직 백업을 찾을 수 없어요.\n\n올바른 Google 계정으로 로그인했는지, 최신 기기 백업을 복원했는지 확인해 주세요.",
        ),
        "magic_setup_recovery_fail_backup_heading":
            MessageLookupByLibrary.simpleMessage("매직 백업을 찾을 수 없어요"),
        "magic_setup_recovery_fail_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 Foundation 서버에서 매직 백업 파일을 찾을 수 없어요.\n\n이전에 매직 백업을 사용했던 지갑을 복구하고 있는지 확인해 주세요.",
        ),
        "magic_setup_recovery_fail_connectivity_heading":
            MessageLookupByLibrary.simpleMessage("연결 실패"),
        "magic_setup_recovery_fail_connectivity_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 Foundation 서버에 연결하지 못해 매직 백업 데이터를 가져올 수 없어요.\n\n다시 시도하거나, 직접 보관한 Envoy 백업 파일을 가져오거나, 백업 파일 없이 계속할 수 있어요.",
        ),
        "magic_setup_recovery_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "복구 실패",
        ),
        "magic_setup_recovery_fail_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 매직 백업을 찾을 수 없어요.\n\n올바른 Apple 계정으로 로그인했는지, 최신 iCloud 백업을 복원했는지 확인해 주세요.",
        ),
        "magic_setup_recovery_retry_header":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 지갑 복구 중",
        ),
        "magic_setup_send_backup_to_envoy_server_heading":
            MessageLookupByLibrary.simpleMessage("백업 업로드 중"),
        "magic_setup_send_backup_to_envoy_server_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 암호화된 지갑 백업을 Foundation 서버에 업로드하고 있어요.\n\n백업은 종단간 암호화되어 있으므로 Foundation은 백업에 접근할 수 없고 그 내용도 알 수 없어요.",
        ),
        "magic_setup_tutorial_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "주권을 지키면서 새 비트코인 지갑을 만드는 가장 쉬운 방법이에요.\n\n매직 백업은 Android 자동 백업을 이용해 지갑과 설정을 자동으로 백업하며, 100% 종단간 암호화돼요. \n\n[[자세히 알아보기]].",
        ),
        "magic_setup_tutorial_heading": MessageLookupByLibrary.simpleMessage(
          "매직 백업",
        ),
        "magic_setup_tutorial_ios_CTA1": MessageLookupByLibrary.simpleMessage(
          "매직 백업 만들기",
        ),
        "magic_setup_tutorial_ios_CTA2": MessageLookupByLibrary.simpleMessage(
          "매직 백업 복구하기",
        ),
        "magic_setup_tutorial_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "주권을 지키면서 새 비트코인 지갑을 만드는 가장 쉬운 방법이에요.\n\n매직 백업은 iCloud 키체인을 이용해 지갑과 설정을 자동으로 백업하며, 100% 종단간 암호화돼요. \n\n[[자세히 알아보기]].",
        ),
        "magic_setup_upload_failed_heading":
            MessageLookupByLibrary.simpleMessage(
          "백업 업로드 실패",
        ),
        "magic_setup_upload_failed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "지갑은 이 기기에 있어요. 백업은 나중에 설정에서 업로드할 수 있어요.",
        ),
        "manage_account_address_card_subheading":
            MessageLookupByLibrary.simpleMessage(
                "아래 주소가 사용되면 Envoy가 새 주소를 생성해요."),
        "manage_account_address_heading": MessageLookupByLibrary.simpleMessage(
          "계정 세부 정보",
        ),
        "manage_account_descriptor_subheading":
            MessageLookupByLibrary.simpleMessage(
          "거래 내역이 공개되어도 괜찮은 경우가 아니라면 이 디스크립터를 공유하지 마세요.",
        ),
        "manage_account_menu_editAccountName":
            MessageLookupByLibrary.simpleMessage(
          "계정 이름 편집",
        ),
        "manage_account_menu_showDescriptor":
            MessageLookupByLibrary.simpleMessage(
          "디스크립터 보기",
        ),
        "manage_account_remove_heading": MessageLookupByLibrary.simpleMessage(
          "정말 제거할까요?",
        ),
        "manage_account_remove_subheading":
            MessageLookupByLibrary.simpleMessage(
          "계정은 Envoy에서만 제거돼요.",
        ),
        "manage_account_rename_heading": MessageLookupByLibrary.simpleMessage(
          "계정 이름 변경",
        ),
        "manage_deviceDetailsModalDisconnectExistingPassport_content":
            MessageLookupByLibrary.simpleMessage(
          "현재 소프트웨어 버전에서는 Envoy가 Passport Prime을 하나만 연결할 수 있어요. \n향후 업데이트에서 변경될 예정이지만, 지금은 새 Passport Prime을 설정하기 전에 기존 Passport Prime과의 연결을 해제해야 해요.",
        ),
        "manage_deviceDetailsModalDisconnectExistingPassport_disconnect":
            MessageLookupByLibrary.simpleMessage("연결 해제"),
        "manage_deviceDetailsModalDisconnectExistingPassport_header":
            MessageLookupByLibrary.simpleMessage("기존 Prime 페어링 해제"),
        "manage_deviceDetailsReconnectQL_reconnect":
            MessageLookupByLibrary.simpleMessage("QuantumLink 다시 연결"),
        "manage_deviceDetailsUnpairedModalWarning_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime {0}의 QuantumLink 연결을 더 이상 사용할 수 없어요. 최근에 기기를 지웠거나 Envoy와의 페어링을 해제했다면 정상이에요. 그렇지 않다면 고객 지원에 문의해 주세요.\nEnvoy가 휴대폰의 Bluetooth 액세서리 목록에서 이 기기를 제거해요.",
        ),
        "manage_deviceDetailsUnpairedModalWarning_header":
            MessageLookupByLibrary.simpleMessage("QuantumLink 연결 해제됨"),
        "manage_deviceDetailsUnpairedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime {0}의 페어링이 해제됐어요. 이제 Envoy가 휴대폰의 Bluetooth 액세서리 목록에서 이 기기를 제거해요.",
        ),
        "manage_deviceDetailsUnpairedModal_header":
            MessageLookupByLibrary.simpleMessage("Passport 페어링 해제됨"),
        "manage_deviceDetailsUnpaired_pairAgain":
            MessageLookupByLibrary.simpleMessage("다시 페어링"),
        "manage_device_deletePassportWarning":
            MessageLookupByLibrary.simpleMessage(
          "Passport 페어링을 해제하시겠어요?\n연결된 모든 계정과 함께 이 기기가 Envoy에서 제거돼요.",
        ),
        "manage_device_details_QuantumLink":
            MessageLookupByLibrary.simpleMessage(
          "QuantumLink",
        ),
        "manage_device_details_active":
            MessageLookupByLibrary.simpleMessage("활성"),
        "manage_device_details_devicePaired":
            MessageLookupByLibrary.simpleMessage(
          "페어링 날짜",
        ),
        "manage_device_details_deviceSerial":
            MessageLookupByLibrary.simpleMessage(
          "일련번호",
        ),
        "manage_device_details_disconnected":
            MessageLookupByLibrary.simpleMessage(
          "연결 해제됨",
        ),
        "manage_device_details_heading": MessageLookupByLibrary.simpleMessage(
          "기기 세부 정보",
        ),
        "manage_device_details_inactive": MessageLookupByLibrary.simpleMessage(
          "비활성",
        ),
        "manage_device_details_menu_disconnectDevice":
            MessageLookupByLibrary.simpleMessage("연결 해제"),
        "manage_device_details_menu_editDevice":
            MessageLookupByLibrary.simpleMessage("기기 이름 편집"),
        "manage_device_details_menu_unpairPassport":
            MessageLookupByLibrary.simpleMessage("Passport 페어링 해제"),
        "manage_device_details_unpaired": MessageLookupByLibrary.simpleMessage(
          "페어링 해제됨",
        ),
        "manage_device_rename_modal_connectionRequired":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime에 연결한 후 다시 시도해 주세요.",
        ),
        "manage_device_rename_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "Passport 이름 변경",
        ),
        "manualToggleOnSeed_toastHeading_failedText":
            MessageLookupByLibrary.simpleMessage("백업하지 못했어요. 나중에 다시 시도해 주세요."),
        "manual_coin_preselection_dialog_description":
            MessageLookupByLibrary.simpleMessage(
                "코인 선택 변경 사항이 모두 사라져요. 계속하시겠어요?"),
        "manual_onboardDisableMB_magicBackupDetected_heading":
            MessageLookupByLibrary.simpleMessage("기존 지갑을 찾았어요"),
        "manual_onboardDisableMB_magicBackupDetected_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 개인 클라우드에서 기존 지갑을 찾아 지금 복구해요. 매직 백업을 비활성화하거나 이 지갑을 영구적으로 지우려면 백업 메뉴로 이동해 주세요.",
        ),
        "manual_setup_change_from_magic_header":
            MessageLookupByLibrary.simpleMessage("매직 백업이 비활성화됐어요"),
        "manual_setup_change_from_magic_modal_subheader":
            MessageLookupByLibrary.simpleMessage(
          "매직 백업이 곧 영구적으로 지워져요. 시드를 안전하게 백업했는지, Envoy 백업 파일을 다운로드했는지 확인해 주세요.\n\n이 작업을 하면 Apple 또는 Google 계정에서 Envoy 시드가 영구적으로 삭제되고, 24시간 대기 후에는 Foundation 서버에서 암호화된 Envoy 데이터도 영구적으로 삭제돼요.",
        ),
        "manual_setup_change_from_magic_subheaderApple":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 매직 백업 데이터를 Apple 계정과 Foundation 서버에서 삭제했어요.",
        ),
        "manual_setup_change_from_magic_subheaderGoogle":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 매직 백업 데이터를 Google 계정과 Foundation 서버에서 삭제했어요.",
        ),
        "manual_setup_create_and_store_backup_CTA":
            MessageLookupByLibrary.simpleMessage("저장 위치 선택"),
        "manual_setup_create_and_store_backup_heading":
            MessageLookupByLibrary.simpleMessage("Envoy 백업 파일 저장"),
        "manual_setup_create_and_store_backup_modal_CTA":
            MessageLookupByLibrary.simpleMessage("이해했어요"),
        "manual_setup_create_and_store_backup_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 백업 파일은 시드 단어로 암호화돼요. \n\n시드 단어에 접근할 수 없게 되면 백업을 복구할 수 없어요.",
        ),
        "manual_setup_create_and_store_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 암호화된 백업을 생성했어요. 이 백업에는 태그, 메모, 계정, 설정 같은 유용한 지갑 데이터가 담겨 있어요.\n\n클라우드, 다른 기기 또는 microSD 카드 같은 외부 저장소에 보관할 수 있어요.",
        ),
        "manual_setup_generate_seed_CTA": MessageLookupByLibrary.simpleMessage(
          "시드 생성하기",
        ),
        "manual_setup_generate_seed_heading":
            MessageLookupByLibrary.simpleMessage(
          "시드를 비공개로 보관하세요",
        ),
        "manual_setup_generate_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "시드 단어는 항상 비공개로 보관하세요. 이 시드에 접근할 수 있는 사람은 누구나 비트코인을 사용할 수 있어요!",
        ),
        "manual_setup_generate_seed_verify_seed_again_quiz_infotext":
            MessageLookupByLibrary.simpleMessage("계속하려면 단어를 선택하세요"),
        "manual_setup_generate_seed_verify_seed_heading":
            MessageLookupByLibrary.simpleMessage("시드를 확인해 볼게요"),
        "manual_setup_generate_seed_verify_seed_quiz_1_4_heading":
            MessageLookupByLibrary.simpleMessage("시드 확인"),
        "manual_setup_generate_seed_verify_seed_quiz_fail_invalid":
            MessageLookupByLibrary.simpleMessage("잘못된 입력"),
        "manual_setup_generate_seed_verify_seed_quiz_fail_warning_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 시드를 확인할 수 없어요. 시드를 올바르게 기록했는지 확인한 후 다시 시도해 주세요.",
        ),
        "manual_setup_generate_seed_verify_seed_quiz_question":
            MessageLookupByLibrary.simpleMessage("시드 단어 번호"),
        "manual_setup_generate_seed_verify_seed_quiz_success_correct":
            MessageLookupByLibrary.simpleMessage("정답"),
        "manual_setup_generate_seed_verify_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "시드를 올바르게 기록했는지 확인하기 위해 Envoy가 몇 가지 질문을 할게요.",
        ),
        "manual_setup_generate_seed_write_words_24_heading":
            MessageLookupByLibrary.simpleMessage("이 24단어를 적어 두세요"),
        "manual_setup_generate_seed_write_words_heading":
            MessageLookupByLibrary.simpleMessage("이 12개 단어를 적어 두세요"),
        "manual_setup_generatingSeedLoadingInfo":
            MessageLookupByLibrary.simpleMessage("시드 생성 중"),
        "manual_setup_import_backup_CTA1": MessageLookupByLibrary.simpleMessage(
          "Envoy 백업 파일 만들기",
        ),
        "manual_setup_import_backup_CTA2": MessageLookupByLibrary.simpleMessage(
          "Envoy 백업 파일 가져오기",
        ),
        "manual_setup_import_backup_fails_modal_heading":
            MessageLookupByLibrary.simpleMessage("Envoy 백업을 읽을 수 없어요"),
        "manual_setup_import_backup_fails_modal_subheading":
            MessageLookupByLibrary.simpleMessage("올바른 파일을 선택했는지 확인해 주세요."),
        "manual_setup_import_backup_subheading":
            MessageLookupByLibrary.simpleMessage(
          "기존 Envoy 백업 파일을 복원하시겠어요?\n\n복원하지 않으면 Envoy가 암호화된 새 백업 파일을 만들어요.",
        ),
        "manual_setup_import_seed_12_words_fail_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "유효하지 않은 시드로 보여요. 입력한 단어와 순서를 확인한 후 다시 시도해 주세요.",
        ),
        "manual_setup_import_seed_12_words_heading":
            MessageLookupByLibrary.simpleMessage("시드 입력"),
        "manual_setup_import_seed_CTA1": MessageLookupByLibrary.simpleMessage(
          "QR 코드로 가져오기",
        ),
        "manual_setup_import_seed_CTA2": MessageLookupByLibrary.simpleMessage(
          "24단어 시드",
        ),
        "manual_setup_import_seed_CTA3": MessageLookupByLibrary.simpleMessage(
          "12단어 시드",
        ),
        "manual_setup_import_seed_checkbox":
            MessageLookupByLibrary.simpleMessage(
          "My seed has a passphrase",
        ),
        "manual_setup_import_seed_heading":
            MessageLookupByLibrary.simpleMessage(
          "시드 가져오기",
        ),
        "manual_setup_import_seed_passport_warning":
            MessageLookupByLibrary.simpleMessage(
          "이어지는 화면에서 Passport 시드를 절대 가져오지 마세요.",
        ),
        "manual_setup_import_seed_subheading":
            MessageLookupByLibrary.simpleMessage(
          "아래에서 계속 진행해 기존 시드를 가져오세요.\n\nEnvoy 백업 파일은 나중에 가져올 수 있어요.",
        ),
        "manual_setup_importingSeedLoadingInfo":
            MessageLookupByLibrary.simpleMessage("시드를 가져오는 중"),
        "manual_setup_magicBackupDetected_heading":
            MessageLookupByLibrary.simpleMessage("매직 백업을 찾았어요"),
        "manual_setup_magicBackupDetected_ignore":
            MessageLookupByLibrary.simpleMessage("무시"),
        "manual_setup_magicBackupDetected_restore":
            MessageLookupByLibrary.simpleMessage("복원하기"),
        "manual_setup_magicBackupDetected_subheading":
            MessageLookupByLibrary.simpleMessage(
          "서버에서 매직 백업을 찾았어요.  \n백업을 복원하시겠어요?",
        ),
        "manual_setup_recovery_fail_cta2": MessageLookupByLibrary.simpleMessage(
          "시드 단어 가져오기",
        ),
        "manual_setup_recovery_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "QR 코드를 스캔할 수 없어요",
        ),
        "manual_setup_recovery_fail_subheading":
            MessageLookupByLibrary.simpleMessage("다시 스캔하거나 시드 단어를 직접 가져와 보세요."),
        "manual_setup_recovery_import_backup_modal_fail_connectivity_subheading":
            MessageLookupByLibrary.simpleMessage(
          "백업 파일 없이 계속하면 지갑 설정, 추가 계정, 태그 및 메모가 복원되지 않아요.",
        ),
        "manual_setup_recovery_import_backup_modal_fail_cta1":
            MessageLookupByLibrary.simpleMessage("Re-type Passphrase"),
        "manual_setup_recovery_import_backup_modal_fail_cta2":
            MessageLookupByLibrary.simpleMessage("다른 백업 파일 선택"),
        "manual_setup_recovery_import_backup_modal_fail_heading":
            MessageLookupByLibrary.simpleMessage(
                "Envoy가 이 Envoy 백업 파일을 열 수 없어요"),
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
            MessageLookupByLibrary.simpleMessage("시드를 가져오는 중"),
        "manual_setup_tutorial_CTA1": MessageLookupByLibrary.simpleMessage(
          "새 시드 생성하기",
        ),
        "manual_setup_tutorial_CTA2": MessageLookupByLibrary.simpleMessage(
          "시드 가져오기",
        ),
        "manual_setup_tutorial_heading": MessageLookupByLibrary.simpleMessage(
          "수동 시드 설정",
        ),
        "manual_setup_tutorial_subheading":
            MessageLookupByLibrary.simpleMessage(
          "시드 단어를 직접 관리하고 싶다면 아래에서 시드를 가져오거나 새로 생성하세요.\n\n백업 관리에 대한 책임은 전적으로 사용자에게 있어요. 클라우드 서비스는 사용하지 않아요.",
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
            MessageLookupByLibrary.simpleMessage("수동 시드 설정 시 비활성화됨"),
        "manual_toggle_off_download_wallet_data":
            MessageLookupByLibrary.simpleMessage("Envoy 백업 파일 다운로드"),
        "manual_toggle_off_view_wallet_seed":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 시드 보기",
        ),
        "manual_toggle_on_seed_backedup_android_stored":
            MessageLookupByLibrary.simpleMessage("Android 자동 백업에 저장됨"),
        "manual_toggle_on_seed_backedup_android_wallet_data":
            MessageLookupByLibrary.simpleMessage("Envoy 백업 파일"),
        "manual_toggle_on_seed_backedup_android_wallet_seed":
            MessageLookupByLibrary.simpleMessage("Envoy 시드"),
        "manual_toggle_on_seed_backedup_iOS_backup_now":
            MessageLookupByLibrary.simpleMessage("지금 백업"),
        "manual_toggle_on_seed_backedup_iOS_stored_in_cloud":
            MessageLookupByLibrary.simpleMessage("iCloud 키체인에 백업됨"),
        "manual_toggle_on_seed_backedup_iOS_toFoundationServers":
            MessageLookupByLibrary.simpleMessage("Foundation 서버에"),
        "manual_toggle_on_seed_backingup": MessageLookupByLibrary.simpleMessage(
          "백업 중…",
        ),
        "manual_toggle_on_seed_backup_in_progress_ios_backup_in_progress":
            MessageLookupByLibrary.simpleMessage("백업 진행 중"),
        "manual_toggle_on_seed_backup_in_progress_toast_heading":
            MessageLookupByLibrary.simpleMessage("Envoy 백업이 완료됐어요."),
        "manual_toggle_on_seed_backup_now_modal_heading":
            MessageLookupByLibrary.simpleMessage("Envoy 백업 업로드 중"),
        "manual_toggle_on_seed_backup_now_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이 백업에는 연결된 기기와 계정, 라벨, 앱 설정이 포함돼요. 개인 키 정보는 포함되지 않아요.\n\nEnvoy 백업은 종단간 암호화되므로 Foundation은 그 내용에 접근하거나 알 수 없어요. \n\n업로드가 완료되면 Envoy가 알려 드려요.",
        ),
        "manual_toggle_on_seed_not_backedup_android_open_settings":
            MessageLookupByLibrary.simpleMessage("Android 설정 열기"),
        "manual_toggle_on_seed_not_backedup_pending_android_seed_pending_backup":
            MessageLookupByLibrary.simpleMessage("Android 자동 백업 대기 중(하루 1회)"),
        "manual_toggle_on_seed_not_backedup_pending_iOS_seed_pending_backup":
            MessageLookupByLibrary.simpleMessage("iCloud 키체인 백업 대기 중"),
        "manual_toggle_on_seed_uploading_foundation_servers":
            MessageLookupByLibrary.simpleMessage("Foundation 서버에 업로드 중"),
        "menu_about": MessageLookupByLibrary.simpleMessage("정보"),
        "menu_backups": MessageLookupByLibrary.simpleMessage("백업"),
        "menu_heading": MessageLookupByLibrary.simpleMessage("ENVOY"),
        "menu_privacy": MessageLookupByLibrary.simpleMessage("프라이버시"),
        "menu_settings": MessageLookupByLibrary.simpleMessage("설정"),
        "menu_support": MessageLookupByLibrary.simpleMessage("고객 지원"),
        "menu_toast_accountAlreadyConnected":
            MessageLookupByLibrary.simpleMessage(
          "이미 연결된 계정이에요.",
        ),
        "menu_toast_couldntDeleteEnvoySeed":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 시드를 삭제하지 못했어요.",
        ),
        "menu_toast_developerModeEnabled": MessageLookupByLibrary.simpleMessage(
          "개발자 모드가 활성화됐어요.",
        ),
        "menu_toast_envoySeedDeleted": MessageLookupByLibrary.simpleMessage(
          "Envoy 시드가 삭제됐어요.",
        ),
        "menu_toast_logsCopied": MessageLookupByLibrary.simpleMessage(
          "로그가 클립보드에 복사됐어요.",
        ),
        "menu_toast_securityCheckDisabled":
            MessageLookupByLibrary.simpleMessage(
          "보안 점검이 비활성화됐어요",
        ),
        "menu_toast_unexpectedError": MessageLookupByLibrary.simpleMessage(
          "예기치 않은 오류가 발생했어요. 다시 시도해 주세요.",
        ),
        "onboardin_unifiedAccountsModal_content":
            MessageLookupByLibrary.simpleMessage(
          "버전 2.0.0부터는 모든 주소 유형을 하나의 계정 카드에서 사용할 수 있어요.\n\n기본 받는 주소 유형은 설정에서 변경할 수 있어요.",
        ),
        "onboardin_unifiedAccountsModal_tilte":
            MessageLookupByLibrary.simpleMessage("주소 유형 통합"),
        "onboarding_advancedModal_content":
            MessageLookupByLibrary.simpleMessage(
          "매직 백업 없이 계속하면 시드 단어와 백업 데이터를 직접 보관해야 해요.",
        ),
        "onboarding_advancedModal_header": MessageLookupByLibrary.simpleMessage(
          "확실하세요?",
        ),
        "onboarding_advanced_magicBackupSwitchText":
            MessageLookupByLibrary.simpleMessage("간편하고 안전한 백업 및 복구"),
        "onboarding_advanced_magicBackups":
            MessageLookupByLibrary.simpleMessage(
          "매직 백업",
        ),
        "onboarding_advanced_magicBackupsContent":
            MessageLookupByLibrary.simpleMessage(
          "데이터를 자동으로 암호화해 백업하므로 걱정 없이 즉시 복구할 수 있어요.",
        ),
        "onboarding_advanced_title": MessageLookupByLibrary.simpleMessage("고급"),
        "onboarding_appclip_header": MessageLookupByLibrary.simpleMessage(
          "Passport에 오신 것을 환영해요",
        ),
        "onboarding_appclip_subheaderCore":
            MessageLookupByLibrary.simpleMessage(
          "Passport Core를 설정하려면 Envoy를 설치해 주세요.",
        ),
        "onboarding_appclip_subheaderPrime":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime을 설정하려면 Envoy를 설치해 주세요.",
        ),
        "onboarding_bluetoothApproval_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime에서 연결 요청을 승인해 주세요.",
        ),
        "onboarding_bluetoothApproval_dismissOnPassport":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime에 연결 요청이 아직 표시되어 있다면 닫은 후 다시 시도해 주세요.",
        ),
        "onboarding_bluetoothApproval_finishing":
            MessageLookupByLibrary.simpleMessage("연결 마무리 중…"),
        "onboarding_bluetoothApproval_timeout":
            MessageLookupByLibrary.simpleMessage(
                "연결 요청 시간이 초과됐어요. 다시 시도해 주세요."),
        "onboarding_bluetoothDisabled_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime을 QuantumLink로 초기 설정하려면 Bluetooth가 필요해요. 이를 통해 날짜 및 시간 동기화, 펌웨어 업데이트, 보안 점검, 백업 등이 가능해요.\n\nEnvoy 설정에서 Bluetooth 권한을 허용해 주세요.",
        ),
        "onboarding_bluetoothDisabled_enable":
            MessageLookupByLibrary.simpleMessage(
          "설정에서 허용하기",
        ),
        "onboarding_bluetoothDisabled_header":
            MessageLookupByLibrary.simpleMessage(
          "QuantumLink 연결을 위해 Bluetooth를 켜 주세요",
        ),
        "onboarding_bluetoothIntro_connect":
            MessageLookupByLibrary.simpleMessage(
          "QuantumLink로 연결",
        ),
        "onboarding_bluetoothIntro_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime은 Bluetooth 기반의 새롭고 안전한 프로토콜로 Envoy와 실시간 통신해요.\n\nQuantumLink는 Passport와 Envoy 사이에 종단간 암호화 터널을 만들어 안전한 연결을 보장해요.",
        ),
        "onboarding_bluetoothIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "QuantumLink로 구현한\n안전한 Bluetooth",
        ),
        "onboarding_connectionChecking_SecurityPassed":
            MessageLookupByLibrary.simpleMessage("보안 점검 통과"),
        "onboarding_connectionChecking_forUpdates":
            MessageLookupByLibrary.simpleMessage("업데이트 확인 중"),
        "onboarding_connectionIntroError2_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 Foundation 서버에 연결하지 못했어요. 인터넷에 연결되어 있는지 확인해 주세요.",
        ),
        "onboarding_connectionIntroErrorInternet_content":
            MessageLookupByLibrary.simpleMessage(
          "보안 서버와 통신할 수 없어요. 인터넷 연결을 확인하고 다시 시도해 주세요.",
        ),
        "onboarding_connectionIntroErrorInternet_securityCheckIncomplete":
            MessageLookupByLibrary.simpleMessage("보안 점검 미완료"),
        "onboarding_connectionIntroErrorInternet_securityCheckPending":
            MessageLookupByLibrary.simpleMessage("보안 점검 대기 중"),
        "onboarding_connectionIntroErrorSecurityIncomplete_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport를 가까이 두고 인터넷 연결을 확인한 뒤, 휴대폰의 날짜와 시간이 자동으로 설정되어 있는지 확인해 주세요. 그런 다음 다시 시도해 주세요.",
        ),
        "onboarding_connectionIntroError_content":
            MessageLookupByLibrary.simpleMessage(
          "이 기기는 정품이 아니거나 배송 중 변조되었을 수 있어요. 고객 지원에 문의해 주세요.",
        ),
        "onboarding_connectionIntroError_exitSetup":
            MessageLookupByLibrary.simpleMessage("설정 종료"),
        "onboarding_connectionIntroError_securityCheckFailed":
            MessageLookupByLibrary.simpleMessage("보안 점검 실패"),
        "onboarding_connectionIntroError_securityCheckPending":
            MessageLookupByLibrary.simpleMessage("보안 점검 대기 중"),
        "onboarding_connectionIntroWarning_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime이 켜져 있고 휴대폰 가까이에 있는지 확인해 주세요.",
        ),
        "onboarding_connectionIntroWarning_header":
            MessageLookupByLibrary.simpleMessage("설정이 일시 중지됐어요"),
        "onboarding_connectionIntro_checkForUpdates":
            MessageLookupByLibrary.simpleMessage("업데이트 확인"),
        "onboarding_connectionIntro_checkingDeviceSecurity":
            MessageLookupByLibrary.simpleMessage("기기 보안 점검 중"),
        "onboarding_connectionIntro_connectedToPrime":
            MessageLookupByLibrary.simpleMessage("Passport Prime에 연결됨"),
        "onboarding_connectionIntro_header":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime 연결됨",
        ),
        "onboarding_connectionModalAbort_content":
            MessageLookupByLibrary.simpleMessage(
          "진행 상황을 모두 잃고 Passport 온보딩을 처음부터 다시 시작하려는 경우에만 계속해 주세요.",
        ),
        "onboarding_connectionModalAbort_header":
            MessageLookupByLibrary.simpleMessage("온보딩을 종료하시겠어요?"),
        "onboarding_connectionModalExitOnboarding_content":
            MessageLookupByLibrary.simpleMessage(
          "온보딩 진행 상황이 모두 지워져요. Passport Prime 설정을 처음부터 다시 시작해야 해요.",
        ),
        "onboarding_connectionModalExitOnboarding_header":
            MessageLookupByLibrary.simpleMessage("온보딩을 종료하시겠어요?"),
        "onboarding_connectionNoUpdates_noUpdates":
            MessageLookupByLibrary.simpleMessage("사용 가능한 업데이트 없음"),
        "onboarding_connectionUpdatesAvailable_updatesAvailable":
            MessageLookupByLibrary.simpleMessage("새 업데이트 있음"),
        "onboarding_magicUserMobileCreating_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 비트코인 모바일 지갑에서 사용할 안전한 키를 생성하고 있어요. 이 키는 종단간 암호화되어 Apple 또는 Google 계정에 저장돼요.",
        ),
        "onboarding_magicUserMobileCreating_header":
            MessageLookupByLibrary.simpleMessage("모바일 지갑 키 생성 중"),
        "onboarding_magicUserMobileEncrypting_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 지갑 백업을 암호화하고 있어요.\n\n이 백업에는 태그, 메모, 계정, 설정 같은 유용한 지갑 데이터가 담겨 있어요.",
        ),
        "onboarding_magicUserMobileEncrypting_header":
            MessageLookupByLibrary.simpleMessage("지갑 백업 암호화 중"),
        "onboarding_magicUserMobileIntro_content1":
            MessageLookupByLibrary.simpleMessage(
          "“핫월렛”이라고도 해요. 이 지갑의 자금을 사용할 때는 휴대폰 인증만 있으면 돼요.",
        ),
        "onboarding_magicUserMobileIntro_content2":
            MessageLookupByLibrary.simpleMessage(
          "모바일 지갑 키는 휴대폰의 보안 영역에 저장되고, 암호화되어 Apple 또는 Google 계정에 백업돼요.",
        ),
        "onboarding_magicUserMobileIntro_header":
            MessageLookupByLibrary.simpleMessage("매직 백업으로 모바일 지갑 설정"),
        "onboarding_magicUserMobileIntro_learnMoreMagicBackups":
            MessageLookupByLibrary.simpleMessage("매직 백업 자세히 알아보기"),
        "onboarding_magicUserMobileSuccess_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy 설정이 완료되어 비트코인을 보관할 준비가 됐어요!",
        ),
        "onboarding_magicUserMobileSuccess_header":
            MessageLookupByLibrary.simpleMessage("모바일 지갑이 준비됐어요"),
        "onboarding_magicUserMobileUploading_content":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 암호화된 지갑 백업을 Foundation 서버에 업로드하고 있어요.\n\n백업은 종단간 암호화되어 있으므로 Foundation은 백업에 접근할 수 없고 그 내용도 알 수 없어요.",
        ),
        "onboarding_magicUserMobileUploading_header":
            MessageLookupByLibrary.simpleMessage("백업 업로드 중"),
        "onboarding_migrating_xOfYSynced": m12,
        "onboarding_modalBluetoothUnableConnect_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport와 휴대폰의 Bluetooth가 켜져 있고 두 기기가 가까이 있는지 확인해 주세요.",
        ),
        "onboarding_modalBluetoothUnableConnect_header":
            MessageLookupByLibrary.simpleMessage("연결 실패"),
        "onboarding_passpportSelectCamera_sub235VersionAlert":
            MessageLookupByLibrary.simpleMessage(
          "펌웨어 v2.3.5 이하의 Passport Core를 설정하고 있나요?",
        ),
        "onboarding_passpportSelectCamera_tapHere":
            MessageLookupByLibrary.simpleMessage("여기를 탭하세요"),
        "onboarding_primeIntroError_content":
            MessageLookupByLibrary.simpleMessage(
          "인터넷에 연결할 수 없어요. 연결 상태를 확인해 주세요.",
        ),
        "onboarding_primeIntro_content": MessageLookupByLibrary.simpleMessage(
          "디지털 생활 전체를 안전하게 지키는 첫걸음을 내디딘 것을 축하해요.\n\nPassport Prime 설정은 5~10분이면 끝나요. 기기를 준비하고 바로 시작해요!",
        ),
        "onboarding_primeIntro_header": MessageLookupByLibrary.simpleMessage(
          "Passport Prime 설정",
        ),
        "onboarding_sovereignUserMobileIntro_content1":
            MessageLookupByLibrary.simpleMessage(
          "“핫월렛”이라고도 불러요. 이 지갑에서 비트코인을 사용할 때는 휴대폰 승인만 있으면 돼요.",
        ),
        "onboarding_sovereignUserMobileIntro_content2":
            MessageLookupByLibrary.simpleMessage(
          "비트코인 키는 휴대폰의 보안 영역에 저장돼요. 시드 백업은 전적으로 직접 관리해야 해요.",
        ),
        "onboarding_sovereignUserMobileIntro_header":
            MessageLookupByLibrary.simpleMessage("모바일 지갑 설정"),
        "onboarding_tutorialColdWallet_content":
            MessageLookupByLibrary.simpleMessage(
          "“콜드월렛”이라고도 불러요. 이 지갑에서 비트코인을 사용하려면 Passport 기기의 승인이 필요해요. \n\nPassport 마스터 키는 항상 오프라인에 안전하게 보관돼요.\n\n비트코인 자산의 대부분은 이 지갑에 안전하게 보관하세요.",
        ),
        "onboarding_tutorialColdWallet_header":
            MessageLookupByLibrary.simpleMessage("Passport 지갑"),
        "onboarding_tutorialHotWallet_content":
            MessageLookupByLibrary.simpleMessage(
          "“핫월렛”이라고도 불러요. 이 지갑에서 비트코인을 사용할 때는 휴대폰 승인만 있으면 돼요.\n\n모바일 지갑은 인터넷에 연결되어 있으므로, 자주 거래할 소액의 비트코인을 보관하는 용도로 사용하세요.",
        ),
        "onboarding_tutorialHotWallet_header":
            MessageLookupByLibrary.simpleMessage(
          "모바일 지갑",
        ),
        "onboarding_welcome_content": MessageLookupByLibrary.simpleMessage(
          "강력한 계정 관리와 프라이버시 기능을 갖춘 간편한 비트코인 지갑 Envoy로 주권을 되찾으세요.",
        ),
        "onboarding_welcome_createMobileWallet":
            MessageLookupByLibrary.simpleMessage("모바일 지갑 \n만들기"),
        "onboarding_welcome_header": MessageLookupByLibrary.simpleMessage(
          "Envoy에 어서 오세요",
        ),
        "onboarding_welcome_setUpPassport":
            MessageLookupByLibrary.simpleMessage(
          "Passport 기기 \n설정하기",
        ),
        "pair_existing_device_intro_heading":
            MessageLookupByLibrary.simpleMessage(
          "Passport를 Envoy와\n연결해 주세요",
        ),
        "pair_existing_device_intro_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport에서 Manage Account > Connect Wallet > Envoy를 선택해 주세요.",
        ),
        "pair_new_device_QR_code_heading": MessageLookupByLibrary.simpleMessage(
          "확인하려면 Passport로 이 QR 코드를 스캔해 주세요",
        ),
        "pair_new_device_QR_code_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport에 속한 비트코인 주소예요.",
        ),
        "pair_new_device_address_cta2": MessageLookupByLibrary.simpleMessage(
          "고객 지원 문의",
        ),
        "pair_new_device_address_heading": MessageLookupByLibrary.simpleMessage(
          "주소를 확인했나요?",
        ),
        "pair_new_device_address_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport에 성공 메시지가 표시되면 설정이 완료된 거예요.\n\nPassport가 주소를 확인하지 못했다면 다시 시도하거나 고객 지원에 문의해 주세요.",
        ),
        "pair_new_device_intro_connect_envoy_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이 단계에서 Envoy는 Passport용 받는 주소를 생성하고, Passport가 승인해야 하는 지출 거래를 제안할 수 있어요.",
        ),
        "pair_new_device_scan_heading": MessageLookupByLibrary.simpleMessage(
          "Passport가 생성한 QR 코드를 스캔해 주세요",
        ),
        "pair_new_device_scan_subheading": MessageLookupByLibrary.simpleMessage(
          "이 QR 코드에는 Envoy가 Passport와 안전하게 통신하는 데 필요한 정보가 담겨 있어요.",
        ),
        "pair_new_device_success_cta1": MessageLookupByLibrary.simpleMessage(
          "받는 주소 확인",
        ),
        "pair_new_device_success_cta2": MessageLookupByLibrary.simpleMessage(
          "홈 화면으로 이동",
        ),
        "pair_new_device_success_heading": MessageLookupByLibrary.simpleMessage(
          "연결 성공",
        ),
        "pair_new_device_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이제 Envoy가 Passport와 연결됐어요.",
        ),
        "passport_welcome_screen_cta1": MessageLookupByLibrary.simpleMessage(
          "새 Passport 설정",
        ),
        "passport_welcome_screen_cta2": MessageLookupByLibrary.simpleMessage(
          "기존 Passport 연결",
        ),
        "passport_welcome_screen_cta3": MessageLookupByLibrary.simpleMessage(
          "Passport가 없어요. [[자세히 알아보기.]]",
        ),
        "passport_welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Passport에 오신 것을 환영해요",
        ),
        "passport_welcome_screen_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy는 안전한 Passport 설정, 간편한 펌웨어 업데이트, 그리고 평온한 비트코인 지갑 경험을 제공해요.",
        ),
        "prime_info_color": m13,
        "prime_info_firmware": m14,
        "prime_info_serialNumber": m15,
        "privacySetting_nodeConnected": MessageLookupByLibrary.simpleMessage(
          "노드 연결됨",
        ),
        "privacy_applicationLock_title": MessageLookupByLibrary.simpleMessage(
          "앱 잠금",
        ),
        "privacy_applicationLock_unlock": MessageLookupByLibrary.simpleMessage(
          "생체 인증 또는 PIN으로 잠금 해제",
        ),
        "privacy_blockExplorer_couldNotReachBlockExplorer":
            MessageLookupByLibrary.simpleMessage("블록 탐색기에 연결하지 못했어요"),
        "privacy_blockExplorer_success": MessageLookupByLibrary.simpleMessage(
          "블록 탐색기에 연결됐어요",
        ),
        "privacy_blockExplorer_urlError": MessageLookupByLibrary.simpleMessage(
          "URL에 http:// 또는 https:// 접두사가 없어요",
        ),
        "privacy_explorer_configure": MessageLookupByLibrary.simpleMessage(
          "직접 운영하는 블록 탐색기에 연결해 프라이버시를 높여 보세요. 위의 자세히 알아보기를 탭하세요.",
        ),
        "privacy_explorer_explorerAddress":
            MessageLookupByLibrary.simpleMessage(
          "탐색기 주소 입력",
        ),
        "privacy_explorer_explorerType_personal":
            MessageLookupByLibrary.simpleMessage("개인 블록 탐색기"),
        "privacy_explorer_title":
            MessageLookupByLibrary.simpleMessage("블록 탐색기"),
        "privacy_invalidCertificateModal_connectAnyway":
            MessageLookupByLibrary.simpleMessage("그래도 연결"),
        "privacy_invalidCertificateModal_content":
            MessageLookupByLibrary.simpleMessage(
          "이 노드의 인증서가 유효하지 않거나 자체 서명된 인증서예요. 연결이 안전하지 않을 수 있어요.\n그래도 연결하시겠어요?",
        ),
        "privacy_invalidCertificateModal_header":
            MessageLookupByLibrary.simpleMessage("유효하지 않은 인증서"),
        "privacy_node_configure": MessageLookupByLibrary.simpleMessage(
          "직접 노드를 운영해 프라이버시를 높여 보세요. 위의 ‘자세히 알아보기’를 탭해 주세요. ",
        ),
        "privacy_node_configure_blockHeight":
            MessageLookupByLibrary.simpleMessage(
          "블록 높이:",
        ),
        "privacy_node_configure_connectedToEsplora":
            MessageLookupByLibrary.simpleMessage("Esplora 서버에 연결됨"),
        "privacy_node_configure_noConnectionEsplora":
            MessageLookupByLibrary.simpleMessage("Esplora 서버에 연결하지 못했어요."),
        "privacy_node_connectedTo":
            MessageLookupByLibrary.simpleMessage("연결된 노드"),
        "privacy_node_connection_couldNotReach":
            MessageLookupByLibrary.simpleMessage("노드에 연결하지 못했어요."),
        "privacy_node_connection_localAddress_warning":
            MessageLookupByLibrary.simpleMessage(
          "‘향상된 프라이버시’를 켜도 Envoy는 로컬 네트워크에서 보안이 침해된 기기의 간섭을 막을 수 없어요.",
        ),
        "privacy_node_nodeAddress": MessageLookupByLibrary.simpleMessage(
          "노드 주소를 입력해 주세요",
        ),
        "privacy_node_nodeType_foundation":
            MessageLookupByLibrary.simpleMessage(
          "Foundation (기본값)",
        ),
        "privacy_node_nodeType_personal": MessageLookupByLibrary.simpleMessage(
          "개인 노드",
        ),
        "privacy_node_nodeType_publicServers":
            MessageLookupByLibrary.simpleMessage(
          "공개 서버",
        ),
        "privacy_node_title": MessageLookupByLibrary.simpleMessage("노드"),
        "privacy_privacyMode_betterPerformance":
            MessageLookupByLibrary.simpleMessage("더 나은 \n성능"),
        "privacy_privacyMode_improvedPrivacy":
            MessageLookupByLibrary.simpleMessage(
          "향상된\n프라이버시",
        ),
        "privacy_privacyMode_title": MessageLookupByLibrary.simpleMessage(
          "프라이버시 모드",
        ),
        "privacy_privacyMode_torSuggestionOff":
            MessageLookupByLibrary.simpleMessage(
          "Tor를 [[끄면]] Envoy 연결이 안정적이에요. 신규 사용자에게 권장해요.",
        ),
        "privacy_privacyMode_torSuggestionOn":
            MessageLookupByLibrary.simpleMessage(
          "프라이버시 향상을 위해 Tor가 [[켜져요]]. Envoy 연결이 불안정할 수 있어요.",
        ),
        "privacy_setting_add_node_modal_heading":
            MessageLookupByLibrary.simpleMessage("노드 추가"),
        "privacy_setting_clearnet_node_edit_note":
            MessageLookupByLibrary.simpleMessage("노드 편집"),
        "privacy_setting_clearnet_node_subheading":
            MessageLookupByLibrary.simpleMessage("노드가 Clearnet을 통해 연결되어 있어요."),
        "privacy_setting_connecting_node_fails_modal_failed":
            MessageLookupByLibrary.simpleMessage("노드를 연결하지 못했어요"),
        "privacy_setting_connecting_node_modal_cta":
            MessageLookupByLibrary.simpleMessage("연결"),
        "privacy_setting_connecting_node_modal_loading":
            MessageLookupByLibrary.simpleMessage("노드 연결 중"),
        "privacy_setting_onion_node_sbheading":
            MessageLookupByLibrary.simpleMessage("노드가 Tor를 통해 연결되어 있어요."),
        "privacy_setting_perfomance_heading":
            MessageLookupByLibrary.simpleMessage(
          "프라이버시 선택",
        ),
        "privacy_setting_perfomance_subheading":
            MessageLookupByLibrary.simpleMessage("Envoy를 인터넷에 어떻게 연결할까요?"),
        "qrTooBig_warning_subheading": MessageLookupByLibrary.simpleMessage(
          "스캔한 QR 코드에 데이터가 많아 Envoy가 불안정해질 수 있어요. 정말 계속하시겠어요?",
        ),
        "ramp_note": MessageLookupByLibrary.simpleMessage("Ramp 구매"),
        "ramp_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "대기 중인 Ramp 구매",
        ),
        "receive_QR_code_receive_QR_code_taproot_on_taproot_toggle":
            MessageLookupByLibrary.simpleMessage("Taproot 주소 사용"),
        "receive_mobileWallet_multiplePassportContent":
            MessageLookupByLibrary.simpleMessage(
          "이 주소로 받은 자금은 휴대폰만으로 사용할 수 있어요. 자금을 오프라인에 안전하게 보관하려면 [[여기]]에서 Passport 계정을 선택해 주세요.",
        ),
        "receive_mobileWallet_singlePassportContent":
            MessageLookupByLibrary.simpleMessage(
          "이 주소로 받은 자금은 휴대폰만으로 사용할 수 있어요. Passport로 자금을 오프라인에 안전하게 보관하려면 [[여기를 탭하세요]].",
        ),
        "receive_qr_code_heading": MessageLookupByLibrary.simpleMessage("받기"),
        "receive_qr_copy": MessageLookupByLibrary.simpleMessage("복사"),
        "receive_qr_rescanAccount": MessageLookupByLibrary.simpleMessage(
          "계정 다시 스캔",
        ),
        "receive_qr_share": MessageLookupByLibrary.simpleMessage("공유"),
        "receive_qr_signMessage":
            MessageLookupByLibrary.simpleMessage("메시지 서명"),
        "receive_toast_addressCopied": MessageLookupByLibrary.simpleMessage(
          "주소가 클립보드에 복사됐어요.",
        ),
        "receive_tx_list_awaitingConfirmation":
            MessageLookupByLibrary.simpleMessage("승인 대기 중"),
        "receive_tx_list_change": MessageLookupByLibrary.simpleMessage("잔돈"),
        "receive_tx_list_receive": MessageLookupByLibrary.simpleMessage("받기"),
        "receive_tx_list_scan": MessageLookupByLibrary.simpleMessage("스캔"),
        "receive_tx_list_send": MessageLookupByLibrary.simpleMessage("보내기"),
        "receive_tx_list_transfer": MessageLookupByLibrary.simpleMessage("이체"),
        "receive_verifyModalCore_content": m16,
        "receive_verifyModalPrime_content": m17,
        "recovery_scenario_Android_instruction1":
            MessageLookupByLibrary.simpleMessage(
                "Google에 로그인한 후 백업 데이터를 복원하세요"),
        "recovery_scenario_heading": MessageLookupByLibrary.simpleMessage(
          "어떻게 복구하나요?",
        ),
        "recovery_scenario_instruction2": MessageLookupByLibrary.simpleMessage(
          "Envoy를 설치하고 “Envoy 지갑 설정”을 탭하세요",
        ),
        "recovery_scenario_ios_instruction1":
            MessageLookupByLibrary.simpleMessage(
          "iCloud에 로그인한 후 iCloud 백업을 복원하세요",
        ),
        "recovery_scenario_ios_instruction3":
            MessageLookupByLibrary.simpleMessage(
          "그러면 Envoy가 매직 백업을 자동으로 복원해요",
        ),
        "recovery_scenario_subheading": MessageLookupByLibrary.simpleMessage(
          "Envoy 지갑을 복구하려면 아래의 간단한 안내를 따라 주세요.",
        ),
        "replaceByFee_boost_chosenFeeAddCoinsWarning":
            MessageLookupByLibrary.simpleMessage(
          "선택한 수수료를 맞추려면 코인을 더 추가해야 해요. Envoy가 자동으로 추가하며, 잠긴 코인은 절대 포함하지 않아요. ",
        ),
        "replaceByFee_boost_confirm_heading":
            MessageLookupByLibrary.simpleMessage(
          "거래 가속 중",
        ),
        "replaceByFee_boost_fail_header": MessageLookupByLibrary.simpleMessage(
          "거래를 가속하지 못했어요",
        ),
        "replaceByFee_boost_reviewCoinSelection":
            MessageLookupByLibrary.simpleMessage("코인 선택 검토"),
        "replaceByFee_boost_success_header":
            MessageLookupByLibrary.simpleMessage(
          "거래를 가속했어요",
        ),
        "replaceByFee_boost_tx_boostFee": MessageLookupByLibrary.simpleMessage(
          "가속 수수료",
        ),
        "replaceByFee_boost_tx_heading": MessageLookupByLibrary.simpleMessage(
          "거래를 가속할 \n준비가 됐어요",
        ),
        "replaceByFee_cancelAmountNone_None":
            MessageLookupByLibrary.simpleMessage(
          "없음",
        ),
        "replaceByFee_cancelAmountNone_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이 거래를 취소하는 데 드는 네트워크 수수료 때문에 지갑으로 돌려받는 금액이 없어요.\n\n정말 취소하시겠어요?",
        ),
        "replaceByFee_cancel_confirm_heading":
            MessageLookupByLibrary.simpleMessage(
          "거래 취소 중",
        ),
        "replaceByFee_cancel_fail_heading":
            MessageLookupByLibrary.simpleMessage(
          "거래를 취소하지 못했어요",
        ),
        "replaceByFee_cancel_overlay_modal_cancelationFees":
            MessageLookupByLibrary.simpleMessage("취소 수수료"),
        "replaceByFee_cancel_overlay_modal_proceedWithCancelation":
            MessageLookupByLibrary.simpleMessage("취소 진행"),
        "replaceByFee_cancel_overlay_modal_receivingAmount":
            MessageLookupByLibrary.simpleMessage("받는 금액"),
        "replaceByFee_cancel_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "승인되지 않은 거래를 수수료가 더 높고 자금을 지갑으로 되돌려 보내는 거래로 대체하세요.",
        ),
        "replaceByFee_cancel_success_heading":
            MessageLookupByLibrary.simpleMessage(
          "거래를 취소했어요",
        ),
        "replaceByFee_cancel_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "이번 요청은 취소 시도예요. 원래 거래가 이 취소 시도보다 먼저 승인될 가능성이 조금 있어요.",
        ),
        "replaceByFee_coindetails_overlayNotice":
            MessageLookupByLibrary.simpleMessage(
          "거래 브로드캐스트가 완료되면 가속 및 취소 기능을 사용할 수 있어요.",
        ),
        "replaceByFee_coindetails_overlay_boost":
            MessageLookupByLibrary.simpleMessage("가속"),
        "replaceByFee_coindetails_overlay_modal_heading":
            MessageLookupByLibrary.simpleMessage("거래 가속"),
        "replaceByFee_coindetails_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage("더 빨리 승인되도록 거래 수수료를 높이세요."),
        "replaceByFee_edit_transaction_requiredAmount":
            MessageLookupByLibrary.simpleMessage("가속에 필요한 금액"),
        "replaceByFee_modal_deletedInactiveTX_ramp_heading":
            MessageLookupByLibrary.simpleMessage("거래가 제거됐어요"),
        "replaceByFee_modal_deletedInactiveTX_ramp_subheading":
            MessageLookupByLibrary.simpleMessage(
          "다음 Ramp ID의 미완료 구매가 5일이 지나 활동 내역에서 제거됐어요.",
        ),
        "replaceByFee_modal_deletedInactiveTX_stripe_heading":
            MessageLookupByLibrary.simpleMessage("거래가 제거됐어요"),
        "replaceByFee_modal_deletedInactiveTX_stripe_subheading":
            MessageLookupByLibrary.simpleMessage(
          "다음 Stripe ID의 미완료 구매는 5일이 지나 활동 내역에서 제거됐어요.",
        ),
        "replaceByFee_newFee_modal_heading":
            MessageLookupByLibrary.simpleMessage(
          "새 거래 수수료",
        ),
        "replaceByFee_newFee_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "기존 거래를 가속하기 위해 다음 새 수수료를 지불하게 돼요:",
        ),
        "replaceByFee_newFee_modal_subheading_replacing":
            MessageLookupByLibrary.simpleMessage("다음 기존 수수료를 대체해요:"),
        "replaceByFee_ramp_incompleteTransactionAutodeleteWarning":
            MessageLookupByLibrary.simpleMessage("완료되지 않은 구매는 5일 후 자동으로 제거돼요"),
        "replaceByFee_toastCoinSelection_failed":
            MessageLookupByLibrary.simpleMessage("이 코인 선택을 적용할 수 없어요."),
        "replaceByFee_toastError_TxConfirmed":
            MessageLookupByLibrary.simpleMessage(
          "오류: 거래가 확인됐어요.",
        ),
        "replaceByFee_warning_extraUTXO_overlay_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "선택한 수수료를 맞추려면 코인을 더 추가해야 해요. Envoy가 자동으로 추가하며, 잠긴 코인은 절대 포함하지 않아요. \n\n다음 화면에서 이 선택을 검토하거나 편집할 수 있어요.",
        ),
        "rescanAccount_pullToSync_pullToSync":
            MessageLookupByLibrary.simpleMessage(
          "당겨서 동기화",
        ),
        "rescanAccount_rescanning_rescanningAccount":
            MessageLookupByLibrary.simpleMessage(
                "계정을 다시 스캔 중이에요. Envoy를 닫지 마세요."),
        "rescanAccount_sizeModal_1000Addresses":
            MessageLookupByLibrary.simpleMessage("주소 1000개 (약 10분)"),
        "rescanAccount_sizeModal_300Addresses":
            MessageLookupByLibrary.simpleMessage("주소 300개 (약 3분)"),
        "rescanAccount_sizeModal_500Addresses":
            MessageLookupByLibrary.simpleMessage("주소 500개 (약 5분)"),
        "rescanAccount_sizeModal_content": MessageLookupByLibrary.simpleMessage(
          "이전에 주소 100개를 스캔했어요. 누락된 자금이 있다면 더 많은 주소를 스캔해 보세요.",
        ),
        "rescanAccount_sizeModal_header": MessageLookupByLibrary.simpleMessage(
          "계정 다시 스캔",
        ),
        "rescanAccount_toast_rescanningFailed": m18,
        "rescanAccount_toast_rescanningStarted":
            MessageLookupByLibrary.simpleMessage("재스캔을 시작했어요. Envoy를 닫지 마세요."),
        "rescanAccount_toast_rescanningSuccessful": m19,
        "scanner_toast_failedConnectPrime":
            MessageLookupByLibrary.simpleMessage(
          "Passport Prime에 연결하지 못했어요. 다시 시도해 보고, 문제가 계속되면 고객 지원에 문의해 주세요.",
        ),
        "scanner_toast_notValidQr": MessageLookupByLibrary.simpleMessage(
          "유효한 QR이 아니에요.",
        ),
        "scv_cameraModalUnexpectedQrFormat_content":
            MessageLookupByLibrary.simpleMessage(
          "Passport의 보안 점검 QR 코드를 스캔하고 있는지 확인해 주세요.",
        ),
        "scv_cameraModalUnexpectedQrFormat_header":
            MessageLookupByLibrary.simpleMessage("예상치 못한 QR 형식"),
        "scv_checkingDeviceSecurity": MessageLookupByLibrary.simpleMessage(
          "기기 보안 점검 중",
        ),
        "send_QrReview_viewDetails": MessageLookupByLibrary.simpleMessage(
          "세부 정보 보기",
        ),
        "send_QrScan_saveToFile":
            MessageLookupByLibrary.simpleMessage("파일로 저장"),
        "send_build_amount": MessageLookupByLibrary.simpleMessage("금액"),
        "send_build_header":
            MessageLookupByLibrary.simpleMessage("거래 세부 정보 확인"),
        "send_build_subheader": MessageLookupByLibrary.simpleMessage(
          "계속하기 전에 거래 세부 정보가 올바른지 확인해 주세요.",
        ),
        "send_build_viewEditDetails": MessageLookupByLibrary.simpleMessage(
          "세부 정보 보기 및 편집",
        ),
        "send_editTxDetailsSubsatModal_activate":
            MessageLookupByLibrary.simpleMessage("활성화"),
        "send_editTxDetailsSubsatModal_content":
            MessageLookupByLibrary.simpleMessage(
          "계속하기 전에 연결된 노드가 1 sat/vb 미만의 수수료율을 지원하는지 확인해 주세요.",
        ),
        "send_editTxDetailsSubsatModal_header":
            MessageLookupByLibrary.simpleMessage("1 sat/vb 미만 수수료율"),
        "send_editTxDetails_addNoteExample":
            MessageLookupByLibrary.simpleMessage(
          "예: P2P로 비트코인 구매",
        ),
        "send_editTxDetails_applyChangeTag":
            MessageLookupByLibrary.simpleMessage(
          "잔돈 태그 적용",
        ),
        "send_editTxDetails_applyChanges": MessageLookupByLibrary.simpleMessage(
          "변경 사항 적용",
        ),
        "send_editTxDetails_changeAddress":
            MessageLookupByLibrary.simpleMessage(
          "잔돈 주소",
        ),
        "send_editTxDetails_changeAmount": MessageLookupByLibrary.simpleMessage(
          "잔돈 금액",
        ),
        "send_editTxDetails_feeNoEstimatePossible":
            MessageLookupByLibrary.simpleMessage("추정할 수 없음"),
        "send_editTxDetails_spendingFromAccount":
            MessageLookupByLibrary.simpleMessage("사용할 계정"),
        "send_editTxDetails_spentFrom": MessageLookupByLibrary.simpleMessage(
          "사용 출처",
        ),
        "send_editTxDetails_tagDetails": MessageLookupByLibrary.simpleMessage(
          "태그 세부 정보",
        ),
        "send_keyboard_address_confirm":
            MessageLookupByLibrary.simpleMessage("확인"),
        "send_keyboard_address_loading": MessageLookupByLibrary.simpleMessage(
          "불러오는 중…",
        ),
        "send_keyboard_amount_enter_valid_address":
            MessageLookupByLibrary.simpleMessage("올바른 주소 입력"),
        "send_keyboard_amount_insufficient_funds_info":
            MessageLookupByLibrary.simpleMessage("잔액 부족"),
        "send_keyboard_amount_too_low_info":
            MessageLookupByLibrary.simpleMessage(
          "금액이 너무 적어요",
        ),
        "send_keyboard_enterAddress":
            MessageLookupByLibrary.simpleMessage("주소 입력"),
        "send_keyboard_send_max":
            MessageLookupByLibrary.simpleMessage("최대 금액 보내기"),
        "send_keyboard_to": MessageLookupByLibrary.simpleMessage("수신:"),
        "send_qrReviewModalCantReadSignedMessage_header":
            MessageLookupByLibrary.simpleMessage("서명된 메시지를 읽을 수 없어요"),
        "send_qrReviewModalCantReadSignedTx_header":
            MessageLookupByLibrary.simpleMessage("서명된 거래를 읽을 수 없어요"),
        "send_qrReview_scanSignedTransaction":
            MessageLookupByLibrary.simpleMessage(
          "서명된 거래 스캔",
        ),
        "send_qrReview_viewDetails": MessageLookupByLibrary.simpleMessage(
          "세부 정보 보기",
        ),
        "send_qrScan_header": MessageLookupByLibrary.simpleMessage(
          "Passport로 이 QR 코드를 스캔해 주세요",
        ),
        "send_qrScan_scanQrWithPassportFirst":
            MessageLookupByLibrary.simpleMessage(
          "먼저 Passport로 QR 스캔",
        ),
        "send_qrScan_subheader": MessageLookupByLibrary.simpleMessage(
          "Passport에서 서명할 거래가 담겨 있어요.",
        ),
        "send_qrScan_verifyOnPassport": MessageLookupByLibrary.simpleMessage(
          "Passport에서 확인",
        ),
        "send_qrSend_header": MessageLookupByLibrary.simpleMessage(
          "거래를 보낼 준비가 됐어요",
        ),
        "send_qrSend_subheader": MessageLookupByLibrary.simpleMessage(
          "Envoy가 이 거래를 비트코인 네트워크로 보내요.",
        ),
        "send_qr_code_card_heading": MessageLookupByLibrary.simpleMessage(
          "Passport로 QR 코드를 스캔해 주세요",
        ),
        "send_qr_code_card_subheading": MessageLookupByLibrary.simpleMessage(
          "Passport에서 서명할 거래가 담겨 있어요.",
        ),
        "send_qr_code_subheading": MessageLookupByLibrary.simpleMessage(
          "이제 Passport에 표시된 QR 코드를 휴대폰 카메라로 스캔할 수 있어요.",
        ),
        "send_quantumBuildOutOfRange_makeSureInRangeUnlocked":
            MessageLookupByLibrary.simpleMessage(
          "계속하려면 Passport Prime이 켜져 있고, 연결 범위 안에 있으며, 잠금 해제되어 있는지 확인해 주세요.",
        ),
        "send_quantumBuildOutOfRange_waitingForPassport":
            MessageLookupByLibrary.simpleMessage("Passport 대기 중"),
        "send_quantumBuild_signWithPassport":
            MessageLookupByLibrary.simpleMessage(
          "Passport로 서명하기",
        ),
        "send_quantumReview_connectedToPassport":
            MessageLookupByLibrary.simpleMessage("Passport에 연결됨"),
        "send_quantumReview_transactionTransferred":
            MessageLookupByLibrary.simpleMessage("거래 전송됨"),
        "send_quantumReview_transferringTransaction":
            MessageLookupByLibrary.simpleMessage("거래 전송 중 "),
        "send_quantumReview_waitForSigning":
            MessageLookupByLibrary.simpleMessage(
          "서명을 기다려 주세요 ",
        ),
        "send_quantumReview_waitingForSigning":
            MessageLookupByLibrary.simpleMessage("서명 대기 중 "),
        "send_quantumSend_transactionready":
            MessageLookupByLibrary.simpleMessage(
          "거래 준비 완료",
        ),
        "send_reviewScreen_sendMaxWarning":
            MessageLookupByLibrary.simpleMessage(
          "최대 금액 보내기 – 수수료는 보내는 금액에서 차감돼요.",
        ),
        "send_review_header":
            MessageLookupByLibrary.simpleMessage("거래 세부 정보 확인"),
        "send_review_subheader": MessageLookupByLibrary.simpleMessage(
          "아래 세부 정보가 Passport에 표시된 내용과 일치하는지 확인해 주세요.",
        ),
        "settings_advanced": MessageLookupByLibrary.simpleMessage("고급"),
        "settings_advancedModalReceiveSegwit_content":
            MessageLookupByLibrary.simpleMessage(
          "이 토글을 끄면 받기를 탭할 때 Native Segwit 주소가 생성돼요. 대부분의 비트코인 지갑에서 사용하는 기본 주소 유형이에요.",
        ),
        "settings_advancedModalReceiveSegwit_title":
            MessageLookupByLibrary.simpleMessage("Segwit으로 받기"),
        "settings_advancedModalReceiveTaproot_content":
            MessageLookupByLibrary.simpleMessage(
          "이 토글을 켜면 받기를 탭할 때 Taproot 주소가 생성돼요. 계속하기 전에 비트코인을 보내는 쪽이 Taproot를 지원하는지 확인해 주세요.",
        ),
        "settings_advancedModalReceiveTaproot_title":
            MessageLookupByLibrary.simpleMessage("Taproot로 받기"),
        "settings_advanced_enableBuyRamp": MessageLookupByLibrary.simpleMessage(
          "Envoy에서 구매",
        ),
        "settings_advanced_enabled_signet_modal_link":
            MessageLookupByLibrary.simpleMessage("Signet은 [[여기]]서 자세히 알아보세요."),
        "settings_advanced_enabled_signet_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Signet을 활성화하면 Envoy 지갑의 Signet 버전이 추가돼요. 이 기능은 주로 개발자나 테스터가 사용하며 실제 가치는 전혀 없어요.",
        ),
        "settings_advanced_enabled_testnet_modal_link":
            MessageLookupByLibrary.simpleMessage("방법은 [[여기]]에서 확인해 주세요."),
        "settings_advanced_enabled_testnet_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Testnet을 켜면 Envoy 지갑에 Testnet4 버전이 추가되고 Passport의 Testnet 계정을 연결할 수 있어요.",
        ),
        "settings_advanced_receiveToTaproot":
            MessageLookupByLibrary.simpleMessage(
          "Taproot로 받기",
        ),
        "settings_advanced_resetWarnings": MessageLookupByLibrary.simpleMessage(
          "모든 경고 초기화",
        ),
        "settings_advanced_signet":
            MessageLookupByLibrary.simpleMessage("Signet"),
        "settings_advanced_taproot": MessageLookupByLibrary.simpleMessage(
          "Taproot",
        ),
        "settings_advanced_taproot_modal_cta1":
            MessageLookupByLibrary.simpleMessage("활성화"),
        "settings_advanced_taproot_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Taproot는 고급 기능이며 아직 지원하는 지갑이 제한적이에요.\n\n주의해서 진행해 주세요.",
        ),
        "settings_advanced_testnet": MessageLookupByLibrary.simpleMessage(
          "Testnet",
        ),
        "settings_amount": MessageLookupByLibrary.simpleMessage("금액을 Sats로 보기"),
        "settings_currency": MessageLookupByLibrary.simpleMessage("통화"),
        "settings_show_fiat":
            MessageLookupByLibrary.simpleMessage("법정화폐 금액 표시"),
        "settings_viewEnvoyLogs": MessageLookupByLibrary.simpleMessage(
          "Envoy 로그 보기",
        ),
        "signMessage_mainSignedQr_scanQr": MessageLookupByLibrary.simpleMessage(
          "QR 코드를 스캔해 주세요",
        ),
        "signMessage_mainSignedQr_scanQrSubheader":
            MessageLookupByLibrary.simpleMessage("서명된 메시지가 담겨 있어요."),
        "signMessage_mainSigned_copySignature":
            MessageLookupByLibrary.simpleMessage("서명 복사"),
        "signMessage_mainSigned_header": MessageLookupByLibrary.simpleMessage(
          "메시지 서명 완료",
        ),
        "signMessage_mainSigned_saveSignatureToFile":
            MessageLookupByLibrary.simpleMessage("서명을 파일로 저장"),
        "signMessage_mainSigned_signatureInvalid":
            MessageLookupByLibrary.simpleMessage("유효하지 않은 서명"),
        "signMessage_mainSigned_signatureValid":
            MessageLookupByLibrary.simpleMessage("유효한 서명"),
        "signMessage_main_addressDoesNotBelong":
            MessageLookupByLibrary.simpleMessage(
          "이 계정에 속한 주소가 아니에요.\n다른 주소를 입력해 주세요.",
        ),
        "signMessage_main_enterPasteMessage":
            MessageLookupByLibrary.simpleMessage(
          "메시지를 입력하거나 붙여넣으세요",
        ),
        "signMessage_main_messageHeader": MessageLookupByLibrary.simpleMessage(
          "메시지",
        ),
        "signMessage_main_signatureHeader":
            MessageLookupByLibrary.simpleMessage(
          "서명",
        ),
        "signMessage_qrCamera_importFromFile":
            MessageLookupByLibrary.simpleMessage(
          "파일에서 가져오기",
        ),
        "signMessage_qr_header": MessageLookupByLibrary.simpleMessage(
          "Passport로 QR 코드 스캔",
        ),
        "signMessage_qr_importSignature": MessageLookupByLibrary.simpleMessage(
          "서명 가져오기",
        ),
        "signMessage_qr_saveToFile":
            MessageLookupByLibrary.simpleMessage("파일로 저장"),
        "signMessage_qr_scannedSignedByPassport":
            MessageLookupByLibrary.simpleMessage("Passport에서 스캔 및 서명 완료"),
        "signMessage_qr_subheader": MessageLookupByLibrary.simpleMessage(
          "Passport에서 서명할 메시지가 담겨 있어요.",
        ),
        "stalls_before_sending_tx_add_note_modal_cta2":
            MessageLookupByLibrary.simpleMessage("괜찮아요"),
        "stalls_before_sending_tx_add_note_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
                "거래 메모는 나중에 코인을 사용할 때 유용할 수 있어요."),
        "stalls_before_sending_tx_scanning_broadcasting_fail_heading":
            MessageLookupByLibrary.simpleMessage("거래를 보내지 못했어요"),
        "stalls_before_sending_tx_scanning_broadcasting_fail_subheading":
            MessageLookupByLibrary.simpleMessage("연결을 확인하고 다시 시도해 주세요"),
        "stalls_before_sending_tx_scanning_broadcasting_fail_subsat_subheading":
            MessageLookupByLibrary.simpleMessage(
          "연결된 노드가 1 sat 미만의 수수료율이 적용된 거래를 브로드캐스트할 수 있는지 확인해 주세요.",
        ),
        "stalls_before_sending_tx_scanning_broadcasting_success_heading":
            MessageLookupByLibrary.simpleMessage("거래를 보냈어요"),
        "stalls_before_sending_tx_scanning_broadcasting_success_subheading":
            MessageLookupByLibrary.simpleMessage(
          "계정 상세 화면에서 거래를 탭하면 세부 정보를 확인할 수 있어요.",
        ),
        "stalls_before_sending_tx_scanning_heading":
            MessageLookupByLibrary.simpleMessage("거래를 보내는 중"),
        "stalls_before_sending_tx_scanning_subheading":
            MessageLookupByLibrary.simpleMessage("몇 초 정도 걸릴 수 있어요"),
        "stripe_note": MessageLookupByLibrary.simpleMessage("Stripe 구매"),
        "stripe_pendingVoucher": MessageLookupByLibrary.simpleMessage(
          "대기 중인 Stripe 구매",
        ),
        "tagDetails_EditTagName":
            MessageLookupByLibrary.simpleMessage("태그 이름 편집"),
        "tagSelection_example1": MessageLookupByLibrary.simpleMessage("지출"),
        "tagSelection_example2": MessageLookupByLibrary.simpleMessage("개인"),
        "tagSelection_example3": MessageLookupByLibrary.simpleMessage("저축"),
        "tagSelection_example4": MessageLookupByLibrary.simpleMessage("기부"),
        "tagSelection_example5": MessageLookupByLibrary.simpleMessage("여행"),
        "tagged_coin_details_inputs_fails_cta2":
            MessageLookupByLibrary.simpleMessage("변경 사항 취소"),
        "tagged_coin_details_menu_cta1": MessageLookupByLibrary.simpleMessage(
          "태그 이름 편집",
        ),
        "tagged_tagDetails_emptyState_explainer":
            MessageLookupByLibrary.simpleMessage("이 태그에 할당된 코인이 없어요."),
        "tagged_tagDetails_sheet_cta1": MessageLookupByLibrary.simpleMessage(
          "선택 항목 보내기",
        ),
        "tagged_tagDetails_sheet_cta2": MessageLookupByLibrary.simpleMessage(
          "선택 항목 태그 지정",
        ),
        "tagged_tagDetails_sheet_retag_cta2":
            MessageLookupByLibrary.simpleMessage(
          "선택 항목 태그 변경",
        ),
        "tagged_tagDetails_sheet_transferSelected":
            MessageLookupByLibrary.simpleMessage("선택 항목 이체"),
        "tap_and_drag_first_time_text": MessageLookupByLibrary.simpleMessage(
          "길게 누른 채 드래그해 계정 순서를 바꾸세요.",
        ),
        "taproot_passport_dialog_heading": MessageLookupByLibrary.simpleMessage(
          "Passport의 Taproot",
        ),
        "taproot_passport_dialog_later": MessageLookupByLibrary.simpleMessage(
          "나중에 하기",
        ),
        "taproot_passport_dialog_reconnect":
            MessageLookupByLibrary.simpleMessage(
          "Passport 다시 연결",
        ),
        "taproot_passport_dialog_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Passport Taproot 계정을 활성화하려면 펌웨어 2.3.0 이상을 사용 중인지 확인하고 Passport를 다시 연결해 주세요.",
        ),
        "toast_foundationServersDown": MessageLookupByLibrary.simpleMessage(
          "Foundation 서버에 연결할 수 없어요",
        ),
        "toast_newEnvoyUpdateAvailable": MessageLookupByLibrary.simpleMessage(
          "새 Envoy 업데이트가 있어요",
        ),
        "toast_repairingSuccessful_content":
            MessageLookupByLibrary.simpleMessage(
          "Prime과 다시 페어링했어요.",
        ),
        "torToast_learnMore_retryTorConnection":
            MessageLookupByLibrary.simpleMessage("Tor 연결 다시 시도"),
        "torToast_learnMore_temporarilyDisableTor":
            MessageLookupByLibrary.simpleMessage("Tor 일시적으로 비활성화"),
        "torToast_learnMore_warningBody": MessageLookupByLibrary.simpleMessage(
          "Envoy가 Tor에 다시 연결될 때까지 앱 성능이 저하될 수 있어요.\n\nTor를 비활성화하면 Envoy 서버에 직접 연결되지만, 프라이버시 측면의 [[트레이드오프]]가 있어요.",
        ),
        "tor_connectivity_toast_warning": MessageLookupByLibrary.simpleMessage(
          "Tor 연결에 문제가 있어요",
        ),
        "transfer_fromTo_transferFrom": MessageLookupByLibrary.simpleMessage(
          "출금 계정",
        ),
        "transfer_fromTo_transferTo":
            MessageLookupByLibrary.simpleMessage("입금 계정"),
        "video_connectingToTorNetwork": MessageLookupByLibrary.simpleMessage(
          "Tor 네트워크에 연결 중",
        ),
        "video_loadingTorText": MessageLookupByLibrary.simpleMessage(
          "Envoy가 Tor 네트워크를 통해 동영상을 불러오는 중",
        ),
        "video_unableToLoad": MessageLookupByLibrary.simpleMessage(
          "동영상을 불러올 수 없어요",
        ),
        "wallet_security_modal_1_4_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy는 [[Android 자동 백업]]을 통해 모바일 지갑 시드를 안전하게 자동으로 백업해요.\n\n시드는 항상 종단간 암호화되며 Google은 절대 볼 수 없어요.",
        ),
        "wallet_security_modal_1_4_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy는 모바일 지갑 시드를 [[iCloud 키체인]]에 안전하게 자동으로 백업해요.\n\n시드는 항상 종단간 암호화되며 Apple은 절대 볼 수 없어요.",
        ),
        "wallet_security_modal_2_4_subheading":
            MessageLookupByLibrary.simpleMessage(
          "태그, 메모, 계정, 설정을 포함한 지갑 데이터는 Foundation 서버에 자동으로 백업돼요.\n\n이 백업은 먼저 지갑 시드로 암호화되므로 Foundation은 데이터에 절대 접근할 수 없어요.",
        ),
        "wallet_security_modal_3_4_android_subheading":
            MessageLookupByLibrary.simpleMessage(
          "지갑을 복구하려면 Google 계정에 로그인하기만 하면 돼요. Envoy가 지갑 시드와 백업 데이터를 자동으로 다운로드해요.\n\nGoogle 계정은 강력한 비밀번호와 2FA로 보호하는 것을 권장해요.",
        ),
        "wallet_security_modal_3_4_ios_subheading":
            MessageLookupByLibrary.simpleMessage(
          "지갑을 복구하려면 iCloud 계정에 로그인하기만 하면 돼요. Envoy가 지갑 시드와 백업 데이터를 자동으로 다운로드해요.\n\niCloud 계정은 강력한 비밀번호와 2FA로 보호하는 것을 권장해요.",
        ),
        "wallet_security_modal_4_4_heading":
            MessageLookupByLibrary.simpleMessage(
          "데이터 보호 방식",
        ),
        "wallet_security_modal_4_4_subheading":
            MessageLookupByLibrary.simpleMessage(
          "매직 백업 대신 지갑 시드와 데이터를 직접 보호하고 싶어도 괜찮아요!\n\n이전 화면으로 돌아가 매직 백업을 끄기만 하면 돼요.",
        ),
        "wallet_security_modal_HowToRecoverYourWallet":
            MessageLookupByLibrary.simpleMessage("지갑 복구 방법"),
        "wallet_security_modal_HowYourDatatIsSecured":
            MessageLookupByLibrary.simpleMessage("데이터 보호 방식"),
        "wallet_security_modal_HowYourSeedIsSecured":
            MessageLookupByLibrary.simpleMessage("시드 보호 방식"),
        "wallet_security_modal_HowYourWalletIsSecured":
            MessageLookupByLibrary.simpleMessage("지갑 보호 방식"),
        "wallet_security_modal_WantToOptOut":
            MessageLookupByLibrary.simpleMessage(
          "사용하지 않으려면?",
        ),
        "wallet_security_modal__heading": MessageLookupByLibrary.simpleMessage(
          "보안 팁",
        ),
        "wallet_security_modal_subheading":
            MessageLookupByLibrary.simpleMessage(
          "Envoy가 인터넷에 연결된 모바일 지갑의 권장 금액을 넘는 비트코인을 보관하고 있어요.\n\n강력한 보안의 오프라인 보관을 위해 Foundation은 Passport 하드웨어 지갑을 권장해요.",
        ),
        "wallet_setup_success_heading": MessageLookupByLibrary.simpleMessage(
          "지갑이 준비됐어요",
        ),
        "wallet_setup_success_subheading": MessageLookupByLibrary.simpleMessage(
          "Envoy 설정이 완료되어 비트코인을 보관할 준비가 됐어요!",
        ),
        "welcome_screen_ctA1":
            MessageLookupByLibrary.simpleMessage("Envoy 지갑 설정"),
        "welcome_screen_cta2":
            MessageLookupByLibrary.simpleMessage("Passport 관리"),
        "welcome_screen_heading": MessageLookupByLibrary.simpleMessage(
          "Envoy에 어서 오세요",
        ),
      };
}
