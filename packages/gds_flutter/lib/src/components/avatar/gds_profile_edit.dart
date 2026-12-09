// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 사용자 프로필 이미지에 편집 기능을 제공하는 위젯.
@GdsSupportedSizes([.xl, .ml])
class GdsProfileEdit extends StatelessWidget {
  const new({
    super.key,
    required this.size,
    required this.image,
    this.onTap,
  });

  final GdsSize size;
  final ImageProvider? image;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GdsGesture(
      onTap: onTap,
      child: Stack(
        clipBehavior: .none,
        children: [
          GdsProfile(size: size, image: image),

          // 우측 하단에 아이콘 배지 표시.
          if (size == .xl) ...[
            const Positioned(
              right: -8,
              bottom: 0,
              child: _IconBadge(),
            ),
          ],
        ],
      ),
    );
  }
}

/// 프로필 편집을 나타내는 아이콘 배지를 표시하는 위젯.
class _IconBadge extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return GdsContainer(
      width: 28,
      height: 28,
      color: .surfaceInverse,
      shape: .circle,
      alignment: .center,
      child: GdsIcon.pen2Fill.build(size: 14, color: .iconInverse),
    );
  }
}
