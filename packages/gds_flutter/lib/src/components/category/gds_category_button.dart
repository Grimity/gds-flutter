// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:flutter/widgets.dart';
import 'package:gds_flutter/gds_flutter.dart';

/// 카테고리 항목을 선택할 수 있는 버튼 위젯.
@GdsSupportedSizes([.lg, .md])
class GdsCategoryButton extends StatelessWidget {
  const new({
    super.key,
    required this.size,
    required this.item,
    required this.onTap,
    required this.selected,
  });

  final GdsSize size;
  final GdsCategoryItem item;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return GdsGesture(
      onTap: onTap,
      child: GdsContainer(
        height: size.when(
          lg: 40,
          md: 32,
        ),
        radius: .full,
        border: selected ? null : .all(color: .borderGraySubtle),
        color: selected ? .surfacePrimaryNormal : null,
        padding: size
            .when(
              lg: 16,
              md: 12,
            )
            .horizontal,
        alignment: .center,
        child: Row(
          mainAxisSize: .min,
          spacing: 4,
          children: [
            // 라벨 표시.
            GdsText(
              item.label,
              color: selected ? .textWhite : .textGrayBold,
              style: size.when(
                lg: .label1,
                md: .label3,
              ),
            ),

            // 숫자 표시.
            if (item.count != null) ...[
              GdsText(
                item.count.toString(),
                color: selected ? .textWhite : .textGrayBold,
                style: size.when(
                  lg: .label1,
                  md: .label3,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
