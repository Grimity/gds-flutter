// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

// ignore_for_file: gds_lints/prefer_gds_gesture

import 'package:flutter/widgets.dart';
import 'package:flutter_touch_scale/flutter_touch_scale.dart';

/// 디자인 시스템 전반에서 공통으로 사용하는 제스처 래퍼 위젯.
class GdsGesture extends StatelessWidget {
  const new({
    super.key,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.cursor = SystemMouseCursors.click,
    this.child,
    this.enabled = true,
    this.useEffect = true,
  });

  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onLongPress;
  final MouseCursor cursor;
  final bool enabled;
  final Widget? child;

  /// 터치 효과를 사용할지 여부.
  final bool useEffect;

  /// 자식의 실제 페인트 여부와 관계없이 레이아웃 영역 전체를 터치 영역으로 취급.
  static const hitTestBehavior = HitTestBehavior.opaque;

  @override
  Widget build(BuildContext context) {
    final MouseCursor cursor = onTap == null ? .defer : this.cursor;

    if (useEffect) {
      assert(child != null, 'onTap이 제공된 경우 child는 null이 될 수 없습니다.');
      assert(onDoubleTap == null, 'onDoubleTap은 useEffect가 true인 경우 지원되지 않습니다.');
      assert(onLongPress == null, 'onLongPress는 useEffect가 true인 경우 지원되지 않습니다.');

      return MouseRegion(
        cursor: cursor,
        child: TouchScale(
          onPress: enabled ? onTap : null,
          scale: 1.5,
          curve: const Cubic(0.25, 0.15, 0.2, 1.0),
          child: child!,
        ),
      );
    }

    return MouseRegion(
      cursor: onTap == null ? .defer : cursor,
      child: GestureDetector(
        behavior: hitTestBehavior,
        onTap: enabled ? onTap : null,
        onDoubleTap: enabled ? onDoubleTap : null,
        onLongPress: enabled ? onLongPress : null,
        child: child,
      ),
    );
  }
}
