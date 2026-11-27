// SPDX-FileCopyrightText: 2024 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:ui';

import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/indicator_shield.dart';
import 'package:envoy/ui/components/linear_gradient.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/home/cards/accounts/account_list_tile.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:ngwallet/ngwallet.dart';

class StackedAccountChooser extends StatefulWidget {
  final EnvoyAccount account;
  final Function(EnvoyAccount account) onAccountSelected;
  final Function(bool overlayVisible) onOverlayChanges;
  final List<EnvoyAccount> accounts;
  final EnvoyAccount? transferAccount;

  const StackedAccountChooser({
    super.key,
    required this.accounts,
    required this.account,
    required this.onAccountSelected,
    required this.onOverlayChanges,
    this.transferAccount,
  });

  @override
  State<StackedAccountChooser> createState() => StackedAccountChooserState();
}

OverlayEntry? _entry;

class StackedAccountChooserState extends State<StackedAccountChooser> {
  //key for each card, this will passed to AccountChooserOverlay to calculate the position of the card
  final Map<String, GlobalKey> _cardStackKeys = {};

  late EnvoyAccount _selectedAccount = widget.account;

  final GlobalKey<AccountChooserOverlayState> accountChooserKey = GlobalKey();

  // flag dictates if the stack widget should be visible or not
  // if the overlay is visible means we have to hide
  bool _overlayVisible = false;

  //animation status from AccountChooserOverlay
  AnimationStatus _status = AnimationStatus.dismissed;

  EnvoyAccount get account => widget.account;

  List<EnvoyAccount> get accounts => widget.accounts;

  bool get chooserOpen => _overlayVisible;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final element in widget.accounts) {
        _cardStackKeys[element.id] = GlobalKey();
      }
    });
  }

  List<EnvoyAccount> get _displayAccounts {
    return accounts
        .where(
          (element) => _selectedAccount.id != element.id,
        )
        .toList();
  }

  double _getBackStackOffset(int index) {
    //if the accounts length is below 2 or below that means only one card will needs offset
    // 0 index is already handled by the selected account, so only 1 needs to render
    if (accounts.length <= 2) {
      index = 1;
    }
    //alignment offset for partially visible cards
    //only two cards will be shown partially. the front card will be rendered outside
    //rest of the cards will draw behind ( 0.0 )
    return {
          0: -1.6,
          1: -0.8,
        }[index] ??
        -0.8;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: GestureDetector(
        onTap: () {
          openChooserOverlay(context);
          return;
        },
        child: Offstage(
          offstage: _status.isAnimating,
          child: Stack(
            children: [
              for (var account
                  in _displayAccounts.where((a) => a.id != _selectedAccount.id))
                Align(
                  alignment: Alignment(
                    0,
                    _getBackStackOffset(
                      _displayAccounts.indexWhere((a) => a.id == account.id),
                    ),
                  ),
                  child: Opacity(
                    opacity: _overlayVisible ? 0 : 1,
                    child: AccountListTile(
                      account,
                      useHero: false, // overflow fix
                      key: _cardStackKeys[account.id],
                      onTap: () {
                        openChooserOverlay(context);
                      },
                      draggable: false,
                    ),
                  ),
                ),
              for (var (account) in accounts)
                if (account.id == _selectedAccount.id)
                  Align(
                    alignment: Alignment.center,
                    child: Opacity(
                      opacity: _overlayVisible ? 0 : 1,
                      child: AccountListTile(
                        key: _cardStackKeys[account.id],
                        account,
                        useHero: false, // overflow fix
                        onTap: () {
                          openChooserOverlay(context);
                          return;
                        },
                        draggable: false,
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant StackedAccountChooser oldWidget) {
    if (oldWidget.account == _selectedAccount ||
        widget.accounts.length != oldWidget.accounts.length) {
      return;
    }
    super.didUpdateWidget(oldWidget);
  }

  void openChooserOverlay(
    BuildContext context,
  ) {
    //check if overlay is already open
    if (_entry?.mounted == true) {
      return;
    }
    final theme = Theme.of(context);
    final overlay = Overlay.of(context, rootOverlay: true);
    _entry = OverlayEntry(
      builder: (context) {
        return Theme(
          data: theme,
          child: Material(
            color: Colors.transparent,
            child: AccountChooserOverlay(
              transferAccount: widget.transferAccount,
              key: accountChooserKey,
              account: _selectedAccount,
              cardStackKeys: _cardStackKeys,
              onAnimChanges: (animStatus) {
                if (mounted) {
                  setState(() {
                    _status = animStatus;
                  });
                } else {
                  _entry?.remove();
                }
              },
              onAccountSelected: (account) {
                if (mounted) {
                  setState(() {
                    _selectedAccount = account;
                  });
                  widget.onAccountSelected(account);
                } else {
                  _entry?.remove();
                }
              },
              accounts: widget.accounts,
              onOverlayChanges: (bool onVisible) {
                widget.onOverlayChanges(onVisible);
                if (mounted) {
                  setState(() {
                    _overlayVisible = onVisible;
                  });
                }
              },
            ),
          ),
        );
      },
    );
    overlay.insert(_entry!);
  }

  void dismiss() {
    accountChooserKey.currentState?.dismiss();
  }

  void dismissImmediately() {
    final wasVisible = _overlayVisible || _entry?.mounted == true;
    if (_entry?.mounted == true) {
      _entry!.remove();
    }
    _entry = null;

    if (mounted) {
      setState(() {
        _overlayVisible = false;
        _status = AnimationStatus.dismissed;
      });
    }
    if (wasVisible) {
      widget.onOverlayChanges(false);
    }
  }
}

// Overlay widget for the account chooser.
// The parent widget will pass all widget keys as a map along with account IDs.
// This widget contains a ListView with accounts and will calculate the coordinates
// of the list and the passed widgets (using a global key from parameters). It then creates a
// RectTween to create a hero-like transition.
// The widget uses physics animation to make it feel more natural.
class AccountChooserOverlay extends StatefulWidget {
  final EnvoyAccount account;
  final List<EnvoyAccount> accounts;
  final Map<String, GlobalKey<State<StatefulWidget>>> cardStackKeys;
  final Function(EnvoyAccount account) onAccountSelected;
  final Function(AnimationStatus animStatus) onAnimChanges;
  final Function(bool onVisible) onOverlayChanges;
  final EnvoyAccount? transferAccount;

  const AccountChooserOverlay({
    super.key,
    required this.account,
    required this.accounts,
    required this.onAccountSelected,
    required this.onAnimChanges,
    required this.cardStackKeys,
    required this.onOverlayChanges,
    this.transferAccount,
  });

  @override
  State<AccountChooserOverlay> createState() => AccountChooserOverlayState();
}

class AccountChooserOverlayState extends State<AccountChooserOverlay>
    with SingleTickerProviderStateMixin {
  GlobalKey key = GlobalKey();
  final Map<String, GlobalKey> _shuttleCardKeys = {};
  final Map<String, Rect> _listCardRect = {};
  final Map<String, Rect> _stackCardRect = {};

  final GlobalKey _transferFromTextKey = GlobalKey();
  final GlobalKey _transferToTextKey = GlobalKey();

  Rect? _stackTransferFromTextRect;
  Rect? _stackTransferToTextRect;
  Rect? _listTransferFromTextRect;
  Rect? _listTransferToTextRect;

  //flag to hide listview when the widget is not ready
  bool isReady = false;

  //local copy of the selected account,used to track local state change
  late EnvoyAccount _selectedAccount;

  //unbounded controller since the animations are physics based
  late final animationController = AnimationController.unbounded(vsync: this);

  // forward the spring properties, defines how bouncy the list items are
  final SpringDescription _forwardSpring = const SpringDescription(
    mass: 1.2,
    stiffness: 140.0,
    damping: 13.5,
  );

  List<EnvoyAccount> get _displayAccounts {
    if (widget.transferAccount == null) {
      // all accounts, including selected
      return widget.accounts;
    }

    final transfer = widget.transferAccount!;

    // if transfer is already in accounts, move it to front; else, just prepend it
    final rest = widget.accounts.where((a) => a.id != transfer.id).toList();
    return [transfer, ...rest];
  }

  // return spring properties, defines how bouncy the stacked accounts are
  // final SpringDescription _reverseSpring = const SpringDescription(
  //   mass: 5.6,
  //   stiffness: 180.0,
  //   damping: 12.0,
  // );

  //spring simulation to animate the cards
  late final _forwardSimulation =
      SpringSimulation(_forwardSpring, 0.0, 1.0, 0.0);

  // late final _reverseSpringSimulation =
  //     SpringSimulation(_reverseSpring, 1.0, 0.0, 0.0);

  @override
  void initState() {
    _selectedAccount = widget.account;

    for (var account in _displayAccounts) {
      _shuttleCardKeys[account.id] = GlobalKey();
    }
    animationController.addListener(() {
      setState(() {});
    });
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      _calcStackCardRect();
      _calcListCardRect();
      setState(() {
        isReady = true;
      });
      widget.onOverlayChanges(true);
      animationController.animateWith(_forwardSimulation);

      // Stack text rect depends on the selected card's rect — which can be
      // populated a frame late via _calcStackCardRect's retry path. Defer
      // text rect measurement by one frame so that retry resolves first.
      // The spring is already running by then; the per-frame listener picks
      // up the new rects and the text hero joins the in-flight animation.
      if (widget.transferAccount != null) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _calcStackTextRect();
          _calcListTextRect();
        });
      }
    });
  }

  void _calcListTextRect() {
    final fromTextRect = _getRect(_transferFromTextKey);
    final toTextRect = _getRect(_transferToTextKey);

    if (fromTextRect != null) {
      _listTransferFromTextRect = fromTextRect;
    }
    if (toTextRect != null) {
      _listTransferToTextRect = toTextRect;
    }
  }

  // ADD THIS METHOD - placeholder rects for stack (you can adjust these based on your UX)
  void _calcStackTextRect() {
    // These represent where the text WOULD be in the stack view
    final selectedAccountRect = _stackCardRect[widget.account.id];
    if (selectedAccountRect == null) return;

    final textHeight = 16.0;
    final textWidth = selectedAccountRect.width;

    // Position "Transfer From" text above the selected card with padding
    _stackTransferFromTextRect = Rect.fromLTWH(
      selectedAccountRect.left,
      selectedAccountRect.top - textHeight - EnvoySpacing.small,
      textWidth,
      textHeight,
    );

    // Position "Transfer To" text below the selected card with padding
    _stackTransferToTextRect = Rect.fromLTWH(
      selectedAccountRect.left,
      selectedAccountRect.bottom + EnvoySpacing.small,
      textWidth,
      textHeight,
    );
  }

  //calculates list card rect from
  void _calcListCardRect() {
    _shuttleCardKeys.forEach((key, value) {
      Rect? rect = _getRect(value);
      if (rect == null) {
        return;
      }
      _listCardRect[key] = rect;
    });
  }

  //calculates stacked card rect from cardStackKeys
  void _calcStackCardRect() {
    widget.cardStackKeys.forEach((key, value) {
      Rect? rect = _getRect(value);
      // Remove or comment out this debug print
      if (rect == null) {
        // rect is null try getting rect again in next frame
        SchedulerBinding.instance.addPostFrameCallback((_) {
          final newRect = _getRect(value);
          if (newRect != null && mounted) {
            setState(() {
              _stackCardRect[key] = newRect;
            });
          }
        });
        return;
      }
      _stackCardRect[key] = rect;
    });
  }

  //calculate rect from GlobalKey
  Rect? _getRect(GlobalKey key) {
    final RenderBox? renderBox =
        key.currentContext?.findRenderObject() as RenderBox?;
    final Offset? offset =
        renderBox != null && renderBox.attached && renderBox.hasSize
            ? renderBox.localToGlobal(
                Offset.zero,
              )
            : null;
    if (renderBox == null || offset == null) {
      return null;
    }
    return offset & renderBox.size;
  }

  Future<void> _selectAccount(EnvoyAccount account) async {
    if (account == widget.transferAccount) return;

    setState(() {
      _selectedAccount = account;
    });
    widget.onAccountSelected(account);
    // addPostFrameCallback is necessary to ensure the widget changes are applied before
    // the return animation is triggered.
    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) {
        _calcListCardRect();
        _calcStackCardRect();

        if (widget.transferAccount != null) {
          _calcStackTextRect();
          _calcListTextRect();
        }

        setState(() {
          _exiting = true;
        });
        animationController
            .animateTo(
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        )
            .then((value) {
          widget.onAnimChanges(animationController.status);
          widget.onOverlayChanges(false);
          _entry?.remove();
        });
      },
    );
  }

  // denotes if the overlay is currently exiting, this flag will be used to
  // used to animate background gradient and blur
  bool _exiting = false;

  @override
  Widget build(BuildContext context) {
    final hasTransfer = widget.transferAccount != null;

    return PopScope(
      canPop: false,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                if (!animationController.isAnimating ||
                    animationController.value > 0.35) {
                  _selectAccount(widget.account);
                }
              },
              child: TweenAnimationBuilder(
                duration: Duration(milliseconds: _exiting ? 100 : 300),
                tween: ColorTween(
                    begin: _exiting ? Colors.black : Colors.transparent,
                    end: _exiting ? Colors.transparent : Colors.black),
                builder: (context, value, child) {
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                          value ?? Colors.transparent,
                          const Color(0x00000000),
                        ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter)),
                    child: child,
                  );
                },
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
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text(
                                widget.transferAccount == null
                                    ? S().header_chooseAccount
                                    : S().bottomNav_transfer.toUpperCase(),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(
                                height: 50, child: IndicatorShield()),
                          ],
                        ),
                      ),
                      leading: AnimatedOpacity(
                        duration: Duration(milliseconds: _exiting ? 100 : 300),
                        opacity: _exiting ? 0 : 1,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new_rounded),
                          onPressed: () {
                            _selectAccount(widget.account);
                          },
                        ),
                      ),
                    ),
                    body: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: EnvoySpacing.medium1),
                      child: ScrollGradientMask(
                        child: Offstage(
                          offstage: animationController.isAnimating || !isReady,
                          child: ListView.builder(
                            padding: const EdgeInsets.only(
                                top: EnvoySpacing.medium1),
                            itemCount:
                                _displayAccounts.length + (hasTransfer ? 2 : 0),
                            // +2 for header/footer text
                            itemBuilder: (context, index) {
                              /// no transfer account: just show accounts normally
                              if (!hasTransfer) {
                                final account = _displayAccounts[index];
                                final isLast =
                                    index == _displayAccounts.length - 1;
                                return _buildAccountTile(account, isLast);
                              }

                              /// has transfer account
                              if (index == 0) {
                                // before transfer account
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: EnvoySpacing.small,
                                  ),
                                  child: Text(
                                    S().transfer_fromTo_transferFrom,
                                    key: _transferFromTextKey,
                                    style: EnvoyTypography.subheading.copyWith(
                                        color: EnvoyColors.solidWhite),
                                    textAlign: TextAlign.center,
                                  ),
                                );
                              }

                              if (index == 1) {
                                // "transfer" account itself (first in _displayAccounts)
                                final transferAccount = _displayAccounts.first;
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: EnvoySpacing.large1),
                                  child:
                                      _buildAccountTile(transferAccount, false),
                                );
                              }

                              if (index == 2) {
                                // after transfer account text
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: EnvoySpacing.small,
                                  ),
                                  child: Text(
                                    S().transfer_fromTo_transferTo,
                                    key: _transferToTextKey,
                                    style: EnvoyTypography.subheading.copyWith(
                                        color: EnvoyColors.solidWhite),
                                    textAlign: TextAlign.center,
                                  ),
                                );
                              }

                              // remaining accounts after transfer + text
                              final realIndex = index -
                                  2; // shift because we inserted 2 extra rows
                              final account = _displayAccounts[realIndex];
                              final isLast =
                                  realIndex == _displayAccounts.length - 1;

                              return _buildAccountTile(account, isLast);
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // if the widget is animating, show hero accounts and text for transition
          if (animationController.isAnimating)
            Positioned.fill(
              child: ScrollGradientMask(
                child: Stack(
                  children: [
                    // Text overlays only if transfer account exists
                    if (widget.transferAccount != null) ...[
                      _buildHeroTextOverlay(
                        "transferFrom",
                        _stackTransferFromTextRect,
                        _listTransferFromTextRect,
                        S().transfer_fromTo_transferFrom,
                      ),
                      _buildHeroTextOverlay(
                        "transferTo",
                        _stackTransferToTextRect,
                        _listTransferToTextRect,
                        S().transfer_fromTo_transferTo,
                      ),
                    ],
                    // Account overlays
                    ..._buildAccountHeroOverlays(),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  dispose() {
    animationController.dispose();
    super.dispose();
  }

  Widget _buildHeroTextOverlay(
    String id,
    Rect? startRect,
    Rect? endRect,
    String text,
  ) {
    if (startRect == null || endRect == null) {
      return const SizedBox();
    }

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final tween = RectTween(begin: startRect, end: endRect)
            .transform(animationController.value);
        return Positioned.fromRect(
          rect: tween!,
          child: IgnorePointer(
            ignoring: animationController.value < 0.85,
            child: Opacity(
              opacity: animationController.isAnimating ? 1 : 0,
              child: child,
            ),
          ),
        );
      },
      child: Text(
        text,
        style: EnvoyTypography.subheading.copyWith(
          color: EnvoyColors.solidWhite,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildAccountTile(EnvoyAccount account, bool isLast) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        EnvoySpacing.medium2 / 2,
        EnvoySpacing.medium2 / 2,
        EnvoySpacing.medium2 / 2,
        isLast ? 200 : EnvoySpacing.medium2 / 2,
      ),
      child: AccountListTile(
        key: _shuttleCardKeys[account.id],
        account,
        inactive: account == widget.transferAccount,
        onTap: () async {
          _selectAccount(account);
        },
        draggable: false,
      ),
    );
  }

  List<Widget> _buildAccountHeroOverlays() {
    return [
      for (var account
          in _displayAccounts.where((e) => e.id != _selectedAccount.id).take(6))
        _buildHeroOverlay(account),
      for (var account in _displayAccounts.where(
        (e) => e.id == _selectedAccount.id,
      ))
        _buildHeroOverlay(account),
    ];
  }

  // builds account tile for hero like animation,
  Widget _buildHeroOverlay(EnvoyAccount account) {
    final startRect = _stackCardRect[account.id];
    final endRect = _listCardRect[account.id];
    if (startRect == null || endRect == null) {
      return const SizedBox();
    }
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final tween = RectTween(begin: startRect, end: endRect)
            .transform(animationController.value);
        return Positioned.fromRect(
            rect: tween!,
            child: IgnorePointer(
              //allow user to choose item as soon as hero finishes, .85 is the spot where card is fully transitioned
              //rest of the progress will be spring simulation oscillations, at this point user can go back if they want
              ignoring: animationController.value < .85,
              child: Opacity(
                  opacity: animationController.isAnimating ? 1 : 0,
                  child: child),
            ));
      },
      child: AccountListTile(
        account,
        inactive: account == widget.transferAccount,
        onTap: () {
          _selectAccount(account);
        },
        draggable: false,
      ),
    );
  }

  //dismiss overlay by selecting default selected account
  void dismiss() {
    if (!animationController.isAnimating || animationController.value > 0.50) {
      _selectAccount(widget.account);
    }
  }
}
