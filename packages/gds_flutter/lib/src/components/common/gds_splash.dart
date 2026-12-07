// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

// ignore_for_file: gds_lints/prefer_widget_factory_key

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/src/utils/reveal_clipper.dart';
import 'package:transition_switcher/transition_switcher.dart';

/// 화면이 중심에서 원형으로 펼쳐지며 전환되는 스플래시 효과를 적용하는 공통 위젯.
class GdsSplash<T> extends StatelessWidget {
  const new({
    super.key,
    required this.builder,
  });

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return TransitionSwitcher(
      switchInDuration: const .new(milliseconds: 500),
      transitionBuilder: transitionBuilder,
      child: builder(context),
    );
  }

  /// 스플레시 전환 애니메이션을 정의하는 빌더.
  static Widget transitionBuilder(
    Widget child,
    Animation<double> primaryAnimation,
    Animation<double> secondaryAnimation,
  ) {
    return ClipPath(
      clipper: RevealClipper(
        animation: primaryAnimation.drive(
          CurveTween(curve: Curves.ease),
        ),
      ),
      child: child,
    );
  }
}
