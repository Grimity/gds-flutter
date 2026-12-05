// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 크기와 스타일에 따라 라벨을 표시하는 칩 위젯.
@GdsSupportedSizes([.xl, .md])
class GdsChip extends StatelessWidget {
  const new({
    super.key,
    required this.variant,
    required this.size,
    required this.label,
  });

  final GdsChipVariant variant;
  final GdsSize size;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GdsContainer(
      radius: .full,
      border: .all(color: variant.borderColor),
      padding: size.when(
        xl: 8.horizontal + 4.vertical,
        md: 8.horizontal + 2.vertical,
      ),
      color: variant.backgroundColor,
      child: GdsText(
        label,
        color: variant.labelColor,
        style: variant.labelStyle,
        textAlign: .center,
      ),
    );
  }
}
