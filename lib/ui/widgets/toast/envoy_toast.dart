// SPDX-FileCopyrightText: 2022 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:envoy/ui/theme/envoy_spacing.dart';
import 'package:envoy/ui/theme/envoy_typography.dart';
import 'package:envoy/ui/theme/new_envoy_color.dart';
import 'package:envoy/ui/widgets/toast/toast_route.dart';
import 'package:material_ui/material_ui.dart';

typedef OnTap = void Function(EnvoyToast toast);

// Track every open toast, including those underneath another notification.
final _activeToasts = <EnvoyToast<dynamic>>{};

class EnvoyToast<T> extends StatefulWidget {
  late final EnvoyToastRoute<T?> envoyToastRoute;
  final OnTap? onTap;
  final GestureTapCallback? onActionTap;
  final Color? backgroundColor;
  final Widget? icon;
  final String? message;
  final TextOverflow? overflow;
  final bool replaceExisting;
  final String? actionButtonText;
  final WidgetBuilder? builder;
  final ToastStatusCallback? onStatusChanged;
  final Offset? endOffset;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final Duration animationDuration;
  final Curve forwardAnimationCurve;
  final Curve reverseAnimationCurve;
  final Duration? duration;

  final bool isDismissible;

  // ignore: prefer_const_constructors_in_immutables
  EnvoyToast({
    super.key,
    this.onTap,
    this.onActionTap,
    this.builder,
    this.onStatusChanged,
    this.endOffset,
    this.duration,
    this.replaceExisting = false,
    this.margin = const EdgeInsets.all(0.0),
    this.padding = const EdgeInsets.all(16),
    this.icon,
    this.actionButtonText,
    this.message,
    this.overflow,
    this.animationDuration = const Duration(milliseconds: 430),
    this.forwardAnimationCurve = Curves.easeOutCirc,
    this.reverseAnimationCurve = Curves.easeOutCirc,
    this.isDismissible = true,
    this.backgroundColor,
  });

  Future<T?> show(BuildContext context, {bool rootNavigator = false}) async {
    if (replaceExisting &&
        _activeToasts.any((toast) => toast.message == message)) {
      return null;
    }

    envoyToastRoute =
        showToast<T>(context: context, toast: this) as EnvoyToastRoute<T?>;
    _activeToasts.add(this);
    // Navigator disposal does not complete the push future.
    unawaited(envoyToastRoute.completed.then((_) {
      _activeToasts.remove(this);
    }));
    try {
      return await Navigator.of(
        context,
        rootNavigator: rootNavigator,
      ).push(envoyToastRoute as Route<T>);
    } catch (_) {
      _activeToasts.remove(this);
      rethrow;
    }
  }

  // clear all previous toasts overlays
  static void dismissPreviousToasts(
    BuildContext context, {
    bool rootNavigator = false,
  }) {
    Navigator.of(
      context,
      rootNavigator: rootNavigator,
    ).popUntil((route) => route.settings.name != ENVY_TOAST_ROUTE);
  }

  @override
  State<StatefulWidget> createState() => EnvoyToastState();
}

class EnvoyToastState extends State<EnvoyToast> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          constraints: BoxConstraints(minHeight: Platform.isIOS ? 65 : 55),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [.2, 1, 1],
              colors: [Color(0xFF000000), Color(0xff2f3334), Color(0xFF000000)],
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: SafeArea(
              bottom: false,
              top: true,
              left: false,
              right: false,
              child: createGenericToast(context),
            ),
          ),
        );
      },
    );
  }

  Widget createGenericToast(BuildContext context) {
    return widget.builder != null
        ? widget.builder!(context)
        : Container(
            constraints: BoxConstraints(
              minWidth: MediaQuery.of(context).size.width,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.only(
                    left: 18,
                  ),
                  child: widget.icon ?? Container(),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Container(
                          margin:
                              const EdgeInsets.only(left: EnvoySpacing.small),
                          child: Semantics(
                            identifier: "toast_message",
                            label: widget.message ?? "",
                            child: Text(
                              widget.message ?? "",
                              overflow:
                                  widget.overflow ?? TextOverflow.ellipsis,
                              maxLines: 2,
                              style: EnvoyTypography.label.copyWith(
                                  color: NewEnvoyColor.contentPrimaryInverse),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 10),
                        child: InkWell(
                          onTap: widget.onActionTap,
                          child: Padding(
                            padding: const EdgeInsets.all(EnvoySpacing.xs),
                            child: Text(
                              widget.actionButtonText ?? "",
                              style: EnvoyTypography.label
                                  .copyWith(color: NewEnvoyColor.contentLink),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(
                      height: 28,
                      width: 1,
                      child: VerticalDivider(thickness: 1, color: Colors.white),
                    ),
                    IconButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: EnvoySpacing.medium1,
                      ),
                      onPressed: () {
                        final nav = widget.envoyToastRoute.navigator;
                        if (nav != null && nav.canPop()) {
                          // Safe to pop this toast route.
                          nav.pop();
                        }
                      },
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          );
  }
}
