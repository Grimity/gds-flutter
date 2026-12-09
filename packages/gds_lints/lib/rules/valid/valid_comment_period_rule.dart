// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:gds_lints/src/gds_analysis_rule.dart';

/// 문서 주석을 마침표로 끝내도록 안내하는 규칙.
final class ValidCommentPeriodRule extends GdsAnalysisRule {
  new()
    : super(
        name: 'valid_comment_period',
        description: '문서 주석을 마침표로 끝내세요.',
      );

  @override
  DiagnosticCode get diagnosticCode => LintCode(
    name,
    '문서 주석이 마침표로 끝나지 않습니다.',
    correctionMessage: '문서 주석 끝에 마침표를 추가하세요.',
  );

  @override
  bool get canUseParsedResult => true;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    registry.addComment(this, _Visitor(this));
  }

  /// 문서 주석의 마지막 문장이 마침표로 끝나는지 검사합니다.
  void check(Comment comment) {
    if (!comment.tokens.first.lexeme.startsWith('///')) return;

    // 마지막 토큰부터 역순으로 검사.
    for (final token in comment.tokens.reversed) {
      final text = token.lexeme.substring(3).trim();
      if (text.isEmpty) continue;

      // 문장에서 마침표로 끝나는지 검사.
      if (!text.endsWith('.')) {
        reportAtOffset(comment.offset, token.end - comment.offset);
      }

      return;
    }
  }
}

final class _Visitor extends SimpleAstVisitor<void> {
  const new(this.rule);

  final ValidCommentPeriodRule rule;

  @override
  void visitComment(Comment node) {
    rule.check(node);
  }
}
