// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:envoy/business/connectivity_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:envoy/business/settings.dart';

class IndicatorShield extends StatefulWidget {
  const IndicatorShield({super.key});

  @override
  State<StatefulWidget> createState() {
    return IndicatorShieldState();
  }
}

class IndicatorShieldState extends State<IndicatorShield>
    with SingleTickerProviderStateMixin {
  late StreamSubscription _connectivityStream;
  Widget _currentShield = const SizedBox.shrink();
  late AnimationController _circuitEstablishingAnimationController;
  late Animation<double> _circuitEstablishingAnimation;

  @override
  initState() {
    super.initState();
    _circuitEstablishingAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _circuitEstablishingAnimation = _circuitEstablishingAnimationController
        .drive(Tween(begin: 1.0, end: 0.5));
    _circuitEstablishingAnimationController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });

    _circuitEstablishingAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _circuitEstablishingAnimationController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _circuitEstablishingAnimationController.forward();
      }
    });
    _updateShield();

    _connectivityStream = ConnectivityManager().events.stream.listen((_) {
      // Update UI on connectivity changes
      if (mounted) {
        setState(() {
          _updateShield();
        });
      }
    });
  }

  void _checkIfNeedAnimate() {
    if (ConnectivityManager().torEnabled &&
        !ConnectivityManager().torCircuitEstablished) {
      _circuitEstablishingAnimationController.forward();
    } else {
      _circuitEstablishingAnimationController.stop();
    }
  }

  void _updateShield() {
    _currentShield = _determineShield();
    _checkIfNeedAnimate();
  }

  String _shieldStatus = 'off';

  Widget _determineShield() {
    if (!ConnectivityManager().torEnabled ||
        ConnectivityManager().torTemporarilyDisabled) {
      _shieldStatus = 'off';
      return const SizedBox.shrink(key: ValueKey("shield-none"));
    }

    if (!ConnectivityManager().torCircuitEstablished) {
      _shieldStatus = 'connecting';
      return Image.asset(
        "assets/indicator_shield_red.png",
        key: const ValueKey("shield-red"),
      );
    }

    if (!ConnectivityManager().electrumConnected ||
        !ConnectivityManager().nguConnected) {
      _shieldStatus = 'not connected';
      return Image.asset(
        "assets/indicator_shield_red.png",
        key: const ValueKey("shield-red"),
      );
    }

    _shieldStatus = 'connected';
    return Image.asset(
      "assets/indicator_shield_teal.png",
      key: const ValueKey("shield-teal"),
    );
  }

  @override
  void dispose() {
    _circuitEstablishingAnimationController.dispose();
    _connectivityStream.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        ref.watch(settingsProvider);
        _updateShield();
        return Semantics(
          identifier: 'indicator_shield',
          label: _shieldStatus,
          child: Opacity(
            opacity: ConnectivityManager().torCircuitEstablished
                ? 1.0
                : _circuitEstablishingAnimation.value,
            child: AnimatedSwitcher(
              duration: const Duration(seconds: 1),
              child: _currentShield,
            ),
          ),
        );
      },
    );
  }
}
