// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:envoy/business/bitcoin_parser.dart';
import 'package:envoy/business/exchange_rate.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/generated/l10n.dart';
import 'package:envoy/ui/amount_display.dart';
import 'package:envoy/ui/components/amount_widget.dart';
import 'package:envoy/ui/home/cards/accounts/accounts_state.dart';
import 'package:envoy/ui/home/cards/accounts/spend/state/spend_notifier.dart';
import 'package:envoy/ui/home/cards/accounts/spend/state/spend_state.dart';
import 'package:envoy/ui/state/send_unit_state.dart';
import 'package:envoy/ui/theme/envoy_colors.dart';
import 'package:envoy/ui/theme/envoy_icons.dart';
import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/widgets/envoy_amount_widget.dart';
import 'package:envoy/util/amount.dart';
import 'package:envoy/util/haptics.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:envoy/business/locale.dart';
import 'package:intl/intl.dart' as intl;
import 'package:ngwallet/ngwallet.dart';

final isNumpadPressed = StateProvider<bool>((ref) => false);

enum AmountDisplayUnit { btc, sat, fiat }

final displayFiatSendAmountProvider = StateProvider<double?>((ref) => 0);

class AmountEntry extends ConsumerStatefulWidget {
  final EnvoyAccount? account;
  final Function(int)? onAmountChanged;
  final int initalSatAmount;
  final Function(ParseResult)? onPaste;
  final bool trailingZeroes;
  final bool autoSwitchedToBtc;

  const AmountEntry({
    this.account,
    this.onAmountChanged,
    this.initalSatAmount = 0,
    this.onPaste,
    this.trailingZeroes = false,
    this.autoSwitchedToBtc = false,
    super.key,
  });

  @override
  ConsumerState<AmountEntry> createState() => AmountEntryState();
}

class AmountEntryState extends ConsumerState<AmountEntry> {
  String _enteredAmount = "0";
  int _amountSats = 0;
  bool _autoSwitchedToBtc = false;
  bool _suppressUnitToggle = false;
  final GlobalKey _fittedBoxKey = GlobalKey();
  double? _fittedBoxHeight;

  @override
  void initState() {
    super.initState();
    _autoSwitchedToBtc = widget.autoSwitchedToBtc;
    var unit = ref.read(sendUnitProvider);

    if (widget.initalSatAmount > 0) {
      _amountSats = widget.initalSatAmount;

      if (unit == AmountDisplayUnit.fiat) {
        _enteredAmount = ExchangeRate().formatFiatToString(
          ref.read(displayFiatSendAmountProvider)!,
        );
      } else {
        _enteredAmount = getDisplayAmount(
          _amountSats,
          ref.read(sendUnitProvider),
          trailingZeros: widget.onPaste != null,
        );
      }
    }

    WidgetsBinding.instance.addPostFrameCallback(_getFittedBoxHeight);
  }

  void _getFittedBoxHeight(Duration _) {
    final context = _fittedBoxKey.currentContext;
    if (context != null) {
      final box = context.findRenderObject() as RenderBox;
      setState(() {
        _fittedBoxHeight = box.size.height;
      });
    }
  }

  int getAmountSats() {
    final unit = ref.read(sendUnitProvider);
    return unit == AmountDisplayUnit.btc
        ? convertBtcStringToSats(_enteredAmount)
        : (unit == AmountDisplayUnit.sat
            ? convertSatsStringToSats(_enteredAmount)
            : ExchangeRate().convertFiatStringToSats((_enteredAmount)));
  }

  Future<void> pasteAmount() async {
    final selectedAccount = ref.read(selectedAccountProvider);
    if (selectedAccount == null) {
      return;
    }
    var unit = ref.read(sendUnitProvider);
    ClipboardData? cdata = await Clipboard.getData(Clipboard.kTextPlain);

    String? text = cdata?.text;
    if (text != null) {
      var decodedInfo = await BitcoinParser.parse(
        text,
        fiatExchangeRate: ExchangeRate().selectedCurrencyRate,
        account: selectedAccount,
        selectedFiat: Settings().selectedFiat,
        currentUnit: unit,
      );
      ref.read(sendUnitProvider.notifier).state = decodedInfo.unit ?? unit;

      setState(() {
        unit = decodedInfo.unit ?? unit;
        // Only overwrite the displayed fiat amount when the parse actually
        // produced one (valid amount or address). For invalid pastes
        // (random text) BitcoinParser returns null and we preserve the
        // previous value — same as we already do for amountSats / unit.
        if (decodedInfo.displayFiat != null) {
          ref.read(displayFiatSendAmountProvider.notifier).state =
              decodedInfo.displayFiat;
        }
      });

      if (widget.onPaste != null) {
        widget.onPaste!(decodedInfo);
      }
    }
  }

  void onNumPadEvents(dynamic event) {
    final s = Settings();
    bool commaMoved = false;

    TransactionModel tx = ref.read(spendTransactionProvider);
    // Lock numpad while loading after tapping confirm
    if (tx.loading) {
      return;
    }
    var unit = ref.read(sendUnitProvider);
    switch (event) {
      case NumPadEvents.backspace:
        {
          if (_autoSwitchedToBtc && unit == AmountDisplayUnit.btc) {
            // In auto-switched BTC mode, backspace removes last sats digit
            setState(() {
              _amountSats = _amountSats ~/ 10;
              if (!satsExceedDisplayLimit(_amountSats) &&
                  Settings().displayUnitSat()) {
                // Switch back to sats
                _autoSwitchedToBtc = false;
                _suppressUnitToggle = true;
                unit = AmountDisplayUnit.sat;
                ref.read(sendUnitProvider.notifier).state =
                    AmountDisplayUnit.sat;
                Settings().setSendUnit(AmountDisplayUnit.sat);
                _enteredAmount = _amountSats == 0
                    ? "0"
                    : getDisplayAmount(_amountSats, AmountDisplayUnit.sat);
              } else {
                // Stay in BTC but update display
                _enteredAmount =
                    getDisplayAmount(_amountSats, AmountDisplayUnit.btc);
              }
            });
          } else {
            // Normal backspace behavior
            setState(() {
              if (_enteredAmount.isNotEmpty) {
                _enteredAmount = _enteredAmount.substring(
                  0,
                  _enteredAmount.length - 1,
                );
              }

              if (_enteredAmount.isEmpty) {
                _enteredAmount = "0";
              }
            });
          }
        }
        break;
      case NumPadEvents.clearAll:
        {
          setState(() {
            _enteredAmount = "0";
            _amountSats = 0;
            ref.read(displayFiatSendAmountProvider.notifier).state = 0;
          });
          // Reset auto-switch on clear
          if (_autoSwitchedToBtc && Settings().displayUnitSat()) {
            _autoSwitchedToBtc = false;
            _suppressUnitToggle = true;
            ref.read(sendUnitProvider.notifier).state = AmountDisplayUnit.sat;
            Settings().setSendUnit(AmountDisplayUnit.sat);
          }
          _autoSwitchedToBtc = false;
          if (widget.onAmountChanged != null) {
            widget.onAmountChanged!(0);
          }
        }
        break;
      case NumPadEvents.separator:
        {
          if (unit == AmountDisplayUnit.sat) {
            break;
          }
        }
        break;
      case NumPadEvents.clipboard:
        {
          pasteAmount();
          break;
        }
      default:
        {
          // 9-digit rule: dynamic decimal limit based on integer part size
          if (unit == AmountDisplayUnit.btc &&
              _enteredAmount.contains(fiatDecimalSeparator)) {
            int decSepIndex = _enteredAmount.indexOf(fiatDecimalSeparator);
            String beforeDec = _enteredAmount.substring(0, decSepIndex);
            String afterDec = _enteredAmount.substring(decSepIndex + 1);
            int intDigits = beforeDec.replaceAll(RegExp('[^0-9]'), '').length;
            int maxDecimals = intDigits <= 1 ? 8 : (9 - intDigits).clamp(0, 8);
            if (afterDec.length >= maxDecimals) {
              if (_autoSwitchedToBtc) {
                // "Move the comma": append digit in sats space
                int digit = int.tryParse(event) ?? 0;
                setState(() {
                  _amountSats = _amountSats * 10 + digit;
                  // Limit to max supply
                  if (_amountSats >= 2.1e15) {
                    _amountSats = _amountSats ~/ 10;
                  }
                  _enteredAmount =
                      getDisplayAmount(_amountSats, AmountDisplayUnit.btc);
                });
                commaMoved = true;
                break;
              }
              break;
            }
          }

          // No more than two decimal digits for fiat
          if (unit == AmountDisplayUnit.fiat &&
              _enteredAmount.contains(fiatDecimalSeparator) &&
              ((_enteredAmount.length -
                      _enteredAmount.indexOf(fiatDecimalSeparator)) >
                  2)) {
            break;
          }

          setState(() {
            if (_enteredAmount == "0") {
              _enteredAmount = event;
            } else {
              _enteredAmount = _enteredAmount + event;
            }

            // Limit entered amount
            if (_amountSats >= 2.1e15) {
              _enteredAmount = _enteredAmount.substring(
                0,
                _enteredAmount.length - 1,
              );
            }
          });
        }
    }

    if (!commaMoved) {
      _amountSats = getAmountSats();
    }

    // Auto-switch: sats → BTC when reaching 9+ sats digits
    if (unit == AmountDisplayUnit.sat && satsExceedDisplayLimit(_amountSats)) {
      _autoSwitchedToBtc = true;
      _suppressUnitToggle = true;
      unit = AmountDisplayUnit.btc;
      ref.read(sendUnitProvider.notifier).state = AmountDisplayUnit.btc;
      Settings().setSendUnit(AmountDisplayUnit.btc);
    }

    // Make sure we don't do any formatting in certain situations
    bool addZero = (event == "0") &&
        (unit != AmountDisplayUnit.sat) &&
        (_enteredAmount.contains(fiatDecimalSeparator));

    bool addDot = (event == NumPadEvents.separator) &&
        (unit == AmountDisplayUnit.fiat &&
                !_enteredAmount.contains(fiatDecimalSeparator) ||
            unit == AmountDisplayUnit.btc &&
                !_enteredAmount.contains(fiatDecimalSeparator));

    bool removeZero = (event == NumPadEvents.backspace) &&
        (unit != AmountDisplayUnit.sat) &&
        (_enteredAmount.contains(fiatDecimalSeparator));

    if (addZero || addDot || removeZero) {
      setState(() {
        _enteredAmount = _enteredAmount == "" && addDot
            ? "0"
            : (_enteredAmount) + (addDot ? (fiatDecimalSeparator) : "");
      });
    }

    /// if entering Fiat
    if (unit == AmountDisplayUnit.fiat) {
      String sanitizedAmount = _enteredAmount
          .replaceAll(RegExp('[^0-9$fiatDecimalSeparator]'), '')
          .replaceAll(fiatGroupSeparator, '');

      sanitizedAmount = sanitizedAmount.replaceAll(fiatDecimalSeparator, '.');

      ref.read(displayFiatSendAmountProvider.notifier).state = double.tryParse(
        sanitizedAmount,
      );

      if (!addDot && !addZero) {
        setState(() {
          // Format it nicely
          _enteredAmount = getDisplayAmount(
            _amountSats,
            displayFiat: ref.read(displayFiatSendAmountProvider),
            unit,
          );
        });
      }
    }

    /// if entering btc/sat
    else {
      if (s.displayFiat() != null) {
        String formattedFiatAmount = getDisplayAmount(
          _amountSats,
          AmountDisplayUnit.fiat,
        );

        String sanitizedFiatAmount = formattedFiatAmount
            .replaceAll(RegExp('[^0-9$fiatDecimalSeparator]'), '')
            .replaceAll(fiatGroupSeparator, '');

        sanitizedFiatAmount = sanitizedFiatAmount.replaceAll(
          fiatDecimalSeparator,
          '.',
        );

        ref.read(displayFiatSendAmountProvider.notifier).state = double.parse(
          sanitizedFiatAmount,
        );
      }

      if (!addDot && !addZero && _amountSats != 0) {
        setState(() {
          // Format it nicely
          _enteredAmount = getDisplayAmount(_amountSats, unit);
        });
      }
    }

    if (widget.onAmountChanged != null) {
      widget.onAmountChanged!(_amountSats);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(settingsProvider);
    var unit = ref.watch(sendUnitProvider);

    NumPad numpad = NumPad(
      unit,
      isAmountZero: _enteredAmount.isEmpty || _enteredAmount == "0",
      onDigitEntered: (digit) {
        onNumPadEvents(digit);
      },
      onNumPadEvents: (event) {
        onNumPadEvents(event);
        ref.read(isNumpadPressed.notifier).state = true;
      },
      isDecimalSeparator: _enteredAmount.contains(fiatDecimalSeparator),
    );

    return Column(
      children: [
        SizedBox(
          height: _fittedBoxHeight,
          child: FittedBox(
            key: _fittedBoxKey,
            fit: BoxFit.fitWidth,
            child: AmountDisplay(
              account: widget.account,
              inputMode: true,
              displayedAmount: _enteredAmount,
              displayFiat: ref.watch(displayFiatSendAmountProvider),
              amountSats: _amountSats,
              onUnitToggled: (enteredAmount) {
                // Don't override when unit was changed programmatically
                if (_suppressUnitToggle) {
                  _suppressUnitToggle = false;
                  return;
                }
                // Don't override cleared amount with stale widget value
                if (_amountSats == 0) {
                  _enteredAmount = "0";
                  return;
                }
                // SFT-2508: special rule for circling through is to pad fiat with last 0
                final unit = ref.watch(sendUnitProvider);
                if (unit == AmountDisplayUnit.fiat) {
                  enteredAmount = ExchangeRate().formatFiatToString(
                    ref.watch(displayFiatSendAmountProvider)!,
                    isPrimaryValue: true,
                  );
                }
                if (unit == AmountDisplayUnit.btc) {
                  enteredAmount = getDisplayAmount(
                    _amountSats,
                    AmountDisplayUnit.btc,
                    trailingZeros: _amountSats != 0,
                  );
                }
                _enteredAmount = enteredAmount;
              },
              onLongPress: () async {
                pasteAmount();
              },
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: MediaQuery.sizeOf(context).width <= 390
                ? EnvoySpacing.medium1
                : EnvoySpacing.medium2,
          ),
          child: SpendableAmountWidget(widget.account!),
        ),
        numpad,
      ],
    );
  }
}

class SpendableAmountWidget extends ConsumerWidget {
  final EnvoyAccount account;

  const SpendableAmountWidget(this.account, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sendScreenUnit = ref.watch(sendUnitProvider);
    final totalAmount = ref.watch(totalSpendableAmountProvider);
    final isCoinsSelected = ref.watch(isCoinsSelectedProvider);

    String text = isCoinsSelected
        ? S().coincontrol_edit_transaction_selectedAmount
        : S().coincontrol_edit_transaction_available_balance;

    TextStyle textStyle = EnvoyTypography.info.copyWith(
      color: EnvoyColors.textSecondary,
    );

    double infoTextHeight = 15.0;
    TextScaler textScaler = MediaQuery.of(context).textScaler;
    double textHeight = calculateTextHeight(text, textStyle, textScaler);

    bool isBoomerMode = textHeight > infoTextHeight;

    return isBoomerMode
        ? Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(text, style: textStyle),
              EnvoyAmount(
                unit: sendScreenUnit,
                amountSats: totalAmount,
                amountWidgetStyle: AmountWidgetStyle.sendScreen,
                account: account,
                alignToEnd: true,
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: textStyle),
              EnvoyAmount(
                unit: sendScreenUnit,
                amountSats: totalAmount,
                amountWidgetStyle: AmountWidgetStyle.sendScreen,
                account: account,
                alignToEnd: true,
              ),
            ],
          );
  }

  double calculateTextHeight(
    String text,
    TextStyle style,
    TextScaler textScaler,
  ) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();

    // Apply the text scaling
    return textScaler.scale(textPainter.size.height);
  }
}

enum NumPadEvents { separator, ok, backspace, clearAll, clipboard }

class NumPad extends StatefulWidget {
  // Dart linter is reporting a false positive here
  // https://github.com/dart-lang/linter/issues/1381
  final Function(String digit) onDigitEntered;
  final Function(NumPadEvents event) onNumPadEvents;
  final AmountDisplayUnit amountDisplayUnit;
  final bool isAmountZero;
  final bool isDecimalSeparator;

  const NumPad(
    this.amountDisplayUnit, {
    super.key,
    required this.isAmountZero,
    required this.onDigitEntered,
    required this.onNumPadEvents,
    required this.isDecimalSeparator,
  });

  @override
  State<NumPad> createState() => _NumPadState();
}

class _NumPadState extends State<NumPad> {
  @override
  Widget build(BuildContext context) {
    intl.NumberFormat currencyFormatter = intl.NumberFormat.currency(
      locale: currentLocale,
      symbol: "",
      name: Settings().selectedFiat,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = MediaQuery.sizeOf(context);
        final width = constraints.maxWidth * 0.8;
        final height = size.height * 0.34;

        const int crossAxisCount = 3;
        final int rowCount = (12 / crossAxisCount).ceil();
        final childAspectRatio = (width / crossAxisCount) / (height / rowCount);

        return GridView.count(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ...(List.generate(9, (index) {
              String digit = (index + 1).toString();
              return NumpadButton(
                NumpadButtonType.text,
                text: digit,
                onTap: () {
                  Haptics.lightImpact();
                  widget.onDigitEntered(digit);
                },
              );
            })),
            widget.amountDisplayUnit == AmountDisplayUnit.sat ||
                    (currencyFormatter.decimalDigits == 0 &&
                        widget.amountDisplayUnit == AmountDisplayUnit.fiat)
                ? const SizedBox.shrink()
                : NumpadButton(
                    NumpadButtonType.text,
                    text: fiatDecimalSeparator,
                    onTap: () {
                      if (!widget.isDecimalSeparator) {
                        Haptics.lightImpact();
                        widget.onNumPadEvents(NumPadEvents.separator);
                      }
                    },
                  ),
            NumpadButton(
              NumpadButtonType.text,
              text: "0",
              onTap: () {
                Haptics.lightImpact();
                widget.onDigitEntered("0");
              },
            ),
            widget.isAmountZero
                ? NumpadButton(
                    NumpadButtonType.clipboard,
                    onTap: () {
                      Haptics.lightImpact();
                      widget.onNumPadEvents(NumPadEvents.clipboard);
                    },
                  )
                : NumpadButton(
                    NumpadButtonType.backspace,
                    onTap: () {
                      Haptics.lightImpact();
                      widget.onNumPadEvents(NumPadEvents.backspace);
                    },
                    onLongPressDown: () {
                      Haptics.lightImpact();
                      widget.onNumPadEvents(NumPadEvents.clearAll);
                    },
                  ),
          ],
        );
      },
    );
  }
}

enum NumpadButtonType { text, backspace, clipboard }

class NumpadButton extends StatelessWidget {
  final NumpadButtonType type;
  final String? text;
  final void Function() onTap;
  final void Function()? onLongPressDown;

  const NumpadButton(
    this.type, {
    this.text,
    super.key,
    required this.onTap,
    this.onLongPressDown,
  });

  void _handleLongPress() {
    // Check if onLongPressDown is provided and call it if it is
    if (onLongPressDown != null) {
      onLongPressDown!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: _handleLongPress,
      // Don't ignore invisible children
      behavior: HitTestBehavior.translucent,

      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: EnvoyColors.border2,
          ),
          child: Center(
            child: () {
              switch (type) {
                case NumpadButtonType.text:
                  return Text(
                    text!,
                    style: EnvoyTypography.body
                        .copyWith(
                          fontSize: 24,
                          color: EnvoyColors.textSecondary,
                        )
                        .setWeight(FontWeight.w400),
                  );
                case NumpadButtonType.backspace:
                  return const Padding(
                    padding: EdgeInsets.only(right: 3, top: 2),
                    child: EnvoyIcon(
                      EnvoyIcons.delete,
                      color: EnvoyColors.accentPrimary,
                    ),
                  );
                case NumpadButtonType.clipboard:
                  return const EnvoyIcon(
                    EnvoyIcons.clipboard,
                    color: EnvoyColors.accentPrimary,
                  );
              }
            }(),
          ),
        ),
      ),
    );
  }
}
