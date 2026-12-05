// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

/// 화면 가로 너비에 따른 반응형 분기 기준을 나타내는 열거형.
enum GdsBreakpoint {
  xs(0, 767),
  sm(768, 991),
  md(992, 1199),
  lg(1200, 1599),
  xl(1600, double.infinity);

  const new(this.minWidth, this.maxWidth);

  final double minWidth;
  final double maxWidth;

  /// 주어진 가로 크기에 부합하는 [GdsBreakpoint]을 반환합니다.
  static GdsBreakpoint fromWidth(double width) {
    assert(width > 0, '가로 크기는 음수일 수 없습니다.');

    return GdsBreakpoint.values.firstWhere(
      (breakpoint) => width >= breakpoint.minWidth && width <= breakpoint.maxWidth,
    );
  }
}
