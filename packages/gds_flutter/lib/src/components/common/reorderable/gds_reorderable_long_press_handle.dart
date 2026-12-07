// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

// ignore_for_file: gds_lints/prefer_gds_gesture

part of 'gds_reorderable.dart';

/// 길게 누르기 제스처로 정렬 항목에 대한 드래그 상태를 전달하는 위젯.
class GdsReorderableLongPressHandle extends StatelessWidget {
  const new({
    super.key,
    required this.index,
    required this.child,
  });

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (details) => onLongPressStart(context, details),
      onLongPressMoveUpdate: (details) => onLongPressMoveUpdate(context, details),
      onLongPressEnd: (details) => onLongPressEnd(context, false),
      onLongPressCancel: () => onLongPressEnd(context, true),
      child: child,
    );
  }

  /// 항목의 드래그 시작을 알립니다.
  void onLongPressStart(BuildContext context, LongPressStartDetails details) {
    final notification = GdsReorderableStartNotification(
      index: index,
      globalPosition: details.globalPosition,
    );

    notification.notify(context);
    HapticFeedback.lightImpact();
  }

  /// 드래그 중인 포인터의 위치 변경을 알립니다.
  void onLongPressMoveUpdate(BuildContext context, LongPressMoveUpdateDetails details) {
    final notification = GdsReorderableUpdateNotification(
      globalPosition: details.globalPosition,
    );

    notification.notify(context);
  }

  /// 해당 항목의 드래그 종료 혹은 취소를 알립니다.
  void onLongPressEnd(BuildContext context, bool canceled) {
    final notification = GdsReorderableEndNotification(canceled: canceled);

    // 해당 항목을 드래그하고 있을 경우에만.
    if (notification.renderObject(context).dragIndex == index) {
      notification.notify(context);
    }
  }
}
