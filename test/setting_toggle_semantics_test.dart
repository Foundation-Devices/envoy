// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:ui' show Tristate;

import 'package:envoy/ui/home/settings/setting_toggle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets("Settings switch exposes label, state and tap action",
      (tester) async {
    var value = false;
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => SettingToggle(
              () => value,
              (v) => setState(() => value = v),
              semanticsLabel: "Testnet Toggle",
            ),
          ),
        ),
      ),
    );

    final semantics = tester.getSemantics(find.byType(CupertinoSwitch));
    expect(semantics.label, contains("Testnet Toggle"));
    expect(semantics.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
    expect(semantics.flagsCollection.isToggled, Tristate.isFalse);

    // The automation identifiers survive the new semantics subtree.
    expect(find.bySemanticsIdentifier("Testnet Toggle-false"), findsOneWidget);

    await tester.tap(find.byType(CupertinoSwitch));
    await tester.pump();
    expect(value, isTrue);
    expect(find.bySemanticsIdentifier("Testnet Toggle-true"), findsOneWidget);
    expect(
      tester
          .getSemantics(find.byType(CupertinoSwitch))
          .flagsCollection
          .isToggled,
      Tristate.isTrue,
    );

    handle.dispose();
  });
}
