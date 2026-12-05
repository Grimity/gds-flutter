// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 지정된 비율과 스타일로 이미지를 표시하는 썸네일 위젯.
class GdsThumbnail extends StatelessWidget {
  const new({
    super.key,
    required this.ratio,
    this.radius,
    this.border,
    this.provider,
    this.placeholder,
    this.width,
    this.height,
    this.fit = .cover,
  });

  final GdsThumbnailRatio ratio;
  final GdsRadius? radius;
  final GdsBorder? border;
  final ImageProvider? provider;
  final ImageProvider? placeholder;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: GdsContainer(
        width: width,
        height: height,
        radius: radius,
        border: border,
        clip: radius != null,
        child: AspectRatio(
          aspectRatio: ratio.value,
          child: GdsImage(
            provider: provider,
            placeholder: placeholder,
            fit: fit,
          ),
        ),
      ),
    );
  }
}
