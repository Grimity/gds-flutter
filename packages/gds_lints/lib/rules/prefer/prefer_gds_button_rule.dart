// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:gds_lints/rules/prefer/prefer_gds_widget_rule.dart';
import 'package:gds_lints/src/widget_replacement.dart';
import 'package:gds_lints/src/widget_type_reference.dart';

/// 기존 Flutter 버튼 위젯 대신 [GdsButton] 사용을 안내하는 규칙.
final class PreferGdsButtonRule extends PreferGdsWidgetRule {
  new()
    : super(
        name: 'prefer_gds_button',
        description: 'Flutter 버튼 위젯 대신 GdsButton을 사용하세요.',
      );

  @override
  WidgetReplacement get replacement => const WidgetReplacement(
    sources: [
      WidgetTypeReference(name: 'TextButton', packageName: 'material_ui'),
      WidgetTypeReference(name: 'ElevatedButton', packageName: 'material_ui'),
      WidgetTypeReference(name: 'FilledButton', packageName: 'material_ui'),
      WidgetTypeReference(name: 'OutlinedButton', packageName: 'material_ui'),
      WidgetTypeReference(name: 'IconButton', packageName: 'material_ui'),
    ],
    target: WidgetTypeReference(name: 'GdsButton', packageName: 'gds_flutter'),
  );
}
