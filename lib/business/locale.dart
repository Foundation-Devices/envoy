// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';
import 'package:intl/intl.dart';
import 'package:envoy/generated/intl/messages_en.dart' as messages_en;
import 'package:envoy/generated/intl/messages_es.dart' as messages_es;
import 'package:envoy/generated/intl/messages_ca.dart' as messages_ca;
import 'package:envoy/generated/intl/messages_pt.dart' as messages_pt;
import 'package:envoy/generated/intl/messages_fr.dart' as messages_fr;
import 'package:envoy/generated/intl/messages_ko_KR.dart' as messages_ko_kr;

final String currentLocale =
    Platform.localeName == "C" ? "en" : Platform.localeName; // No C locale pls
NumberFormat numberFormat = NumberFormat.simpleCurrency(locale: currentLocale);

String get fiatDecimalSeparator {
  return numberFormat.symbols.DECIMAL_SEP;
}

// Usually this is a thousands separator
String get fiatGroupSeparator {
  return numberFormat.symbols.GROUP_SEP;
}

String? getTranslationByKey(String key) {
  final lookup = () {
    if (currentLocale.startsWith("es")) {
      return messages_es.MessageLookup();
    }

    if (currentLocale.startsWith("ca")) {
      return messages_ca.MessageLookup();
    }

    if (currentLocale.startsWith("pt")) {
      return messages_pt.MessageLookup();
    }

    if (currentLocale.startsWith("fr")) {
      return messages_fr.MessageLookup();
    }

    if (currentLocale.startsWith("ko")) {
      return messages_ko_kr.MessageLookup();
    }

    return messages_en.MessageLookup();
  }();

  try {
    final message = lookup[key] as String Function()?;
    return message?.call();
  } catch (_) {
    return null;
  }
}
