// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/business/connectivity_manager.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/util/console.dart';
import 'package:flutter/material.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/components/settings_header.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/components/big_tab.dart';
import 'package:envoy/ui/onboard/onboarding_page.dart';
import 'package:envoy/ui/components/select_dropdown.dart';
import 'package:envoy/ui/components/toggle.dart';
import 'package:envoy/business/settings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';
import 'package:envoy/business/local_storage.dart';
import 'package:envoy/ui/fading_edge_scroll_view.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:envoy/ui/home/settings/electrum_server_entry.dart';
import 'package:envoy/ui/home/settings/block_explorer_entry.dart';
import 'package:envoy/ui/routes/home_router.dart';
import 'package:envoy/ui/routes/route_state.dart';
import 'package:envoy/ui/state/home_page_state.dart';
import 'dart:io';

//ignore: must_be_immutable
class PrivacyCard extends ConsumerStatefulWidget {
  const PrivacyCard({super.key});

  @override
  ConsumerState<PrivacyCard> createState() => PrivacyCardState();
}

class PrivacyCardState extends ConsumerState<PrivacyCard> {
  bool _showPersonalNodeTextField = getInitialElectrumDropdownIndex() == 1;
  bool _showPersonalExplorerTextField = !Settings().usingDefaultBlockExplorer;
  bool _betterPerformance = !Settings().torEnabled();
  final _nodeDropdownKey = GlobalKey<EnvoyDropdownState>();

  bool? _useLocalAuth = false;
  final ScrollController _scrollController = ScrollController();
  final LocalAuthentication _auth = LocalAuthentication();
  final FocusNode _keyboardSink = FocusNode(
    skipTraversal: true,
    debugLabel: 'PrivacyCard.keyboardSink',
  );

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Load local auth setting
      bool? useLocalAuthValue = LocalStorage().prefs.getBool("useLocalAuth");
      if (useLocalAuthValue != null) {
        setState(() {
          _useLocalAuth = useLocalAuthValue;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _keyboardSink.dispose();
    super.dispose();
  }

  void _dismissKeyboard() {
    // Move focus to a non-text-input node in the same FocusScope. This both
    // closes the IME and replaces the scope's "most recently focused child"
    // so that ModalRoute focus restoration (e.g. dialog pop on the Backups
    // backdrop) does not re-focus the text field and re-open the keyboard.
    if (_keyboardSink.context != null) {
      _keyboardSink.requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  Future<void> _handleDropdownChange(EnvoyDropdownOption newOption) async {
    if (newOption.value == "break") {
      return;
    }
    if (newOption.value == "bitaroo" &&
        !await confirmPublicServerCertificate(context, PublicServer.bitaroo)) {
      // Back: show the server that is still in use.
      final index = getInitialElectrumDropdownIndex();
      _nodeDropdownKey.currentState?.setSelectedIndex(index);
      if (mounted) {
        setState(() => _showPersonalNodeTextField = index == 1);
      }
      return;
    }
    if (mounted) {
      setState(() {
        _showPersonalNodeTextField = newOption.value == "personalNode";
      });
    }

    if (newOption.value == "foundation") {
      Settings().useDefaultElectrumServer(true);
      return;
    }
    if (newOption.value == "personalNode") {
      Settings().useDefaultElectrumServer(false);

      final personalNode = Settings().getPersonalElectrumAddress();

      if (personalNode.isNotEmpty) {
        Settings().setCustomElectrumAddress(personalNode);
      }
      return;
    }
    if (newOption.value == "blockStream") {
      Settings().setCustomElectrumAddress(PublicServer.blockstream.address);
      Settings().useDefaultElectrumServer(false);
      return;
    }
    if (newOption.value == "diyNodes") {
      Settings().setCustomElectrumAddress(PublicServer.diyNodes.address);
      Settings().useDefaultElectrumServer(false);
      return;
    }
    if (newOption.value == "bitaroo") {
      Settings().setCustomElectrumAddress(PublicServer.bitaroo.address);
      Settings().useDefaultElectrumServer(false);
      return;
    }
  }

  void _handleExplorerDropdownChange(EnvoyDropdownOption newOption) {
    if (newOption.value == "foundation") {
      setState(() {
        _showPersonalExplorerTextField = false;
      });
      Settings().setUsingDefaultBlockExplorer(true);
      return;
    }
    if (newOption.value == "personalExplorer") {
      setState(() {
        _showPersonalExplorerTextField = true;
      });
      Settings().setUsingDefaultBlockExplorer(false);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<HomePageBackgroundState>(homePageBackgroundProvider, (_, next) {
      if (next != HomePageBackgroundState.hidden) _dismissKeyboard();
    });
    ref.listen<String>(routePathProvider, (_, next) {
      if (next != ROUTE_PRIVACY) _dismissKeyboard();
    });

    var keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    var bottomPadding = keyboardHeight - 10 * EnvoySpacing.medium2;
    //popscope added to not popback when pressing back,since theis widget will be in a shell route
    return PopScope(
      canPop: false,
      child: Focus(
        focusNode: _keyboardSink,
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: EnvoySpacing.medium1),
            child: FadingEdgeScrollView.fromSingleChildScrollView(
              gradientFractionOnStart: 0.03,
              gradientFractionOnEnd: 0.06,
              child: SingleChildScrollView(
                reverse: true,
                controller: _scrollController,
                child: Padding(
                  padding: const EdgeInsets.all(EnvoySpacing.medium1),
                  child: Column(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(top: EnvoySpacing.medium1),
                        child: SettingsHeader(
                          title: S().privacy_privacyMode_title,
                          linkText: S().component_learnMore,
                          onTap: () {
                            launchUrl(
                              Uri.parse(
                                "https://docs.foundation.xyz/envoy/envoy-menu/privacy/#privacy-mode",
                              ),
                              mode: LaunchMode.externalApplication,
                            );
                          },
                          icon: EnvoyIcons.privacy,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: EnvoySpacing.medium2,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            BigTab(
                              label: S().privacy_privacyMode_betterPerformance,
                              icon: EnvoyIcons.performance,
                              isActive: _betterPerformance,
                              onSelect: (isActive) {
                                setState(() {
                                  _betterPerformance = true;
                                });
                                ref.read(torEnabledProvider.notifier).state =
                                    !_betterPerformance;
                                Settings().setTorEnabled(!_betterPerformance);
                              },
                            ),
                            BigTab(
                              label: S().privacy_privacyMode_improvedPrivacy,
                              icon: EnvoyIcons.privacy,
                              isActive: !_betterPerformance,
                              onSelect: (isActive) {
                                setState(() {
                                  _betterPerformance = false;
                                });
                                ref.read(torEnabledProvider.notifier).state =
                                    !_betterPerformance;
                                Settings().setTorEnabled(!_betterPerformance);
                              },
                            ),
                          ],
                        ),
                      ),
                      LinkText(
                        textAlign: TextAlign.start,
                        text: _betterPerformance
                            ? S().privacy_privacyMode_torSuggestionOff
                            : S().privacy_privacyMode_torSuggestionOn,
                        textStyle: EnvoyTypography.info.copyWith(
                          color: EnvoyColors.textSecondary,
                        ),
                        linkStyle: EnvoyTypography.info.copyWith(
                          color: _betterPerformance
                              ? EnvoyColors.accentSecondary
                              : EnvoyColors.accentPrimary,
                        ),
                      ),
                      buildDivider(),
                      SettingsHeader(
                        title: S().privacy_node_title,
                        linkText: S().component_learnMore,
                        onTap: () {
                          launchUrl(
                            Uri.parse(
                              "https://docs.foundation.xyz/envoy/envoy-menu/privacy/#node",
                            ),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        icon: EnvoyIcons.node,
                      ),
                      const SizedBox(height: EnvoySpacing.medium2),
                      EnvoyDropdown(
                        key: _nodeDropdownKey,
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
                          EnvoyDropdownOption(
                            label: PublicServer.blockstream.label,
                            value: "blockStream",
                          ),
                          EnvoyDropdownOption(
                            label: PublicServer.diyNodes.label,
                            value: "diyNodes",
                          ),
                          EnvoyDropdownOption(
                            label: PublicServer.bitaroo.label,
                            value: "bitaroo",
                          ),
                        ],
                        onOptionChanged: (selectedOption) {
                          if (selectedOption != null) {
                            _handleDropdownChange(selectedOption);
                          }
                        },
                      ),
                      if (_showPersonalNodeTextField)
                        Padding(
                          padding: const EdgeInsets.only(
                            top: EnvoySpacing.medium1,
                          ),
                          child: SingleChildScrollView(
                            child: ElectrumServerEntry(
                              Settings().getPersonalElectrumAddress,
                              Settings().setPersonalElectrumAddress,
                            ),
                          ),
                        ),
                      buildDivider(),
                      SettingsHeader(
                        title: S().privacy_explorer_title,
                        linkText: S().component_learnMore,
                        onTap: () {
                          launchUrl(
                            Uri.parse(
                              "https://docs.foundation.xyz/envoy/envoy-menu/privacy/#block-explorer",
                            ),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        icon: EnvoyIcons.node,
                      ),
                      const SizedBox(height: EnvoySpacing.medium2),
                      EnvoyDropdown(
                        initialIndex:
                            Settings().usingDefaultBlockExplorer ? 0 : 1,
                        options: [
                          EnvoyDropdownOption(
                            label: S().privacy_node_nodeType_foundation,
                            value: "foundation",
                          ),
                          EnvoyDropdownOption(
                            label: S().privacy_explorer_explorerType_personal,
                            value: "personalExplorer",
                          ),
                        ],
                        onOptionChanged: (selectedOption) {
                          if (selectedOption != null) {
                            _handleExplorerDropdownChange(selectedOption);
                          }
                        },
                      ),
                      if (_showPersonalExplorerTextField)
                        Padding(
                          padding: const EdgeInsets.only(
                            top: EnvoySpacing.medium1,
                          ),
                          child: SingleChildScrollView(
                            child: BlockExplorerEntry(
                              Settings().getPersonalBlockExplorerAddress,
                              Settings().setPersonalBlockExplorerAddress,
                            ),
                          ),
                        ),
                      if (!Platform.isLinux)
                        FutureBuilder<bool>(
                          future: _auth.isDeviceSupported(),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) {
                              return const SizedBox();
                            }
                            if (snapshot.hasData && snapshot.data! == false) {
                              return const SizedBox();
                            }

                            return Column(
                              children: [
                                buildDivider(),
                                Row(
                                  children: [
                                    const EnvoyIcon(
                                      EnvoyIcons.biometrics,
                                      size: EnvoyIconSize.normal,
                                    ),
                                    const SizedBox(width: EnvoySpacing.small),
                                    Text(
                                      S().privacy_applicationLock_title,
                                      style: EnvoyTypography.body.copyWith(
                                        color: EnvoyColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: EnvoySpacing.medium2),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      flex: 4,
                                      child: Text(
                                        S().privacy_applicationLock_unlock,
                                        style: EnvoyTypography.body.copyWith(
                                          color: EnvoyColors.textPrimary,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      flex: 1,
                                      child: EnvoyToggle(
                                        value: _useLocalAuth ?? false,
                                        onChanged: (bool value) async {
                                          try {
                                            bool authSuccess =
                                                await _auth.authenticate(
                                              options:
                                                  const AuthenticationOptions(
                                                biometricOnly: false,
                                              ),
                                              localizedReason:
                                                  "Authenticate to Enable Biometrics", // TODO: Figma
                                            );

                                            if (authSuccess) {
                                              LocalStorage().prefs.setBool(
                                                    "useLocalAuth",
                                                    value,
                                                  );
                                              setState(() {
                                                _useLocalAuth = value;
                                              });
                                            }
                                          } catch (e) {
                                            kPrint(e);
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      if (keyboardHeight != 0.0 && bottomPadding > 0)
                        Padding(
                            padding: EdgeInsets.only(bottom: bottomPadding)),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Padding buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: EnvoySpacing.medium2),
      child: Divider(height: 2, color: EnvoyColors.textInactive),
    );
  }
}
