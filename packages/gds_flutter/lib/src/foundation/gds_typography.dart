// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';

/// 디자인 시스템에서 사용하는 텍스트 스타일을 나타내는 열거형.
enum GdsTypography {
  // Title.
  title1(.w700, 28, 1.2, 0),
  title2(.w700, 24, 1.2, 0),
  title3(.w700, 20, 1.2, 0),

  // Subtitle.
  subtitle1(.w700, 18, 1.4, 0),
  subtitle2(.w600, 16, 1.4, -0.2),
  subtitle3(.w600, 14, 1.4, -0.2),

  // Body.
  body1R(.w400, 16, 1.6, -0.2),
  body1SB(.w600, 16, 1.6, -0.2),
  body2R(.w400, 14, 1.6, -0.2),
  body2SB(.w600, 14, 1.6, -0.2),

  // Caption.
  caption1(.w400, 12, 1.4, -0.8),

  // Label.
  label1(.w600, 16, 1.4, -0.2),
  label2(.w500, 16, 1.4, -0.2),
  label3(.w600, 14, 1.4, -0.2),
  label4(.w500, 14, 1.4, -0.2),
  label5(.w600, 12, 1.4, -0.8),
  label6(.w500, 12, 1.4, -0.8),

  // Post / Editor.
  postTitle1(.w700, 20, 1.5, 0),
  postTitle2(.w600, 16, 1.5, 0),
  postBody(.w400, 14, 1.6, 0);

  const new(
    this.fontWeight,
    this.fontSize,
    this.lineHeight,
    this.letterSpacing,
  );

  final FontWeight fontWeight;
  final double fontSize;
  final double lineHeight;
  final double letterSpacing;

  /// 앱 전역에서 사용되는 폰트.
  static const String fontFamily = 'Pretendard';

  /// 해당 타이포그래피에 대한 적절한 폰트 스타일을 반환합니다.
  TextStyle get style => TextStyle(
    package: 'gds_flutter',
    fontFamily: fontFamily,
    fontWeight: fontWeight,
    fontSize: fontSize,
    height: lineHeight,
    letterSpacing: letterSpacing,
  );
}
