// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:envoy/business/connectivity_manager.dart';
import 'package:envoy/business/node_url.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/components/text_field.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/widgets/scanner/decoders/generic_qr_decoder.dart';
import 'package:envoy/ui/widgets/scanner/qr_scanner.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http_tor/http_tor.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:tor/tor.dart';

enum ElectrumServerEntryState { pending, valid, invalid }

/// Shows the invalid-certificate warning; true when the user connects anyway.
Future<bool> confirmInvalidCertificate(BuildContext context) {
  final completer = Completer<bool>();
  showEnvoyPopUp(
    context,
    S().privacy_invalidCertificateModal_content,
    S().privacy_invalidCertificateModal_connectAnyway,
    (ctx) {
      Navigator.of(ctx).pop();
      completer.complete(true);
    },
    title: S().privacy_invalidCertificateModal_header,
    secondaryButtonLabel: S().component_back,
    onSecondaryButtonTap: (ctx) {
      Navigator.of(ctx).pop();
      completer.complete(false);
    },
    icon: EnvoyIcons.info,
    dismissible: false,
    showCloseButton: false,
  );
  return completer.future;
}

/// Warns before switching to a public server with a self-signed certificate
/// and saves the exception once the user accepts; false when they go back.
Future<bool> confirmPublicServerCertificate(
  BuildContext context,
  PublicServer server,
) async {
  if (!server.selfSignedCertificate ||
      Settings().hasCertificateException(server.address)) {
    return true;
  }

  if (!await confirmInvalidCertificate(context)) {
    return false;
  }

  Settings().addSkipCertValidation(server.address);
  return true;
}

class ElectrumServerEntry extends ConsumerStatefulWidget {
  final Function(String) setter;
  final String Function() getter;

  const ElectrumServerEntry(this.getter, this.setter, {super.key});

  @override
  ConsumerState<ElectrumServerEntry> createState() =>
      _ElectrumServerEntryState();
}

class _ElectrumServerEntryState extends ConsumerState<ElectrumServerEntry> {
  var _state = ElectrumServerEntryState.valid;
  final TextEditingController _controller = TextEditingController();
  String _textBelow = S().privacy_node_configure;
  Timer? _typingTimer;
  bool _isError = false;
  bool _torEnabled = false;
  StreamSubscription<ConnectivityManagerEvent>? _connectivitySub;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.getter();

    if (_controller.text.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _onAddressChanged(_controller.text);
      });
    }

    Future.delayed(Duration.zero).then((value) {
      _updateTorEnabledStatus();
    });

    // Listen for connectivity recovery so we clear stale error state
    _connectivitySub = ConnectivityManager().events.stream.listen((event) {
      if (event == ConnectivityManagerEvent.electrumReachable &&
          _isError &&
          _controller.text.isNotEmpty &&
          mounted) {
        // Connection recovered via sync - re-validate the node
        _onAddressChanged(_controller.text);
      }
    });
  }

  void _updateTorEnabledStatus() {
    final newTorEnabled = ref.watch(torEnabledProvider);
    if (_torEnabled != newTorEnabled && _controller.text.isNotEmpty) {
      _torEnabled = newTorEnabled;
      _onAddressChanged(_controller.text);
    }
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _connectivitySub?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(ElectrumServerEntry oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.getter() != _controller.text) {
      setState(() {
        _controller.text = widget.getter();
        _onAddressChanged(_controller.text);
      });
    }

    _updateTorEnabledStatus();
  }

  void onChange(String address) {
    widget.setter(address);

    if (address.isEmpty) {
      _state = ElectrumServerEntryState.valid;
      _isError = false;
      _textBelow = S().privacy_node_configure;
    }

    if (_typingTimer != null) {
      _typingTimer!.cancel();
    }
    _typingTimer = Timer(const Duration(seconds: 2), () {
      if (address.isNotEmpty) {
        _onAddressChanged(parseNodeUrl(address));
        _controller.text = normalizeProtocol(parseNodeUrl(address));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(EnvoySpacing.medium1),
          ),
          child: EnvoyTextField(
            controller: _controller,
            onEditingComplete: () {
              FocusScope.of(context).unfocus();
              onChange(_controller.text);
            },
            isLoading: _state == ElectrumServerEntryState.pending,
            defaultText: S().privacy_node_nodeAddress,
            informationalText: _state == ElectrumServerEntryState.valid
                ? _textBelow
                : S().privacy_node_configure,
            errorText: _textBelow,
            additionalButtons: true,
            onChanged: (address) {
              onChange(address);
            },
            isError: _isError,
            onQrScan: () {
              showScannerDialog(
                context: context,
                onBackPressed: (context) {
                  Navigator.pop(context);
                },
                decoder: GenericQrDecoder(
                  onScan: (result) {
                    if (context.mounted) {
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                    var parsedUrl = parseNodeUrl(result);
                    _controller.text = parsedUrl;
                    _onAddressChanged(parsedUrl);
                    return parsedUrl;
                  },
                ),
              );
            },
            infoContent: (isPrivateAddress(_controller.text) &&
                    ConnectivityManager().torEnabled)
                ? S().privacy_node_connection_localAddress_warning
                : null,
          ),
        ),
      ],
    );
  }

  void _onAddressChanged(String address) {
    widget.setter(address);

    setState(() {
      _state = ElectrumServerEntryState.pending;
    });

    if (address.startsWith('http')) {
      _checkEsploraServer(address);
    } else {
      _checkElectrumServer(address);
    }
  }

  void _checkElectrumServer(String address) async {
    bool useTor = !Settings().onTorWhitelist(address);
    Tor tor = Tor.instance;

    if (useTor && !tor.bootstrapped) {
      try {
        await tor.isReady();
      } catch (_) {
        if (mounted) {
          setState(() {
            _state = ElectrumServerEntryState.invalid;
            _isError = true;
            _textBelow = "Tor network not accessible."; // TODO: Figma
          });
        }
        ConnectivityManager().electrumFailure();

        return;
      }
    }

    _tryGetServerFeatures(address, useTor);
  }

  void _tryGetServerFeatures(String address, bool useTor) async {
    final proxy = useTor ? "127.0.0.1:${Tor.instance.port}" : null;

    var validateDomain = Settings().validateDomain(
      address,
      viaTor: useTor,
    );

    const maxRetries = 3;
    int attempt = 0;
    while (attempt <= maxRetries) {
      try {
        final features = await getServerFeatures(
          server: address,
          proxy: proxy,
          validateDomain: validateDomain,
        );

        final isValid =
            features.serverVersion != null && features.genesisHash != null;
        if (isValid) {
          _handleFeaturesSuccess(features, viaTor: useTor);
          return;
        } else if (validateDomain && features.certError) {
          final proceed = await _showCertErrorDialog();
          if (!proceed) {
            ConnectivityManager().electrumFailure();
            if (mounted) {
              setState(() {
                _state = ElectrumServerEntryState.invalid;
                _isError = true;
                _textBelow =
                    "Certificate validation failed."; // TODO: add localazy
              });
            }
            return;
          }

          Settings().addSkipCertValidation(address);
          validateDomain = false;
          attempt = 0;
          continue;
        } else if (attempt == maxRetries) {
          ConnectivityManager().electrumFailure();
          if (mounted) {
            setState(() {
              _state = ElectrumServerEntryState.invalid;
              _isError = true;
              _textBelow = S().privacy_node_connection_couldNotReach;
            });
          }
          return;
        }
      } catch (e) {
        if (attempt == maxRetries) {
          ConnectivityManager().electrumFailure();
          if (mounted) {
            setState(() {
              _state = ElectrumServerEntryState.invalid;
              _isError = true;
              _textBelow = e is InvalidPort
                  ? "Invalid port."
                  : S().privacy_node_connection_couldNotReach;
            });
          }
          return;
        }
      }

      attempt++;
      if (attempt <= maxRetries) {
        await Future.delayed(const Duration(seconds: 1));
      }
    }
  }

  void _handleFeaturesSuccess(ServerFeatures features, {required bool viaTor}) {
    ConnectivityManager().electrumSuccess(viaTor: viaTor);
    if (mounted) {
      setState(() {
        _state = ElectrumServerEntryState.valid;
        _isError = false;
        _textBelow =
            "${S().privacy_node_connectedTo} ${features.serverVersion}";
      });
    }
  }

  Future<bool> _showCertErrorDialog() async {
    if (!mounted) return false;
    return confirmInvalidCertificate(context);
  }

  Future<void> _checkEsploraServer(String address) async {
    try {
      final viaTor = Tor.instance.enabled;
      final response = await HttpTor().get(('$address/blocks/tip/height'));
      if (response.statusCode == 200) {
        final responseBody = response.body;
        final blockHeight = int.tryParse(responseBody);

        if (blockHeight != null) {
          ConnectivityManager().electrumSuccess(viaTor: viaTor);
          if (mounted) {
            setState(() {
              _state = ElectrumServerEntryState.valid;
              _isError = false;
              _textBelow =
                  "${S().privacy_node_configure_connectedToEsplora} (${S().privacy_node_configure_blockHeight} $blockHeight)";
            });
          }
        } else {
          throw Exception('Invalid block height format');
        }
      } else {
        throw Exception('Failed to connect to Esplora server');
      }
    } catch (e) {
      ConnectivityManager().electrumFailure();
      EnvoyReport().log("EsploraServer", e.toString());
      if (mounted) {
        setState(() {
          _state = ElectrumServerEntryState.invalid;
          _isError = true;
          _textBelow = "Could not connect to Esplora server.";
        });
      }
    }
  }
}
