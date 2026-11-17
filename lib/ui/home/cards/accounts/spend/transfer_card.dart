// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:ui';
import 'package:envoy/account/accounts_manager.dart';
import 'package:envoy/ui/components/account_selector.dart';
import 'package:envoy/ui/components/address_widget.dart';
import 'package:envoy/ui/components/button.dart';
import 'package:envoy/ui/components/envoy_loaders.dart';
import 'package:envoy/ui/home/cards/accounts/account_list_tile.dart';
import 'package:envoy/ui/home/cards/accounts/spend/state/spend_state.dart';
import 'package:envoy/ui/home/home_state.dart';
import 'package:envoy/ui/routes/accounts_router.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:envoy/business/account.dart';
import 'package:envoy/ui/widgets/blur_dialog.dart';
import 'package:envoy/ui/widgets/envoy_qr_widget.dart';
import 'package:envoy/ui/state/accounts_state.dart';
import 'package:go_router/go_router.dart';
import 'package:ngwallet/ngwallet.dart';
import 'package:envoy/business/devices.dart';

class SelectAccountTransfer extends ConsumerStatefulWidget {
  final EnvoyAccount transferAccount;

  SelectAccountTransfer(this.transferAccount) : super(key: UniqueKey());

  @override
  ConsumerState<SelectAccountTransfer> createState() =>
      _SelectAccountTransferState();
}

class _SelectAccountTransferState extends ConsumerState<SelectAccountTransfer> {
  EnvoyAccount? selectedAccount;
  GestureTapCallback? onTap;
  String? selectedAccAddress;
  bool _canPop = true;
  bool _closingTransfer = false;
  final Map<String, String?> accountAddressCache = {};
  bool isRampOpen = false;

  GlobalKey<StackedAccountChooserState> accountChooserKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      ref.read(backupPageProvider.notifier).state = false;

      final filteredAccounts =
          ref.read(transferDestinationAccountsProvider(widget.transferAccount));

      final account = filteredAccounts.firstOrNull;
      if (account == null) return;

      setState(() {
        selectedAccount = account;
        ref.read(homeShellOptionsProvider.notifier).state = null;
      });

      try {
        final addr = account.getPreferredAddress();
        setState(() {
          selectedAccAddress = addr;
          if (selectedAccount != null && selectedAccount?.id != null) {
            accountAddressCache[account.id] = addr;
          }
        });
      } catch (e) {
        debugPrint('Failed to get address: $e');
      }
    });
  }

  @override
  void dispose() {
    accountAddressCache.clear();
    super.dispose();
  }

  void updateSelectedAccount(EnvoyAccount account) async {
    setState(() {
      selectedAccount = account;
      selectedAccAddress = null;
    });
    if (accountAddressCache.containsKey(selectedAccount?.id) &&
        accountAddressCache[selectedAccount?.id] != null) {
      setState(() {
        selectedAccAddress = accountAddressCache[selectedAccount?.id];
      });
    } else {
      String? address = account.getPreferredAddress();
      // Separate setState call to avoid UI lag during the async operation
      setState(() {
        selectedAccAddress = address;
        accountAddressCache[selectedAccount!.id] = address;
      });
    }
  }

  void _closeTransfer() {
    if (!mounted || _closingTransfer) {
      return;
    }
    _closingTransfer = true;
    accountChooserKey.currentState?.dismissImmediately();
    accountAddressCache.clear();
    setState(() {
      selectedAccount = null;
      selectedAccAddress = null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && context.canPop()) {
        context.pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinationAccountsProvider =
        transferDestinationAccountsProvider(widget.transferAccount);
    final filteredAccounts = ref.watch(destinationAccountsProvider);
    final chooserAccounts = [widget.transferAccount, ...filteredAccounts];

    ref.listen(destinationAccountsProvider, (previous, next) {
      final nextAccountIds = next.map((account) => account.id).toSet();
      final destinationsChanged = previous?.length != next.length ||
          (previous?.any(
                (account) => !nextAccountIds.contains(account.id),
              ) ??
              false);
      if (destinationsChanged) {
        accountChooserKey.currentState?.dismissImmediately();
        accountChooserKey = GlobalKey();
        for (final account in previous ?? const <EnvoyAccount>[]) {
          if (!nextAccountIds.contains(account.id)) {
            accountAddressCache.remove(account.id);
          }
        }
      }

      final selected = selectedAccount;
      if (selected != null && nextAccountIds.contains(selected.id)) {
        return;
      }

      if (next.isEmpty) {
        _closeTransfer();
        return;
      }

      updateSelectedAccount(next.first);
    });

    final selectedIsVisible = selectedAccount != null &&
        filteredAccounts.any((account) => account.id == selectedAccount!.id);
    if (!selectedIsVisible) {
      return const Center(child: CircularProgressIndicator());
    } else {
      return PopScope(
        canPop: _canPop,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) {
            // Back was intercepted (e.g. overlay open) → just close overlay.
            accountChooserKey.currentState?.dismiss();
            return;
          }
          // Route actually popped (leaving transfer screen).
          clearSpendState(ProviderScope.containerOf(
              context)); // TODO: do I need to clear when exiting the transfer screen (in app back)
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
              vertical: EnvoySpacing.medium1, horizontal: EnvoySpacing.medium2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        S().transfer_fromTo_transferFrom,
                        style: EnvoyTypography.subheading,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: EnvoySpacing.small,
                      ),
                      AccountListTile(
                        widget.transferAccount,
                        draggable: false,
                        // ˇˇˇ avoid duplicate account in stack (this is just "transfer-from" preview)
                        useHero: false,
                        onTap: () {
                          /// do nothing on press
                        },
                      ),
                      const SizedBox(
                        height: EnvoySpacing.medium2,
                      ),
                      Text(
                        S().transfer_fromTo_transferTo,
                        style: EnvoyTypography.subheading,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: EnvoySpacing.small,
                      ),
                      StackedAccountChooser(
                        key: accountChooserKey,
                        transferAccount: widget.transferAccount,
                        account: selectedAccount!,
                        // Include the source account so the chooser can animate
                        // it between the "from" and expanded account lists.
                        accounts: chooserAccounts,
                        onOverlayChanges: (bool visible) {
                          setState(() {
                            _canPop = !visible;
                          });
                        },
                        onAccountSelected: (EnvoyAccount account) {
                          updateSelectedAccount(account);
                        },
                      ),
                      const SizedBox(
                        height: EnvoySpacing.small,
                      ),
                      Builder(builder: (context) {
                        return GestureDetector(
                          child: Text(
                            S().buy_bitcoin_accountSelection_chooseAccount,
                            style: EnvoyTypography.info
                                .copyWith(color: EnvoyColors.accentPrimary),
                            textAlign: TextAlign.center,
                          ),
                          onTap: () {
                            accountChooserKey.currentState
                                ?.openChooserOverlay(context);
                          },
                        );
                      }),
                      const SizedBox(
                        height: EnvoySpacing.medium2,
                      ),
                      Text(
                        S().buy_bitcoin_accountSelection_subheading,
                        style: EnvoyTypography.info
                            .copyWith(color: EnvoyColors.textTertiary),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: EnvoySpacing.small,
                      ),
                      getAddressWidget(selectedAccAddress),
                    ],
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!selectedAccount!.isHot)
                    EnvoyButton(
                      label: S().buy_bitcoin_accountSelection_verify,
                      icon: EnvoyIcons.verifyAddress,
                      type: ButtonType.secondary,
                      state: ButtonState.defaultState,
                      onTap: () {
                        if (mounted) {
                          final device = Devices().getDeviceBySerial(
                              selectedAccount!.deviceSerial ?? "");
                          final isPrime =
                              device?.type == DeviceType.passportPrime;
                          showEnvoyDialog(
                            context: context,
                            blurColor: Colors.black,
                            useRootNavigator: true,
                            linearGradient: true,
                            dialog: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: VerifyAddressDialog(
                                address: selectedAccAddress!,
                                accountName: selectedAccount!.name,
                                isPrime: isPrime,
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  const SizedBox(height: EnvoySpacing.medium1),
                  EnvoyButton(
                    label: S().component_continue,
                    type: ButtonType.primary,
                    state: ButtonState.defaultState,
                    onTap: () async {
                      await Future.delayed(const Duration(milliseconds: 50));
                      if (context.mounted) {
                        context.go(ROUTE_ACCOUNT_SEND,
                            extra: selectedAccAddress);
                      }
                    },
                  ),
                  const SizedBox(height: EnvoySpacing.large1),
                ],
              )
            ],
          ),
        ),
      );
    }
  }

  Widget getAddressWidget(String? address) {
    return address != null
        ? Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: EnvoySpacing.medium2,
            ),
            child: AddressWidget(
              address: address,
              align: TextAlign.center,
            ),
          )
        : const EnvoyLoader();
  }
}

class ChooseAccount extends StatefulWidget {
  const ChooseAccount({
    super.key,
    required this.accounts,
    required this.onSelectAccount,
    required this.selectedAccount,
    this.chooseAccountKey,
  });

  final List<Account> accounts;
  final Function(EnvoyAccount) onSelectAccount;
  final EnvoyAccount selectedAccount;
  final GlobalKey<ChooseAccountState>? chooseAccountKey;

  @override
  State<ChooseAccount> createState() => ChooseAccountState();
}

class ChooseAccountState extends State<ChooseAccount> {
  late List<EnvoyAccount> accounts;
  late EnvoyAccount _currentSelectedAccount;

  //to improve shadow animation, bool
  late bool _exiting = false;

  @override
  void initState() {
    super.initState();
    accounts = List<EnvoyAccount>.from(widget.accounts);
    _currentSelectedAccount = widget.selectedAccount;
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return GestureDetector(
        onTapUp: (_) {
          moveAccountToEnd(widget.selectedAccount);
          if (context.mounted) {
            Navigator.of(context).pop();
          }
        },
        child: TweenAnimationBuilder(
          duration: Duration(milliseconds: _exiting ? 100 : 300),
          builder: (context, value, child) {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                value ?? Colors.transparent,
                const Color(0x00000000),
              ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
              child: child,
            );
          },
          tween: _exiting
              ? ColorTween(begin: Colors.black, end: Colors.transparent)
              : ColorTween(begin: Colors.transparent, end: Colors.black),
          child: TweenAnimationBuilder(
            duration: Duration(milliseconds: _exiting ? 100 : 300),
            tween: _exiting
                ? Tween<double>(begin: 5, end: 0)
                : Tween<double>(begin: 0, end: 5),
            builder: (context, value, child) {
              return BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: value, sigmaY: value),
                  child: child);
            },
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                title: AnimatedOpacity(
                  duration: Duration(milliseconds: _exiting ? 100 : 300),
                  opacity: _exiting ? 0 : 1,
                  child: Text(
                    S().header_chooseAccount,
                    style: EnvoyTypography.subheading
                        .copyWith(color: Colors.white),
                  ),
                ),
                leading: AnimatedOpacity(
                  duration: Duration(milliseconds: _exiting ? 100 : 300),
                  opacity: _exiting ? 0 : 1,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: EnvoySpacing.medium1,
                    horizontal: EnvoySpacing.medium1),
                child: ShaderMask(
                  shaderCallback: (Rect rect) {
                    return const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        EnvoyColors.solidWhite,
                        Colors.transparent,
                        Colors.transparent,
                        EnvoyColors.solidWhite,
                      ],
                      stops: [0.0, 0.05, 0.95, 1.0],
                    ).createShader(rect);
                  },
                  blendMode: BlendMode.dstOut,
                  child: ReorderableListView.builder(
                    shrinkWrap: true,
                    buildDefaultDragHandles: false,
                    itemCount: accounts.length,
                    onReorderItem: (oldIndex, newIndex) {},
                    itemBuilder: (context, index) {
                      return _buildAccountItem(context, accounts[index]);
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  int _getAccountIndexById(String? id) {
    for (int i = 0; i < accounts.length; i++) {
      if (accounts[i].id == id) {
        return i;
      }
    }
    return 0;
  }

  Widget _buildAccountItem(
    BuildContext context,
    EnvoyAccount account,
  ) {
    return Padding(
      key: ValueKey(account.id),
      padding: const EdgeInsets.symmetric(
          vertical: EnvoySpacing.small, horizontal: EnvoySpacing.medium1),
      child: Hero(
        transitionOnUserGestures: true,
        tag: account.id,
        child: Consumer(builder: (context, ref, child) {
          return AccountListTile(
            account,
            onTap: () async {
              final navigator = Navigator.of(context);
              setState(() {
                _exiting = true;
              });
              await Future.delayed(const Duration(milliseconds: 100));

              _currentSelectedAccount = account;
              widget.onSelectAccount(account);
              // moveAccountToEnd(account);
              await Future.delayed(const Duration(milliseconds: 100));
              navigator.pop();
            },
            draggable: false,
          );
        }),
      ),
    );
  }

  void moveAccountToEnd(EnvoyAccount accountToMove) {
    // Ensure moving the correct account to prevent lag when navigating back on Android.
    if (_currentSelectedAccount == accountToMove) {
      int index = _getAccountIndexById(accountToMove.id);
      setState(() {
        final EnvoyAccount account = accounts.removeAt(index);
        accounts.insert(accounts.length, account);
      });
    }
  }
}

class VerifyAddressDialog extends StatelessWidget {
  const VerifyAddressDialog({
    super.key,
    required this.address,
    required this.accountName,
    required this.isPrime,
  });

  final String address;
  final String accountName;
  final bool isPrime;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(EnvoySpacing.medium2),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: EnvoySpacing.medium2),
              child: EnvoyIcon(
                EnvoyIcons.qr_with_check_mark,
                size: EnvoyIconSize.big,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: EnvoySpacing.medium1),
              child: Text(
                S().buy_bitcoin_accountSelection_verify,
                style: EnvoyTypography.subheading,
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: EnvoySpacing.medium1),
              child: Text(
                isPrime
                    ? S().receive_verifyModalPrime_content(accountName)
                    : S().buy_bitcoin_accountSelection_verify_modal_heading(
                        accountName),
                style: EnvoyTypography.info,
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: EnvoySpacing.medium1),
              child: AddressWidget(
                address: address,
                align: TextAlign.center,
              ),
            ),
            Flexible(
                child: Padding(
              padding: const EdgeInsets.all(EnvoySpacing.small),
              child: EnvoyQR(data: address),
            )),
            Padding(
              padding: const EdgeInsets.only(top: EnvoySpacing.medium2),
              child: EnvoyButton(
                label: S().component_done,
                type: ButtonType.primary,
                state: ButtonState.defaultState,
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
