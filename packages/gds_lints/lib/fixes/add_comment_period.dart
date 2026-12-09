// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:analysis_server_plugin/edit/dart/correction_producer.dart';
import 'package:analysis_server_plugin/edit/dart/dart_fix_kind_priority.dart';
import 'package:analyzer_plugin/utilities/change_builder/change_builder_core.dart';
import 'package:analyzer_plugin/utilities/fixes/fixes.dart';

/// 문서 주석 끝에 마침표를 추가하는 빠른 수정.
final class AddCommentPeriod extends ResolvedCorrectionProducer {
  new({required super.context});

  @override
  CorrectionApplicability get applicability => .singleLocation;

  @override
  FixKind get fixKind => const FixKind(
    'gds.fix.addCommentPeriod',
    DartFixKindPriority.standard,
    '문서 주석 끝에 마침표 추가',
  );

  @override
  Future<void> compute(ChangeBuilder builder) async {
    final offset = diagnosticOffset!;
    final length = diagnosticLength!;
    final comment = unitResult.content.substring(
      offset,
      offset + length,
    );

    final end = offset + comment.trimRight().length;

    await builder.addDartFileEdit(file, (builder) {
      builder.addSimpleInsertion(end, '.');
    });
  }
}
