// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:convert';
import 'dart:io';

import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/business/envoy_seed.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/envoy_button.dart';
import 'package:envoy/ui/home/cards/accounts/qr_tab.dart';
import 'package:envoy/ui/home/home_state.dart';
import 'package:envoy/ui/routes/accounts_router.dart';
import 'package:envoy/ui/state/accounts_state.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/widgets/toast/envoy_toast.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/theme/new_envoy_color.dart';
import 'package:envoy/ui/widgets/envoy_qr_widget.dart';
import 'package:envoy/ui/widgets/scanner/decoders/generic_qr_decoder.dart';
import 'package:envoy/ui/widgets/scanner/qr_scanner.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:envoy/util/console.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:file_selector/file_selector.dart';
import 'package:file_saver/file_saver.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:path_provider/path_provider.dart';
import 'package:envoy/ui/components/checkbox.dart';
import 'package:envoy/ui/home/cards/accounts/address_explorer_card.dart';

const MethodChannel _envoyPlatform = MethodChannel('envoy');

String buildAddressDerivationPath({
  required AddressType addressType,
  required Network network,
  required int accountIndex,
  required int addressIndex,
  required bool isChange,
}) {
  final purpose = switch (addressType) {
    AddressType.p2Pkh => 44,
    AddressType.p2Sh => 45,
    AddressType.p2Wpkh => 84,
    AddressType.p2Wsh => 48,
    AddressType.p2Tr => 86,
    AddressType.p2ShWpkh => 49,
    AddressType.p2ShWsh => 48,
  };
  final coinType = network == Network.bitcoin ? 0 : 1;
  final changeIndex = isChange ? 1 : 0;

  return "m/$purpose'/$coinType'/$accountIndex'/$changeIndex/$addressIndex";
}

String buildSignMessageQrPayload({
  required String derivationPath,
  required String message,
}) =>
    'signmessage $derivationPath ascii:$message';

Future<void> _saveSignedTextToFile({
  required String text,
  required String baseName,
}) async {
  final bytes = Uint8List.fromList(utf8.encode(text));
  try {
    if (Platform.isAndroid) {
      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/$baseName.txt');
      await tempFile.writeAsBytes(bytes);
      await _envoyPlatform.invokeMethod('save_document', {
        'from': tempFile.path,
        'mimeType': MimeType.text.type,
      });
    } else {
      await FileSaver.instance.saveAs(
        name: baseName,
        bytes: bytes,
        fileExtension: 'txt',
        mimeType: MimeType.text,
      );
    }
  } catch (e) {
    kPrint(e);
  }
}

/// Data passed to the result page via route extra
class SignMessageResultData {
  final String address;
  final String signature;
  final String formattedResult;
  final String message;
  final String accountId;
  final bool isValid;

  const SignMessageResultData({
    required this.address,
    required this.signature,
    required this.formattedResult,
    required this.message,
    required this.accountId,
    this.isValid = true,
  });
}

enum _InputPageState { input, qr }

class SignMessageCard extends ConsumerStatefulWidget {
  final EnvoyAccount account;
  final String? initialAddress;

  SignMessageCard(this.account, {this.initialAddress})
      : super(key: UniqueKey());

  @override
  ConsumerState<SignMessageCard> createState() => _SignMessageCardState();
}

class _SignMessageCardState extends ConsumerState<SignMessageCard> {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  _InputPageState _pageState = _InputPageState.input;

  // Address resolution
  String? _resolvedDerivationPath;
  String? _addressWarning;
  bool _isResolvingAddress = false;

  // Signing
  bool _signing = false;

  // QR state (cold wallet)
  String? _qrData;
  bool _scannedByPassport = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 10)).then((_) {
      ref.read(homeShellOptionsProvider.notifier).state = null;
      ref.read(currentAddressDetailIndexProvider.notifier).state = null;
    });

    if (widget.initialAddress != null && widget.initialAddress!.isNotEmpty) {
      _addressController.text = _formatAddressChunked(widget.initialAddress!);
      Future.microtask(() => _resolveAddress(widget.initialAddress!));
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  String _formatAddressChunked(String address) {
    final buffer = StringBuffer();
    for (int i = 0; i < address.length; i++) {
      buffer.write(address[i]);
      if ((i + 1) % 4 == 0 && i != address.length - 1) {
        buffer.write(' ');
      }
    }
    return buffer.toString();
  }

  // --- Address Resolution ---

  String _buildDerivationPath(int index, bool isChange) {
    final account =
        ref.read(accountStateProvider(widget.account.id)) ?? widget.account;
    return buildAddressDerivationPath(
      addressType: account.preferredAddressType,
      network: account.network,
      accountIndex: account.index,
      addressIndex: index,
      isChange: isChange,
    );
  }

  Future<void> _resolveAddress(String address) async {
    if (address.isEmpty) {
      setState(() {
        _resolvedDerivationPath = null;
        _addressWarning = null;
      });
      return;
    }

    final handler = widget.account.handler;
    if (handler == null) {
      setState(() {
        _addressWarning = "Account handler not available";
        _resolvedDerivationPath = null;
      });
      return;
    }

    setState(() {
      _isResolvingAddress = true;
      _addressWarning = null;
      _resolvedDerivationPath = null;
    });

    final account =
        ref.read(accountStateProvider(widget.account.id)) ?? widget.account;
    final addressType = account.preferredAddressType;

    // Search receive addresses first (batches of 50, up to 200)
    for (int batchEnd = 50; batchEnd <= 200; batchEnd += 50) {
      try {
        final peeked = await handler.peekAddresses(
          addressType: addressType,
          fromIndex: 0,
          toIndex: batchEnd,
          isChange: false,
        );
        final match = peeked.where((t) => t.$2 == address).firstOrNull;
        if (match != null) {
          setState(() {
            _resolvedDerivationPath = _buildDerivationPath(match.$1, false);
            _addressWarning = null;
            _isResolvingAddress = false;
          });
          return;
        }
      } catch (_) {
        break;
      }
    }

    // Search change addresses (batches of 50, up to 200)
    for (int batchEnd = 50; batchEnd <= 200; batchEnd += 50) {
      try {
        final peeked = await handler.peekAddresses(
          addressType: addressType,
          fromIndex: 0,
          toIndex: batchEnd,
          isChange: true,
        );
        final match = peeked.where((t) => t.$2 == address).firstOrNull;
        if (match != null) {
          setState(() {
            _resolvedDerivationPath = _buildDerivationPath(match.$1, true);
            _addressWarning = null;
            _isResolvingAddress = false;
          });
          return;
        }
      } catch (_) {
        break;
      }
    }

    setState(() {
      _addressWarning = S().signMessage_main_addressDoesNotBelong;
      _resolvedDerivationPath = null;
      _isResolvingAddress = false;
    });
  }

  // --- Navigation to result ---

  void _navigateToResult(SignMessageResultData data) {
    context.go(ROUTE_ACCOUNT_SIGN_MESSAGE_RESULT, extra: data);
  }

  // --- Hot Wallet Sign ---

  Future<void> _signHot() async {
    final message = _messageController.text.trim();
    final address = _addressController.text.trim().replaceAll(' ', '');
    if (message.isEmpty || address.isEmpty) return;
    if (_resolvedDerivationPath == null) return;

    setState(() {
      _signing = true;
    });

    try {
      final seed = await EnvoySeed().get();
      if (seed == null) {
        setState(() {
          _signing = false;
        });
        return;
      }

      final signed = await EnvoySignMessage.signMessage(
        seedWords: seed,
        derivationPath: _resolvedDerivationPath!,
        message: message,
        network: widget.account.network,
      );

      final formatted =
          await EnvoySignMessage.formatSignedMessage(signed: signed);

      setState(() {
        _signing = false;
      });

      _navigateToResult(SignMessageResultData(
        address: signed.address,
        signature: signed.signature,
        formattedResult: formatted,
        message: message,
        accountId: widget.account.id,
        isValid: true,
      ));
    } catch (e) {
      setState(() {
        _signing = false;
      });
    }
  }

  // --- Cold Wallet Flow ---

  void _signCold() {
    final message = _messageController.text.trim();
    if (message.isEmpty || _resolvedDerivationPath == null) return;

    setState(() {
      _qrData = buildSignMessageQrPayload(
        derivationPath: _resolvedDerivationPath!,
        message: message,
      );
      _pageState = _InputPageState.qr;
    });
  }

  void _scanSignature() {
    showScannerDialog(
      context: context,
      onBackPressed: (context) {
        Navigator.of(context).pop();
      },
      decoder: GenericQrDecoder(
        onScan: (code) {
          Navigator.of(context, rootNavigator: true).pop();
          _onSignatureScanned(code);
        },
      ),
      child: SafeArea(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(
              left: EnvoySpacing.medium1,
              right: EnvoySpacing.medium1,
              bottom: EnvoySpacing.large2,
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _importSignatureFromFile,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const EnvoyIcon(
                    EnvoyIcons.file,
                    color: EnvoyColors.solidWhite,
                    size: EnvoyIconSize.small,
                  ),
                  const SizedBox(width: EnvoySpacing.xs),
                  Text(
                    S().signMessage_qrCamera_importFromFile,
                    style: EnvoyTypography.button.copyWith(
                      color: EnvoyColors.solidWhite,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _importSignatureFromFile() async {
    String? content;
    try {
      final file = await openFile();
      if (file == null) {
        // Cancelled — leave the camera running.
        return;
      }
      content = utf8.decode(await file.readAsBytes());
    } catch (e) {
      kPrint(e);
      content = null;
    }

    final signature = content == null ? null : _parseSignatureFromFile(content);

    if (!mounted) return;

    if (signature == null || signature.isEmpty) {
      // Surface the failure on top of the still-open camera.
      _showCantReadSignedMessageModal();
      return;
    }

    // Success — close the scanner, then continue to the result screen.
    Navigator.of(context, rootNavigator: true).pop();
    await _onSignatureScanned(signature);
  }

  /// Extracts the base64 signature from a signed-message file. Passport Core
  /// and Prime both export the RFC2440-style armored format (the markers
  /// differ slightly between devices):
  ///
  ///   -----BEGIN BITCOIN SIGNED MESSAGE-----
  ///   `message`
  ///   -----BEGIN [BITCOIN ]SIGNATURE-----
  ///   `address`
  ///   `signature`
  ///   -----END ...-----
  ///
  /// A file containing only a raw signature (e.g. a saved QR payload) is also
  /// accepted. Returns null when no signature can be found.
  String? _parseSignatureFromFile(String content) {
    final trimmed = content.trim();
    if (trimmed.isEmpty) return null;

    if (trimmed.toUpperCase().contains('SIGNED MESSAGE')) {
      final lines = trimmed.split('\n');

      // Locate the signature header separating the message from address+sig.
      int sigHeader = -1;
      for (int i = 0; i < lines.length; i++) {
        final upper = lines[i].toUpperCase();
        if (upper.contains('BEGIN') && upper.contains('SIGNATURE')) {
          sigHeader = i;
          break;
        }
      }
      if (sigHeader == -1) return null;

      // The first meaningful line after the header is the address, the next
      // is the signature. Skip blanks and stop at the closing marker.
      final fields = <String>[];
      for (int i = sigHeader + 1; i < lines.length && fields.length < 2; i++) {
        final line = lines[i].trim();
        if (line.isEmpty) continue;
        if (line.toUpperCase().startsWith('-----END')) break;
        fields.add(line);
      }
      if (fields.length < 2) return null;
      return fields[1];
    }

    // No armor block: treat a single whitespace-free token as a raw signature.
    if (!trimmed.contains(RegExp(r'\s'))) {
      return trimmed;
    }
    return null;
  }

  void _showCantReadSignedMessageModal() {
    showEnvoyPopUp(
      context,
      S().manual_setup_import_backup_fails_modal_subheading,
      S().component_continue,
      (ctx) {
        Navigator.of(ctx).pop();
      },
      title: S().send_qrReviewModalCantReadSignedMessage_header,
      typeOfMessage: PopUpState.warning,
      icon: EnvoyIcons.alert,
      dismissible: false,
      showCloseButton: false,
    );
  }

  Future<void> _onSignatureScanned(String signature) async {
    final address = _addressController.text.trim().replaceAll(' ', '');
    final message = _messageController.text.trim();
    final trimmedSignature = signature.trim();

    // Verify the imported signature. We always show the result screen and
    // surface the validity there instead of blocking with a toast.
    bool isValid = false;
    try {
      isValid = await EnvoySignMessage.verifyMessage(
        message: message,
        address: address,
        signature: trimmedSignature,
      );
    } catch (e, stack) {
      EnvoyReport().log("SignMessage", "$e", stackTrace: stack);
      isValid = false;
    }

    final signed = SignedMessage(
      message: message,
      address: address,
      signature: trimmedSignature,
    );

    final formatted =
        await EnvoySignMessage.formatSignedMessage(signed: signed);

    _navigateToResult(SignMessageResultData(
      address: address,
      signature: trimmedSignature,
      formattedResult: formatted,
      message: message,
      accountId: widget.account.id,
      isValid: isValid,
    ));
  }

  @override
  Widget build(BuildContext context) {
    switch (_pageState) {
      case _InputPageState.input:
        return _buildInputView();
      case _InputPageState.qr:
        return _buildQrView();
    }
  }

  Widget _buildInputView() {
    final isHot = widget.account.isHot;
    final canSign = _addressController.text.trim().isNotEmpty &&
        _messageController.text.trim().isNotEmpty &&
        _resolvedDerivationPath != null &&
        !_isResolvingAddress;

    return Padding(
      padding: const EdgeInsets.only(top: EnvoySpacing.medium2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: EnvoySpacing.medium1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AddressSearchEntry(
                    controller: _addressController,
                    icon: EnvoyIcons.list,
                    iconColor: EnvoyColors.accentPrimary,
                    onIconTap: () {
                      context.go(ROUTE_ACCOUNT_ADDRESSES,
                          extra: widget.account.id);
                    },
                    onChanged: (value) {
                      setState(() {});
                      _resolveAddress(value.trim());
                    },
                  ),

                  if (_addressWarning != null) ...[
                    const SizedBox(height: EnvoySpacing.small),
                    Center(
                      child: Text(
                        _addressWarning!,
                        style: EnvoyTypography.body.copyWith(
                          color: EnvoyColors.accentSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],

                  const SizedBox(height: EnvoySpacing.medium2),

                  // Message field
                  Center(
                    child: Text(
                      S().signMessage_main_messageHeader,
                      style: EnvoyTypography.subheading
                          .copyWith(
                            color: EnvoyColors.textPrimary,
                          )
                          .setWeight(FontWeight.w500),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: EnvoySpacing.small),
                  Container(
                    decoration: BoxDecoration(
                      color: EnvoyColors.surface3,
                      borderRadius: BorderRadius.circular(EnvoySpacing.medium1),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: EnvoySpacing.small),
                      child: TextField(
                          controller: _messageController,
                          maxLines: 10,
                          textInputAction: TextInputAction.done,
                          onChanged: (_) => setState(() {}),
                          style: EnvoyTypography.body,
                          cursorColor: EnvoyColors.accentPrimary,
                          decoration: InputDecoration(
                            hint: Text(
                              S().signMessage_main_enterPasteMessage,
                              style: EnvoyTypography.body.copyWith(
                                color: NewEnvoyColor.contentSecondary,
                              ),
                            ),
                            //,
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            focusedErrorBorder: InputBorder.none,
                          )),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Sign buttons
          if (isHot)
            Padding(
              padding: const EdgeInsets.only(
                  bottom: EnvoySpacing.large2,
                  left: EnvoySpacing.medium1,
                  right: EnvoySpacing.medium1),
              child: SizedBox(
                width: double.infinity,
                child: EnvoyButton(
                  S().receive_qr_signMessage,
                  enabled: canSign,
                  onTap: canSign && !_signing ? _signHot : null,
                  type: EnvoyButtonTypes.primary,
                ),
              ),
            ),
          if (!isHot)
            Padding(
              padding: const EdgeInsets.only(
                  bottom: EnvoySpacing.large2,
                  left: EnvoySpacing.medium1,
                  right: EnvoySpacing.medium1),
              child: SizedBox(
                width: double.infinity,
                child: EnvoyButton(
                  S().coincontrol_txDetail_cta1_passport,
                  onTap: canSign ? _signCold : null,
                  enabled: canSign,
                  type: EnvoyButtonTypes.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildQrView() {
    return Padding(
      padding: const EdgeInsets.only(top: EnvoySpacing.medium2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: EnvoySpacing.medium1,
              ),
              child: Column(
                children: [
                  QrTab(
                    title: S().signMessage_qr_header,
                    subtitle: S().signMessage_qr_subheader,
                    account: widget.account,
                    qr: EnvoyQR(data: _qrData!),
                  ),
                  const SizedBox(height: EnvoySpacing.medium2),
                  DialogCheckBox(
                    label: S().signMessage_qr_scannedSignedByPassport,
                    labelTextStyle: EnvoyTypography.body.copyWith(
                      color: EnvoyColors.textPrimary,
                    ),
                    isChecked: _scannedByPassport,
                    onChanged: (value) =>
                        setState(() => _scannedByPassport = value ?? false),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: EnvoySpacing.medium1,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    S().signMessage_qr_saveToFile,
                    onTap: () {
                      _saveSignedTextToFile(
                        text: _qrData!,
                        baseName: 'signing_request',
                      );
                    },
                    type: EnvoyButtonTypes.secondary,
                    leading: const EnvoyIcon(
                      EnvoyIcons.save,
                      color: EnvoyColors.textSecondary,
                      size: EnvoyIconSize.extraSmall,
                    ),
                  ),
                ),
                const SizedBox(height: EnvoySpacing.medium1),
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    S().signMessage_qr_importSignature,
                    enabled: _scannedByPassport,
                    onTap: _scannedByPassport ? _scanSignature : null,
                    type: EnvoyButtonTypes.primary,
                  ),
                ),
                const SizedBox(height: EnvoySpacing.large2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SignMessageResultCard extends ConsumerStatefulWidget {
  final SignMessageResultData data;

  const SignMessageResultCard({super.key, required this.data});

  @override
  ConsumerState<SignMessageResultCard> createState() =>
      _SignMessageResultCardState();
}

class _SignMessageResultCardState extends ConsumerState<SignMessageResultCard> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 10)).then((_) {
      ref.read(homeShellOptionsProvider.notifier).state = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _buildResultView(widget.data);
  }

  Widget _buildResultView(SignMessageResultData data) {
    return Padding(
      padding: const EdgeInsets.only(top: EnvoySpacing.medium2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: EnvoySpacing.medium1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Address in grey rounded container
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: EnvoySpacing.medium1,
                      vertical: EnvoySpacing.small,
                    ),
                    decoration: BoxDecoration(
                      color: EnvoyColors.surface3,
                      borderRadius: BorderRadius.circular(EnvoySpacing.medium2),
                    ),
                    child: Text(
                      data.address,
                      style: EnvoyTypography.body.copyWith(
                        color: NewEnvoyColor.contentSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: EnvoySpacing.medium2),

                  Text(
                    S().signMessage_main_messageHeader,
                    style:
                        EnvoyTypography.subheading.setWeight(FontWeight.w500),
                  ),
                  const SizedBox(height: EnvoySpacing.small),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: EnvoySpacing.medium1,
                      vertical: EnvoySpacing.medium1,
                    ),
                    decoration: BoxDecoration(
                      color: EnvoyColors.surface3,
                      borderRadius: BorderRadius.circular(EnvoySpacing.medium2),
                    ),
                    child: Text(
                      data.message,
                      style: EnvoyTypography.body.copyWith(
                        color: NewEnvoyColor.contentSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: EnvoySpacing.medium2),

                  Text(
                    S().signMessage_main_signatureHeader,
                    style:
                        EnvoyTypography.subheading.setWeight(FontWeight.w500),
                  ),
                  const SizedBox(height: EnvoySpacing.small),

                  // Signature in bordered container
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(EnvoySpacing.medium1),
                    decoration: BoxDecoration(
                      color: EnvoyColors.surface3,
                      borderRadius: BorderRadius.circular(EnvoySpacing.medium2),
                    ),
                    child: SelectableText(
                      data.signature,
                      style: EnvoyTypography.body.copyWith(
                        color: NewEnvoyColor.contentSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: EnvoySpacing.small),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      EnvoyIcon(
                        data.isValid ? EnvoyIcons.check : EnvoyIcons.close,
                        color: data.isValid
                            ? NewEnvoyColor.contentPositive
                            : NewEnvoyColor.contentNegative,
                        size: EnvoyIconSize.small,
                      ),
                      const SizedBox(width: EnvoySpacing.xs),
                      Text(
                        data.isValid
                            ? S().signMessage_mainSigned_signatureValid
                            : S().signMessage_mainSigned_signatureInvalid,
                        style: EnvoyTypography.body.copyWith(
                          color: data.isValid
                              ? NewEnvoyColor.contentPositive
                              : NewEnvoyColor.contentNegative,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: EnvoySpacing.small),

                  // Action buttons
                ],
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: EnvoySpacing.medium1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    "Show Signature as QR", // TODO: localize
                    onTap: () => context.push(
                      ROUTE_ACCOUNT_SIGN_MESSAGE_RESULT_QR,
                      extra: data,
                    ),
                    type: EnvoyButtonTypes.secondary,
                    leading: const EnvoyIcon(
                      EnvoyIcons.scan,
                      color: EnvoyColors.textSecondary,
                      size: EnvoyIconSize.extraSmall,
                    ),
                  ),
                ),
                const SizedBox(height: EnvoySpacing.medium1),
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    S().signMessage_mainSigned_copySignature,
                    onTap: () {
                      Clipboard.setData(
                        ClipboardData(text: data.signature),
                      );
                      EnvoyToast(
                        backgroundColor: Colors.lightBlue,
                        replaceExisting: true,
                        duration: const Duration(seconds: 1),
                        message: S().descriptor_toast_signatureCopied,
                        icon: const EnvoyIcon(
                          EnvoyIcons.info,
                          color: EnvoyColors.accentPrimary,
                        ),
                      ).show(context, rootNavigator: true);
                    },
                    type: EnvoyButtonTypes.secondary,
                    leading: const EnvoyIcon(
                      EnvoyIcons.copy,
                      color: EnvoyColors.textSecondary,
                      size: EnvoyIconSize.extraSmall,
                    ),
                  ),
                ),
                const SizedBox(height: EnvoySpacing.medium1),
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    S().signMessage_mainSigned_saveSignatureToFile,
                    onTap: () {
                      _saveSignedTextToFile(
                        text: data.formattedResult,
                        baseName: 'signed_message',
                      );
                    },
                    type: EnvoyButtonTypes.secondary,
                    leading: const EnvoyIcon(
                      EnvoyIcons.save,
                      color: EnvoyColors.textSecondary,
                      size: EnvoyIconSize.extraSmall,
                    ),
                  ),
                ),
                const SizedBox(height: EnvoySpacing.medium1),

                // Done button
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    S().component_done,
                    onTap: () => context.go(ROUTE_ACCOUNT_DETAIL),
                    type: EnvoyButtonTypes.primary,
                  ),
                ),
                const SizedBox(height: EnvoySpacing.large2),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class SignMessageQrCard extends ConsumerStatefulWidget {
  final SignMessageResultData data;

  const SignMessageQrCard({super.key, required this.data});

  @override
  ConsumerState<SignMessageQrCard> createState() => _SignMessageQrCardState();
}

class _SignMessageQrCardState extends ConsumerState<SignMessageQrCard> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 10)).then((_) {
      ref.read(homeShellOptionsProvider.notifier).state = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final account = NgAccountManager().getAccountById(data.accountId);
    return Padding(
      padding: const EdgeInsets.only(top: EnvoySpacing.medium2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: EnvoySpacing.medium1,
              ),
              child: Column(
                children: [
                  if (account != null)
                    QrTab(
                      title: S().signMessage_mainSignedQr_scanQr,
                      subtitle: S().signMessage_mainSignedQr_scanQrSubheader,
                      account: account,
                      qr: EnvoyQR(data: data.signature),
                    )
                  else
                    EnvoyQR(data: data.signature),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: EnvoySpacing.medium1,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: EnvoyButton(
                    S().component_back,
                    onTap: () => context.pop(),
                    type: EnvoyButtonTypes.primary,
                  ),
                ),
                const SizedBox(height: EnvoySpacing.large2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
