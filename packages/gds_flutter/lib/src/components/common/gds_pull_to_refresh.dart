// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_refresh_indicator/flutter_refresh_indicator.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 디자인 시스템 전반에서 공통으로 사용하는 [PullToRefresh] 래퍼 위젯.
class GdsPullToRefresh extends StatelessWidget {
  const new({
    super.key,
    required this.onRefresh,
    this.enabled = true,
    required this.child,
  });

  final AsyncCallback onRefresh;
  final bool enabled;
  final Widget child;

  /// 인디케이터의 전경 색상.
  static const foregroundColor = GdsColor.graphicBold;

  /// 인디케이터의 배경 색상.
  static const backgroundColor = GdsColor.surfaceGraySubtler;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        progressIndicatorTheme: .new(
          color: foregroundColor.of(context),
          refreshBackgroundColor: backgroundColor.of(context),
        ),
      ),
      child: PullToRefresh(
        onRefresh: onRefresh,
        enabled: enabled,
        child: child,
      ),
    );
  }
}
