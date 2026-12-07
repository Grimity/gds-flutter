// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:gds_lints/rules/prefer/prefer_gds_widget_rule.dart';
import 'package:gds_lints/src/widget_replacement.dart';
import 'package:gds_lints/src/widget_type_reference.dart';

/// 기존 Flutter의 [Divider], [VerticalDivider] 대신 [GdsDivider] 사용을 안내하는 규칙.
final class PreferGdsDividerRule extends PreferGdsWidgetRule {
  new()
    : super(
        name: 'prefer_gds_divider',
        description: 'Flutter 구분선 위젯 대신 GdsDivider를 사용하세요.',
      );

  @override
  WidgetReplacement get replacement => const WidgetReplacement(
    sources: [
      WidgetTypeReference(name: 'Divider', packageName: 'material_ui'),
      WidgetTypeReference(name: 'VerticalDivider', packageName: 'material_ui'),
    ],
    target: WidgetTypeReference(name: 'GdsDivider', packageName: 'gds_flutter'),
  );
}
