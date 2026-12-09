// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 발신자에 따른 말풍선 스타일과 메시지와 좋아요 상태를 표시하는 위젯.
class GdsChatBubble extends StatelessWidget {
  const new({
    super.key,
    required this.message,
    this.send = false,
    this.like = false,
    this.onLike,
    this.onReply,
  });

  final String message;
  final bool send;
  final bool like;
  final VoidCallback? onLike;
  final VoidCallback? onReply;

  /// 좋아요 배지의 표시와 레이아웃 전환에 사용하는 애니메이션.
  static const animation = GdsAnimation.normal;

  @override
  Widget build(BuildContext context) {
    final isMine = context.findAncestorWidgetOfExactType<GdsChat>()?.isMine;
    if (isMine == null) {
      throw FlutterError(
        'GdsChatBubble는 GdsChat 내부에서만 사용할 수 있습니다.'
        'GdsChat의 bubble 속성으로 전달해 주세요.',
      );
    }

    return Row(
      crossAxisAlignment: .end,
      mainAxisSize: .min,
      spacing: 6,
      children: [
        Flexible(
          child: GdsPopoverAnchor.builder(
            builder: (context, layerLink) {
              return GdsGesture(
                onTap: () => openPopover(context, layerLink, isMine),
                child: Column(
                  crossAxisAlignment: isMine ? .end : .start,
                  mainAxisSize: .min,
                  children: [
                    // 메시지 본문 표시.
                    GdsContainer(
                      color: isMine ? .surfacePrimaryNormal : .surfaceGraySubtler,
                      padding: 8.vertical + 12.horizontal,
                      borderRadius: .new(
                        topLeft: .xl,
                        topRight: .xl,
                        bottomRight: isMine ? .xs : .xl,
                        bottomLeft: isMine ? .xl : .xs,
                      ),
                      child: GdsText(
                        message,
                        color: isMine ? .textWhite : .textGrayBold,
                        style: .label2,
                      ),
                    ),

                    // 좋아요 아이콘 배지 표시.
                    Padding(
                      padding: 12.horizontal,
                      child: AnimatedAlign(
                        duration: animation.duration,
                        curve: animation.curve,
                        alignment: .bottomCenter,
                        widthFactor: 1,
                        heightFactor: like ? 0.5 : 0,
                        child: GdsFadable.builder(
                          animation: animation,
                          type: .scaleFade,
                          visible: like,
                          builder: (context) {
                            return const _IconBadge(
                              icon: .heartFill,
                              color: .statusNotification,
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // 메시지 보내기 중 표시.
        if (send) ...[
          GdsIcon.message.build(size: 16, color: .iconGraySubtler),
        ],
      ],
    );
  }

  /// 말풍선 옆에 좋아요와 답글 버튼을 표시하는 팝오버.
  Future<void> openPopover(BuildContext context, LayerLink layerLink, bool isMine) {
    final hasLike = onLike != null;
    final hasReply = onReply != null;

    final route = GdsPopoverRoute(
      followerAnchor: isMine ? .centerRight : .centerLeft,
      targetAnchor: isMine ? .centerLeft : .centerRight,
      layerLink: layerLink,
      offset: .new(isMine ? -6 : 6, 0),
      child: Row(
        mainAxisSize: .min,
        spacing: 4,
        children: [
          // 좋아요 버튼 표시.
          if (hasLike && !isMine) ...[
            GdsButton.icon(
              type: .outlined,
              icon: like ? .heartFill : .heart,
              color: like ? .statusNotification : null,
              onTap: onLike!,
            ),
          ],

          // 답글 버튼 표시.
          if (hasReply) ...[
            GdsButton.icon(
              type: .outlined,
              icon: .forward2,
              onTap: onReply!,
            ),
          ],
        ],
      ),
    );

    return Navigator.push(context, route);
  }
}

/// 지정한 아이콘과 색상으로 원형 배지를 표시하는 위젯.
class _IconBadge extends StatelessWidget {
  const new({
    required this.icon,
    required this.color,
  });

  final GdsIcon icon;
  final GdsColor color;

  @override
  Widget build(BuildContext context) {
    return GdsContainer(
      width: 20,
      height: 20,
      border: .all(color: .borderGraySubtler),
      shape: .circle,
      color: .surfaceBase,
      alignment: .center,
      child: icon.build(size: 12, color: color),
    );
  }
}
