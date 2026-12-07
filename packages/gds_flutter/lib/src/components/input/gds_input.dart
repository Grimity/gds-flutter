// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/src/components/input/gds_reply_header.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 입력 필드와 제목 및 헬퍼 텍스트를 구성하는 위젯.
abstract class GdsInput {
  /// 제목과 헬퍼 텍스트를 함께 표시하는 입력 필드 위젯.
  static Widget title({
    Key? key,
    required Widget field,
    GdsTextButtonAction? button,
    String? title,
    String? helperText,
    bool required = false,
    GdsHelperTextStatus helperStatus = .enabled,
  }) {
    return Column(
      key: key,
      mainAxisSize: .min,
      children: [
        // 제목 표시.
        if (title != null) ...[
          Padding(
            padding: 8.bottom,
            child: Row(
              mainAxisAlignment: .start,
              spacing: 2,
              children: [
                // 제목 텍스트 표시.
                GdsText(
                  title,
                  color: .textGrayBold,
                  style: .label3,
                ),

                // 필수 입력이면 옆에 별표 표시.
                if (required) ...[
                  GdsText(
                    '*',
                    color: .statusRed,
                    style: .label3,
                  ),
                ],
              ],
            ),
          ),
        ],

        Row(
          spacing: 8,
          children: [
            // 입력 필드 표시.
            Expanded(child: field),

            // 옆에 버튼 표시.
            if (button != null) ...[
              GdsButton.text(
                type: .solid,
                size: .lg,
                onTap: button.onTap,
                label: button.label,
                enabled: button.enabled,
                layerLink: button.layerLink,
              ),
            ],
          ],
        ),

        // 헬퍼 텍스트 표시.
        GdsFoldable.builder(
          alignment: .topLeft,
          visible: helperText != null,
          axis: .vertical,
          builder: (context) {
            return Padding(
              padding: 8.top,
              child: GdsTransition.slide(
                value: '$helperText, $helperStatus',
                child: GdsHelperText(
                  text: helperText!,
                  status: helperStatus,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  /// 답장할 사용자의 정보와 댓글에 대한 입력 필드 위젯.
  static Widget community({
    Key? key,
    required GdsInputAction field,
    required GdsTextButtonAction button,
    String? mentionText,
  }) {
    return GdsContainer(
      key: key,
      color: GdsColor.surfaceBase,
      border: .new(color: .borderGraySubtler, top: 1),
      child: Column(
        mainAxisSize: .min,
        children: [
          // 답장 헤더 표시.
          GdsFoldable.builder(
            alignment: .topCenter,
            visible: mentionText != null,
            axis: .vertical,
            builder: (context) {
              return Padding(
                padding: 8.top + 16.horizontal + 4.bottom,
                child: GdsReplyHeader(text: '[$mentionText]님에게 답장'),
              );
            },
          ),

          // 입력 필드 및 버튼 표시.
          Padding(
            padding: 4.vertical + 8.horizontal,
            child: Row(
              spacing: 8,
              children: [
                // 입력 필드 표시.
                Expanded(
                  child: GdsTextField.normal(
                    size: .sm,
                    mentionText: mentionText,
                    placeholder: field.placeholder,
                    onSubmitted: field.onSubmitted,
                    onComplete: field.onComplete,
                    onChanged: field.onChanged,
                    focusNode: field.focusNode,
                    controller: field.controller,
                  ),
                ),

                // 액션 버튼 표시.
                GdsButton.text(
                  type: .solid,
                  size: .md,
                  layerLink: button.layerLink,
                  onTap: button.onTap,
                  label: button.label,
                  enabled: button.enabled,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
