// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:envoy/business/connectivity_manager.dart';
import 'package:envoy/business/node_url.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/pop_up.dart';
import 'package:envoy/ui/components/select_dropdown.dart';
import 'package:envoy/ui/components/text_field.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/widgets/scanner/decoders/generic_qr_decoder.dart';
import 'package:envoy/ui/widgets/scanner/qr_scanner.dart';
import 'package:envoy/util/bug_report_helper.dart';
import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http_tor/http_tor.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:tor/tor.dart';

enum ElectrumServerEntryState { pending, valid, invalid }

/// Shows the invalid-certificate warning; true when the user connects anyway.
Future<bool> confirmInvalidCertificate(BuildContext context) async {
  final accepted = await showEnvoyPopUp(
    context,
    S().privacy_invalidCertificateModal_content,
    S().privacy_invalidCertificateModal_connectAnyway,
    (ctx) => Navigator.of(ctx).pop(true),
    title: S().privacy_invalidCertificateModal_header,
    secondaryButtonLabel: S().component_back,
    onSecondaryButtonTap: (ctx) => Navigator.of(ctx).pop(false),
    icon: EnvoyIcons.info,
    dismissible: false,
    showCloseButton: false,
  );
  return accepted == true;
}

String _connectedToElectrum(ServerFeatures features) =>
    "${S().privacy_node_connectedTo} ${features.serverVersion}";

typedef _ElectrumStatusKey = (String, int?, bool);

_ElectrumStatusKey _statusKey(String address, bool viaTor) => (
      address,
      viaTor ? Tor.instance.routeGeneration : null,
      Settings().validateDomain(address, viaTor: viaTor),
    );

final _electrumStatusProvider = Provider((_) => _ElectrumStatusCache());

class _CertificateConsentRequired implements Exception {
  const _CertificateConsentRequired();
}

class _CertificateExceptionAccepted implements Exception {
  const _CertificateExceptionAccepted();
}

class _ElectrumStatusCache {
  static const _freshness = Duration(seconds: 30);
  final _entries = <_ElectrumStatusKey,
      ({Future<ServerFeatures?> result, DateTime? expiresAt})>{};

  Future<ServerFeatures?> lookup(String address, bool viaTor) {
    final now = DateTime.now();
    _entries.removeWhere(
      (_, entry) => entry.expiresAt?.isBefore(now) ?? false,
    );
    final key = _statusKey(address, viaTor);
    final cached = _entries[key];
    if (cached != null) return cached.result;

    bool isCurrent() => viaTor == !Settings().onTorWhitelist(address);
    final result = _runElectrumProbe(
      address,
      viaTor: viaTor,
      isCurrent: isCurrent,
      confirmCertificate: () async => throw const _CertificateConsentRequired(),
    );
    _entries[key] = (result: result, expiresAt: null);
    void complete({bool requiresConsent = false}) {
      if (_entries[key]?.result != result) return;
      if (requiresConsent ||
          !isCurrent() ||
          key != _statusKey(address, viaTor)) {
        _entries.remove(key);
      } else {
        _entries[key] = (
          result: result,
          expiresAt: DateTime.now().add(_freshness),
        );
      }
    }

    unawaited(result.then<void>(
      (_) => complete(),
      onError: (Object error) =>
          complete(requiresConsent: error is _CertificateConsentRequired),
    ));
    return result;
  }

  void forget(String address, bool viaTor) {
    _entries.remove(_statusKey(address, viaTor));
  }

  void remember(String address, bool viaTor, ServerFeatures features) {
    assert(features.serverVersion != null && features.genesisHash != null);
    _entries[_statusKey(address, viaTor)] = (
      result: Future.value(features),
      expiresAt: DateTime.now().add(_freshness),
    );
  }
}

Future<ServerFeatures?> _readElectrumStatus(
  _ElectrumStatusCache cache,
  String address, {
  required bool viaTor,
  required bool Function() isCurrent,
  required Future<bool> Function() confirmCertificate,
}) async {
  try {
    return await cache.lookup(address, viaTor);
  } on _CertificateConsentRequired {
    if (!isCurrent()) return null;
    final features = await _runElectrumProbe(
      address,
      viaTor: viaTor,
      isCurrent: isCurrent,
      confirmCertificate: confirmCertificate,
    );
    if (features != null && isCurrent()) {
      cache.remember(address, viaTor, features);
    }
    return features;
  }
}

Future<
    ({
      ServerFeatures? features,
      bool acceptedCertificate,
      bool unreachable,
      bool viaTor,
    })> _checkCandidateElectrumServer(
  BuildContext context,
  String address, {
  required bool showCertificateWarning,
  required bool Function() isLatestSelection,
}) async {
  final viaTor = !Settings().onTorWhitelist(address);
  bool isCurrent() =>
      isLatestSelection() && viaTor == !Settings().onTorWhitelist(address);

  try {
    final features = await _probeElectrumServer(
      address,
      viaTor: viaTor,
      isCurrent: isCurrent,
      switching:
          address != parseNodeUrl(Settings().electrumAddress(Network.bitcoin)),
      confirmCertificate: () async =>
          showCertificateWarning && await confirmInvalidCertificate(context),
    );
    return (
      features: features,
      acceptedCertificate: false,
      unreachable: false,
      viaTor: viaTor,
    );
  } on _CertificateExceptionAccepted {
    return (
      features: null,
      acceptedCertificate: isCurrent(),
      unreachable: false,
      viaTor: viaTor,
    );
  } catch (_) {
    return (
      features: null,
      acceptedCertificate: false,
      unreachable: isCurrent(),
      viaTor: viaTor,
    );
  }
}

class _ElectrumNodeStatus extends StatelessWidget {
  const _ElectrumNodeStatus(
      {required this.loading, this.message, this.isError = false});

  final bool loading;
  final String? message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: EnvoySpacing.medium1,
        start: EnvoySpacing.medium1,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Semantics(
          label: message,
          liveRegion: message != null,
          excludeSemantics: true,
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 180),
            switchInCurve: const Cubic(0.23, 1, 0.32, 1),
            switchOutCurve: const Cubic(0.23, 1, 0.32, 1),
            layoutBuilder: (current, previous) => Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [...previous, if (current != null) current],
            ),
            child: Text(
              message ?? ' ',
              key: ValueKey((message, isError)),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: EnvoyTypography.info.copyWith(
                color: isError ? EnvoyColors.danger : EnvoyColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// A null result means the check was superseded or the certificate was declined.
Future<ServerFeatures?> _probeElectrumServer(
  String address, {
  required bool viaTor,
  required bool Function() isCurrent,
  required bool switching,
  required Future<bool> Function() confirmCertificate,
}) async {
  if (!switching) {
    return _runElectrumProbe(
      address,
      viaTor: viaTor,
      isCurrent: isCurrent,
      confirmCertificate: confirmCertificate,
    );
  }

  var timedOut = false;
  bool isLive() => !timedOut && isCurrent();
  try {
    return await Settings().duringElectrumNodeCheck(
      isLive,
      () => _runElectrumProbe(
        address,
        viaTor: viaTor,
        isCurrent: isLive,
        confirmCertificate: () async =>
            throw const _CertificateConsentRequired(),
      ).timeout(
        const Duration(seconds: 60),
        onTimeout: () {
          timedOut = true;
          throw TimeoutException('Electrum node switch timed out');
        },
      ),
    );
  } on _CertificateConsentRequired {
    // Consent happens after the bounded network check releases the sync pause.
    if (isCurrent() && await confirmCertificate() && isCurrent()) {
      throw const _CertificateExceptionAccepted();
    }
    return null;
  }
}

Future<ServerFeatures?> _runElectrumProbe(
  String address, {
  required bool viaTor,
  required bool Function() isCurrent,
  required Future<bool> Function() confirmCertificate,
}) async {
  if (!isCurrent()) return null;

  final tor = Tor.instance;
  final settings = Settings();
  var validateDomain = settings.validateDomain(address, viaTor: viaTor);
  var acceptedException = false;

  const maxRetries = 3;
  for (var attempt = 0; attempt <= maxRetries && isCurrent(); attempt++) {
    if (viaTor && !tor.bootstrapped) {
      await HttpTor().waitUntilTorReady(const Duration(seconds: 30));
      if (!isCurrent()) return null;
      if (!tor.bootstrapped) throw StateError('Tor is unavailable');
    }

    final routeGeneration = tor.routeGeneration;
    final proxy = viaTor ? "127.0.0.1:${tor.port}" : null;
    ServerFeatures? features;
    try {
      features = await getServerFeatures(
        server: address,
        proxy: proxy,
        validateDomain: validateDomain,
      );
    } catch (_) {
      if (attempt == maxRetries) rethrow;
    }

    if (!isCurrent()) return null;
    if (viaTor && routeGeneration != tor.routeGeneration) {
      features = null;
    }

    if (features != null &&
        features.serverVersion != null &&
        features.genesisHash != null) {
      if (acceptedException) {
        assert(!validateDomain);
        settings.addSkipCertValidation(address);
      }
      return features;
    }

    if (validateDomain && features?.certError == true) {
      if (!await confirmCertificate() || !isCurrent()) return null;
      acceptedException = true;
      validateDomain = false;
      attempt = -1;
      continue;
    }

    if (attempt == maxRetries) {
      throw StateError('Could not reach Electrum server');
    }
    await Future.delayed(const Duration(seconds: 1));
  }
  return null;
}

class ElectrumNodeSelector extends ConsumerStatefulWidget {
  const ElectrumNodeSelector({super.key, this.advanced = false});

  final bool advanced;

  @override
  ConsumerState<ElectrumNodeSelector> createState() =>
      _ElectrumNodeSelectorState();
}

class _ElectrumNodeSelectorState extends ConsumerState<ElectrumNodeSelector> {
  final _nodeDropdownKey = GlobalKey<EnvoyDropdownState>();
  final _personalNodeFieldKey = GlobalKey();
  bool _showPersonalNodeTextField = getInitialElectrumDropdownIndex() == 1;
  bool _checkingPublicNode = false;
  String? _failedNodeLabel;
  bool _checkingActiveNode = false;
  String? _connectingNodeLabel;
  bool _usingPersonalNode = getInitialElectrumDropdownIndex() == 1;
  var _activeNodeStatus = const _ElectrumNodeStatus(loading: false);
  int _activeProbeId = 0;
  late String _observedEndpoint;

  String get _activeEndpoint =>
      parseNodeUrl(Settings().electrumAddress(Network.bitcoin));

  @override
  void initState() {
    super.initState();
    _observedEndpoint = _activeEndpoint;
    Settings().addListener(_onEndpointChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkActiveNode();
    });
  }

  @override
  void dispose() {
    Settings().removeListener(_onEndpointChanged);
    super.dispose();
  }

  void _onEndpointChanged() {
    final endpoint = _activeEndpoint;
    if (endpoint == _observedEndpoint) return;
    _observedEndpoint = endpoint;
    if (Settings().usingDefaultElectrumServer) {
      scheduleMicrotask(() {
        if (mounted && Settings().usingDefaultElectrumServer) {
          _checkActiveNode();
        }
      });
    }
  }

  Future<void> _checkActiveNode() async {
    if (_showPersonalNodeTextField || _checkingPublicNode) return;

    final settings = Settings();
    final address = _activeEndpoint;
    _observedEndpoint = address;
    final preset = PublicServer.fromAddress(address);
    final viaTor = !settings.onTorWhitelist(address);
    final probeId = ++_activeProbeId;
    bool isCurrent() =>
        mounted && probeId == _activeProbeId && address == _activeEndpoint;

    setState(() {
      _checkingActiveNode = true;
      _failedNodeLabel = null;
      _connectingNodeLabel =
          preset?.label ?? S().privacy_node_nodeType_foundation;
    });
    ServerFeatures? features;
    try {
      features = await _readElectrumStatus(
        ref.read(_electrumStatusProvider),
        address,
        viaTor: viaTor,
        isCurrent: isCurrent,
        confirmCertificate: () async =>
            preset != null && await confirmInvalidCertificate(context),
      );
    } catch (_) {
      // The active status below reports the failed probe inline.
    }

    if (!isCurrent()) return;
    setState(() {
      _checkingActiveNode = false;
      _activeNodeStatus = _ElectrumNodeStatus(
        loading: false,
        message: features == null
            ? S().privacy_node_connection_couldNotReach
            : _connectedToElectrum(features),
        isError: features == null,
      );
    });
  }

  void _restoreNodeSelection() {
    _nodeDropdownKey.currentState?.setSelectedIndex(
      _usingPersonalNode ? 1 : getInitialElectrumDropdownIndex(),
    );
    _showPersonalNodeTextField = _usingPersonalNode;
  }

  void _stopNodeCheck() {
    _activeProbeId++;
    setState(() {
      _checkingActiveNode = false;
      _checkingPublicNode = false;
      _failedNodeLabel = null;
      _restoreNodeSelection();
    });
  }

  Future<void> _handleDropdownChange(EnvoyDropdownOption newOption) async {
    if (newOption.value == "break") return;

    final probeId = ++_activeProbeId;
    bool isLatestSelection() => mounted && probeId == _activeProbeId;
    final settings = Settings();
    final server = PublicServer.fromAddress(newOption.value);
    final isFoundation = newOption.value == "foundation";
    setState(() {
      _checkingActiveNode = false;
      _checkingPublicNode = newOption.value != "personalNode";
      _connectingNodeLabel = newOption.label;
      _failedNodeLabel = null;
      _showPersonalNodeTextField = newOption.value == "personalNode";
    });

    if (_showPersonalNodeTextField) return;

    final address = server?.address ??
        parseNodeUrl(settings.usingTor
            ? Settings.currentDefaultTorServer
            : Settings.currentDefaultServer);
    assert(isFoundation || server != null);
    final result = await _checkCandidateElectrumServer(
      context,
      address,
      showCertificateWarning: server != null,
      isLatestSelection: isLatestSelection,
    );
    if (!isLatestSelection()) return;

    final features = result.features;
    setState(() {
      _checkingPublicNode = false;
      if (features == null && !result.acceptedCertificate) {
        _failedNodeLabel = result.unreachable ? newOption.label : null;
        _restoreNodeSelection();
      } else {
        _usingPersonalNode = false;
        if (features != null) {
          _activeNodeStatus = _ElectrumNodeStatus(
            loading: false,
            message: _connectedToElectrum(features),
          );
        }
      }
    });

    if (features == null && !result.acceptedCertificate) return;
    final cache = ref.read(_electrumStatusProvider);
    if (result.acceptedCertificate) {
      settings.addSkipCertValidation(address);
      cache.forget(address, result.viaTor);
    } else if (features != null) {
      cache.remember(address, result.viaTor, features);
    }
    if (widget.advanced) settings.nodeChangedInAdvanced = true;
    if (isFoundation) {
      _observedEndpoint = address;
      settings.useDefaultElectrumServer(true, rotateServer: false);
    } else {
      settings.setCustomElectrumAddress(address);
      if (!widget.advanced) {
        settings.useDefaultElectrumServer(false, rotateServer: false);
      }
    }
    if (result.acceptedCertificate) unawaited(_checkActiveNode());
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(torEnabledProvider, (_, __) {
      scheduleMicrotask(() {
        if (!mounted) return;
        setState(() => _failedNodeLabel = null);
        _checkActiveNode();
      });
    });

    final failedNodeLabel = _failedNodeLabel;

    Widget nodeControls(
      _ElectrumNodeStatus status, {
      Widget? field,
      VoidCallback? stopPersonalCheck,
    }) {
      final loading =
          _checkingPublicNode || _checkingActiveNode || status.loading;
      final dropdown = EnvoyDropdown(
        key: _nodeDropdownKey,
        openAbove: widget.advanced,
        isLoading: loading,
        initialIndex: getInitialElectrumDropdownIndex(),
        options: [
          EnvoyDropdownOption(
            label: S().privacy_node_nodeType_foundation,
            value: "foundation",
          ),
          EnvoyDropdownOption(
            label: S().privacy_node_nodeType_personal,
            value: "personalNode",
          ),
          EnvoyDropdownOption(
            label: S().privacy_node_nodeType_publicServers,
            value: "break",
            type: EnvoyDropdownOptionType.sectionBreak,
          ),
          for (final server in PublicServer.values)
            EnvoyDropdownOption(
              label: server.label,
              value: server.address,
            ),
        ],
        onOptionChanged: (selectedOption) {
          if (selectedOption != null) {
            _handleDropdownChange(selectedOption);
          }
        },
      );
      final nodeDropdown = Material(color: Colors.transparent, child: dropdown);
      return Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) => Row(
              children: [
                Expanded(child: nodeDropdown),
                _ElectrumStopSlot(
                  width: constraints.maxWidth * 0.2,
                  onStop: loading
                      ? (status.loading ? stopPersonalCheck : _stopNodeCheck)
                      : null,
                ),
              ],
            ),
          ),
          AnimatedSize(
            key: _personalNodeFieldKey,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 180),
            curve: const Cubic(0.23, 1, 0.32, 1),
            alignment: Alignment.topCenter,
            child: field == null
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(top: EnvoySpacing.medium1),
                    child: field,
                  ),
          ),
          if (loading)
            _ElectrumNodeStatus(
              loading: true,
              message: status.loading
                  ? status.message
                  : 'Connecting to $_connectingNodeLabel',
            )
          else if (failedNodeLabel == null)
            status
          else
            _ElectrumNodeStatus(
              loading: false,
              message:
                  '$failedNodeLabel · ${S().privacy_node_connection_couldNotReach}',
              isError: true,
            ),
        ],
      );
    }

    if (!_showPersonalNodeTextField && !_usingPersonalNode) {
      return nodeControls(_activeNodeStatus);
    }

    return _ElectrumServerEntry(
      Settings().getPersonalElectrumAddress,
      (address) {
        _usingPersonalNode = true;
        if (widget.advanced) Settings().nodeChangedInAdvanced = true;
        Settings().setPersonalElectrumAddress(address);
      },
      (field, status, stopPersonalCheck) {
        if (!_showPersonalNodeTextField) {
          return nodeControls(_activeNodeStatus);
        }
        return nodeControls(
          status,
          field: field,
          stopPersonalCheck: () {
            stopPersonalCheck();
            _stopNodeCheck();
          },
        );
      },
      onAddressEdited: () {
        if (_failedNodeLabel != null) {
          setState(() => _failedNodeLabel = null);
        }
      },
      isSelected: () =>
          mounted && _showPersonalNodeTextField && !_checkingPublicNode,
    );
  }
}

class _ElectrumStopSlot extends StatefulWidget {
  const _ElectrumStopSlot({required this.width, required this.onStop});

  final double width;
  final VoidCallback? onStop;

  @override
  State<_ElectrumStopSlot> createState() => _ElectrumStopSlotState();
}

class _ElectrumStopSlotState extends State<_ElectrumStopSlot>
    with SingleTickerProviderStateMixin {
  late final _motion = AnimationController.unbounded(vsync: this);
  bool? _reduceMotion;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion != reduceMotion) {
      _reduceMotion = reduceMotion;
      _animate();
    }
  }

  @override
  void didUpdateWidget(covariant _ElectrumStopSlot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((widget.onStop == null) != (oldWidget.onStop == null)) {
      _animate();
    }
  }

  void _animate() {
    final target = widget.onStop == null ? 0.0 : 1.0;
    if (_reduceMotion == true) {
      _motion.value = target;
      return;
    }
    if (!_motion.isAnimating && _motion.value == target) return;
    _motion.animateWith(
      SpringSimulation(
        const SpringDescription(mass: 1, stiffness: 400, damping: 40),
        _motion.value,
        target,
        _motion.velocity,
        tolerance: const Tolerance(distance: 0.005, velocity: 0.1),
        snapToEnd: true,
      ),
    );
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onStop = widget.onStop;
    return AnimatedBuilder(
      animation: _motion,
      builder: (context, child) {
        final progress = _motion.value.clamp(0.0, 1.0);
        if (progress == 0) return const SizedBox.shrink();
        return SizedBox(
          width: widget.width * progress,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Opacity(
                opacity: progress,
                child: Transform.scale(
                  scale: 0.85 + 0.15 * progress,
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
      child: Semantics(
        label: S().component_cancel,
        button: true,
        hidden: onStop == null,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onStop,
            child: const SizedBox.square(
              dimension: 44,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.square(
                    dimension: 26.4,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: EnvoyColors.textPrimary,
                    ),
                  ),
                  Icon(Icons.stop, size: 15.4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ElectrumServerEntry extends ConsumerStatefulWidget {
  final Function(String) setter;
  final String Function() getter;

  final Widget Function(
    Widget field,
    _ElectrumNodeStatus status,
    VoidCallback stopCheck,
  ) builder;

  final bool Function() isSelected;
  final VoidCallback onAddressEdited;

  const _ElectrumServerEntry(
    this.getter,
    this.setter,
    this.builder, {
    required this.isSelected,
    required this.onAddressEdited,
  });

  @override
  ConsumerState<_ElectrumServerEntry> createState() =>
      _ElectrumServerEntryState();
}

class _ElectrumServerEntryState extends ConsumerState<_ElectrumServerEntry> {
  var _state = ElectrumServerEntryState.valid;
  final TextEditingController _controller = TextEditingController();
  String? _textBelow;
  String? _connectedMessage;
  Timer? _typingTimer;
  bool get _isError => _state == ElectrumServerEntryState.invalid;
  int _electrumProbeId = 0;
  StreamSubscription<ConnectivityManagerEvent>? _connectivitySub;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.getter();

    if (_controller.text.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _onAddressChanged(_controller.text);
      });
    }

    // Listen for connectivity recovery so we clear stale error state
    _connectivitySub = ConnectivityManager().events.stream.listen((event) {
      if (event != ConnectivityManagerEvent.electrumReachable ||
          !mounted ||
          !_isError ||
          !widget.isSelected()) {
        return;
      }

      final address = parseNodeUrl(_controller.text);
      if (address.isNotEmpty &&
          address == parseNodeUrl(widget.getter()) &&
          address ==
              parseNodeUrl(Settings().electrumAddress(Network.bitcoin))) {
        _onAddressChanged(address);
      }
    });
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _connectivitySub?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _stopCheck() {
    _typingTimer?.cancel();
    _electrumProbeId++;
    setState(() {
      _controller.text = widget.getter();
      _state = ElectrumServerEntryState.valid;
      _textBelow = _connectedMessage;
    });
  }

  void onChange(String address) {
    widget.onAddressEdited();
    _electrumProbeId++;
    setState(() {
      _state = ElectrumServerEntryState.valid;
      _textBelow = null;
    });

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
    ref.listen(torEnabledProvider, (_, __) {
      scheduleMicrotask(() {
        if (mounted && _controller.text.isNotEmpty) {
          _onAddressChanged(_controller.text);
        }
      });
    });
    return widget.builder(
      EnvoyTextField(
        controller: _controller,
        readOnly: _state == ElectrumServerEntryState.pending,
        onEditingComplete: () {
          FocusScope.of(context).unfocus();
          onChange(_controller.text);
        },
        defaultText: S().privacy_node_nodeAddress,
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
                if (!mounted || _state == ElectrumServerEntryState.pending) {
                  return result;
                }
                final parsedUrl = parseNodeUrl(result);
                widget.onAddressEdited();
                _controller.text = parsedUrl;
                _onAddressChanged(parsedUrl);
                return parsedUrl;
              },
            ),
          );
        },
        infoContent: [
          S().privacy_node_configure.trim(),
          if (isPrivateAddress(_controller.text) &&
              ConnectivityManager().torEnabled)
            S().privacy_node_connection_localAddress_warning,
        ].join('\n'),
      ),
      _ElectrumNodeStatus(
        loading: _state == ElectrumServerEntryState.pending,
        message: _textBelow,
        isError: _isError,
      ),
      _stopCheck,
    );
  }

  void _onAddressChanged(String address) {
    if (!widget.isSelected()) return;
    _typingTimer?.cancel();
    _electrumProbeId++;

    final parsedAddress = parseNodeUrl(address);
    final uri = Uri.tryParse(
      parsedAddress.contains('://') ? parsedAddress : 'tcp://$parsedAddress',
    );
    final host = uri?.host;
    setState(() {
      _state = ElectrumServerEntryState.pending;
      final label = host == null || host.isEmpty
          ? S().privacy_node_nodeType_personal
          : host;
      _textBelow = 'Connecting to $label';
    });

    if (address.startsWith('http')) {
      _checkEsploraServer(address);
    } else {
      _checkElectrumServer(parseNodeUrl(address));
    }
  }

  Future<void> _checkElectrumServer(String address) async {
    final viaTor = !Settings().onTorWhitelist(address);
    final probeId = _electrumProbeId;
    bool isCurrent() =>
        mounted &&
        widget.isSelected() &&
        probeId == _electrumProbeId &&
        parseNodeUrl(_controller.text) == address;

    try {
      final cache = ref.read(_electrumStatusProvider);
      final switching =
          address != parseNodeUrl(Settings().electrumAddress(Network.bitcoin));
      Future<bool> confirmCertificate() => confirmInvalidCertificate(context);
      final features = switching
          ? await _probeElectrumServer(
              address,
              viaTor: viaTor,
              isCurrent: isCurrent,
              switching: true,
              confirmCertificate: confirmCertificate,
            )
          : await _readElectrumStatus(
              cache,
              address,
              viaTor: viaTor,
              isCurrent: isCurrent,
              confirmCertificate: confirmCertificate,
            );
      if (!isCurrent()) return;
      if (features != null) {
        if (switching) cache.remember(address, viaTor, features);
        widget.setter(address);
        if (switching) ConnectivityManager().electrumSuccess(viaTor: viaTor);
        _handleFeaturesSuccess(features);
        return;
      }
      _handleElectrumFailure("Certificate validation failed.");
    } on _CertificateExceptionAccepted {
      if (!isCurrent()) return;
      Settings().addSkipCertValidation(address);
      ref.read(_electrumStatusProvider).forget(address, viaTor);
      widget.setter(address);
      unawaited(_checkElectrumServer(address));
    } catch (error) {
      if (!isCurrent()) return;
      _handleElectrumFailure(
        error is InvalidPort
            ? "Invalid port."
            : S().privacy_node_connection_couldNotReach,
      );
    }
  }

  void _reportFailureForActiveNode() {
    final activeAddress = Settings().electrumAddress(Network.bitcoin);
    if (parseNodeUrl(activeAddress) == parseNodeUrl(_controller.text)) {
      ConnectivityManager().electrumFailure();
    }
  }

  void _handleElectrumFailure(String message) {
    setState(() {
      _state = ElectrumServerEntryState.invalid;
      _textBelow = message;
    });
  }

  void _handleFeaturesSuccess(ServerFeatures features) {
    if (mounted) {
      setState(() {
        _state = ElectrumServerEntryState.valid;
        _connectedMessage = _connectedToElectrum(features);
        _textBelow = _connectedMessage;
      });
    }
  }

  Future<void> _checkEsploraServer(String address) async {
    final probeId = _electrumProbeId;
    bool isCurrent() =>
        mounted && widget.isSelected() && probeId == _electrumProbeId;

    try {
      final viaTor = Tor.instance.enabled;
      final response = await HttpTor().get(('$address/blocks/tip/height'));
      if (!isCurrent()) return;
      if (response.statusCode == 200) {
        final responseBody = response.body;
        final blockHeight = int.tryParse(responseBody);

        if (blockHeight != null) {
          widget.setter(address);
          ConnectivityManager().electrumSuccess(viaTor: viaTor);
          if (mounted) {
            setState(() {
              _state = ElectrumServerEntryState.valid;
              _connectedMessage =
                  "${S().privacy_node_configure_connectedToEsplora} (${S().privacy_node_configure_blockHeight} $blockHeight)";
              _textBelow = _connectedMessage;
            });
          }
        } else {
          throw Exception('Invalid block height format');
        }
      } else {
        throw Exception('Failed to connect to Esplora server');
      }
    } catch (e) {
      if (!isCurrent()) return;
      _reportFailureForActiveNode();
      EnvoyReport().log("EsploraServer", e.toString());
      if (mounted) {
        setState(() {
          _state = ElectrumServerEntryState.invalid;
          _textBelow = "Could not connect to Esplora server.";
        });
      }
    }
  }
}
