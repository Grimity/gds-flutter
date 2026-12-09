// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 라벨과 앞뒤 위젯을 일관된 형태로 배치하는 리스트 아이템의 기본 프레임.
class GdsCellFrame extends StatelessWidget {
  const new({
    super.key,
    required this.enabledStyle,
    required this.disabledStyle,
    required this.selectedStyle,
    required this.status,
    required this.label,
    required this.labelStyle,
    this.negativeStyle,
    this.onTap,
    this.padding,
    this.radius,
    this.textAlign,
    this.leadingWidget,
    this.trailingWidget,
  });

  final GdsCellStyle enabledStyle;
  final GdsCellStyle selectedStyle;
  final GdsCellStyle disabledStyle;
  final GdsCellStyle? negativeStyle;
  final GdsCellStatus status;
  final String label;
  final GdsTypography labelStyle;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final GdsRadius? radius;
  final TextAlign? textAlign;
  final Widget? leadingWidget;
  final Widget? trailingWidget;

  @override
  Widget build(BuildContext context) {
    final style = switch (status) {
      .enabled => enabledStyle,
      .disabled => disabledStyle,
      .negative => negativeStyle ?? enabledStyle,
      .selected => selectedStyle,
    };

    return IgnorePointer(
      ignoring: status == .disabled || onTap == null,
      child: GdsGesture(
        onTap: onTap,
        child: GdsContainer(
          animation: .fast,
          padding: padding,
          border: style.border,
          radius: radius,
          color: style.backgroundColor,
          child: Row(
            spacing: 8,
            children: [
              // 좌측에 위젯 표시.
              ?leadingWidget,

              // 중앙에 라벨 표시.
              Expanded(
                child: GdsText(
                  label,
                  style: labelStyle,
                  color: style.textColor,
                  textAlign: textAlign,
                ),
              ),

              // 우측에 위젯 표시.
              ?trailingWidget,
            ],
          ),
        ),
      ),
    );
  }
}
