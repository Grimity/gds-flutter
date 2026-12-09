// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 상단 헤더, 콘텐츠와 액션 버튼을 표시하는 모달 팝업 위젯.
class GdsModal extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    required this.onBack,
    this.iconAction,
    this.primaryButton,
    this.secondaryButton,
    this.padding = defaultPadding,
    this.scroll = true,
    required this.child,
  });

  final String title;
  final VoidCallback onBack;
  final GdsIconButtonAction? iconAction;
  final GdsTextButtonAction? primaryButton;
  final GdsTextButtonAction? secondaryButton;
  final EdgeInsets padding;
  final bool scroll;
  final Widget child;

  /// 모달에 기본으로 적용할 여백.
  static const defaultPadding = EdgeInsets.only(top: 8, bottom: 20, left: 20, right: 20);

  @override
  Widget build(BuildContext context) {
    final hasPrimaryButton = primaryButton != null;
    final hasSecondaryButton = secondaryButton != null;

    return GdsContainer(
      width: 400,
      maxHeight: 760,
      shadow: .level2,
      radius: .xl,
      border: .all(color: .borderGraySubtler),
      color: .surfaceBase,
      child: Column(
        mainAxisSize: .min,
        children: [
          // 상단에 헤더 표시.
          _Header(
            title: title,
            onBack: onBack,
            action: iconAction,
          ),

          // 헤더 내용 표시.
          Flexible(
            child: GdsScrollable(
              enabled: scroll,
              padding: padding,
              child: child,
            ),
          ),

          // 하단에 버튼 표시.
          if (hasPrimaryButton || hasSecondaryButton) ...[
            Padding(
              padding: 20.horizontal + 20.bottom,
              child: Row(
                spacing: 8,
                children: [
                  // 보조 버튼 표시.
                  if (secondaryButton case final action?) ...[
                    Expanded(
                      child: GdsButton.text(
                        type: .outlined,
                        size: .lg,
                        label: action.label,
                        onTap: action.onTap,
                        enabled: action.enabled,
                        layerLink: action.layerLink,
                        mainAxisSize: .max,
                      ),
                    ),
                  ],

                  // 주 버튼 표시.
                  if (primaryButton case final action?) ...[
                    Expanded(
                      child: GdsButton.text(
                        type: .solid,
                        size: .lg,
                        label: action.label,
                        onTap: action.onTap,
                        enabled: action.enabled,
                        layerLink: action.layerLink,
                        mainAxisSize: .max,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// 모달 팝업을 표시할 라우트를 생성합니다.
  static GdsPopupRoute<T> createRoute<T>(WidgetBuilder builder) {
    return .new(
      barrierDismissible: false,
      child: Builder(builder: builder),
    );
  }

  /// 모달 팝업을 오버레이에 표시합니다.
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
  }) {
    return Navigator.of(context).push(createRoute<T>(builder));
  }

  /// 현재 라우트를 모달 팝업으로 교체합니다.
  static Future<T?> showReplacement<T>(
    BuildContext context, {
    required WidgetBuilder builder,
  }) {
    return Navigator.of(context).pushReplacement(createRoute<T>(builder));
  }
}

/// 모달의 제목과 닫기 버튼을 표시하는 헤더 위젯.
class _Header extends StatelessWidget {
  const new({
    required this.title,
    required this.onBack,
    this.action,
  });

  final String title;
  final VoidCallback onBack;
  final GdsIconButtonAction? action;

  @override
  Widget build(BuildContext context) {
    final hasAction = action != null;

    return GdsContainer(
      height: GdsControlSize.xl.value,
      padding: 20.horizontal,
      alignment: .center,
      child: Row(
        children: [
          // 좌측에 화살표 표시.
          GdsIcon.chevronLeftTightThick.build(
            size: 24,
            color: .iconGrayBold,
          ),
          const Gap(12),

          // 헤더 제목 표시.
          Expanded(
            child: GdsText(
              title,
              color: .textGrayBold,
              style: .title3,
            ),
          ),

          // 액션 버튼 표시.
          if (hasAction) ...[
            GdsButton.icon(
              type: .normal,
              onTap: action!.onTap,
              enabled: action!.enabled,
              layerLink: action!.layerLink,
              icon: action!.icon,
            ),
            const Gap(4),
          ],

          // 닫기 버튼 표시.
          GdsButton.icon(type: .normal, onTap: onBack, icon: .x),
        ],
      ),
    );
  }
}
