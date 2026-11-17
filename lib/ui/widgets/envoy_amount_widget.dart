// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:envoy/business/exchange_rate.dart';
import 'package:envoy/business/settings.dart';
import 'package:envoy/ui/widgets/color_util.dart';
import 'package:envoy/util/amount.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:envoy/ui/components/amount_widget.dart';
import 'package:envoy/business/locale.dart';
import 'package:envoy/ui/amount_entry.dart';
import 'package:ngwallet/ngwallet.dart';

class EnvoyAmount extends StatelessWidget {
  const EnvoyAmount({
    super.key,
    required this.amountSats,
    required this.amountWidgetStyle,
    required this.account,
    this.displayFiatAmount,
    this.alignToEnd = true,
    this.millionaireMode = true,
    this.unit,
    this.semanticSuffix,
    this.colorOverride,
  });

  final int amountSats;
  final AmountWidgetStyle amountWidgetStyle;
  final EnvoyAccount account;
  final bool alignToEnd;
  final AmountDisplayUnit? unit;
  final bool millionaireMode;
  final double? displayFiatAmount;
  final String? semanticSuffix;
  final Color? colorOverride;

  @override
  Widget build(BuildContext context) {
    Color? badgeColor;
    if (account.network != Network.bitcoin) {
      badgeColor = fromHex(account.color);
    }
    AmountDisplayUnit mainUnit = Settings().displayUnitSat()
        ? AmountDisplayUnit.sat
        : AmountDisplayUnit.btc;

    // In case we need to override
    if (unit != null) {
      mainUnit = unit!;
    }

    // "Show in sats when possible": force BTC for amounts with 9+ sats digits
    if (mainUnit == AmountDisplayUnit.sat &&
        satsExceedDisplayLimit(amountSats)) {
      mainUnit = AmountDisplayUnit.btc;
    }

    String? selectedFiat = Settings().selectedFiat;
    bool showFiat = selectedFiat != null &&
        (kDebugMode || account.network == Network.bitcoin);
    AmountDisplayUnit primaryUnit = mainUnit;
    AmountDisplayUnit? secondaryUnit = showFiat ? AmountDisplayUnit.fiat : null;
    String symbolFiat = ExchangeRate().getSymbol();
    double? fxRateFiat = ExchangeRate().selectedCurrencyRate;

    return AmountWidget(
      amountSats: amountSats,
      displayFiat: displayFiatAmount,
      primaryUnit: primaryUnit,
      style: amountWidgetStyle,
      fxRateFiat: fxRateFiat,
      secondaryUnit: secondaryUnit,
      symbolFiat: symbolFiat,
      badgeColor: badgeColor,
      envoyAccount: account,
      alignToEnd: alignToEnd,
      locale: currentLocale,
      millionaireMode: millionaireMode,
      semanticSuffix: semanticSuffix,
      colorOverride: colorOverride,
    );
  }
}
