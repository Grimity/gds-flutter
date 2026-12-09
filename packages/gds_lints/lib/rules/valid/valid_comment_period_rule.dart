// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/error/error.dart';
import 'package:gds_lints/src/gds_analysis_rule.dart';

/// 문서 주석과 일반 주석을 마침표로 끝내도록 안내하는 규칙.
final class ValidCommentPeriodRule extends GdsAnalysisRule {
  new()
    : super(
        name: 'valid_comment_period',
        description: '주석을 마침표로 끝내세요.',
      );

  @override
  DiagnosticCode get diagnosticCode => LintCode(
    name,
    '주석이 마침표로 끝나지 않습니다.',
    correctionMessage: '주석 끝에 마침표를 추가하세요.',
  );

  @override
  bool get canUseParsedResult => true;

  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    registry.addCompilationUnit(this, _Visitor(this));
  }

  /// 문서 주석과 일반 주석의 마지막 내용이 마침표로 끝나는지 검사합니다.
  void check(CompilationUnit unit) {
    Token? firstComment;
    Token? lastComment;

    // 마지막 주석을 검사하고, 마침표가 없으면 보고.
    void report() {
      if (lastComment == null) return;
      final text = lastComment!.lexeme.trimRight();

      if (!text.endsWith('.')) {
        reportAtOffset(
          firstComment!.offset,
          lastComment!.end - firstComment!.offset,
        );
      }

      firstComment = null;
      lastComment = null;
    }

    for (var token = unit.beginToken; ; token = token.next!) {
      for (
        Token? comment = token.precedingComments; //
        comment != null;
        comment = comment.next,
      ) {
        final text = comment.lexeme;
        final content = text.substring(text.startsWith('///') ? 3 : 2).trim();

        // 빈 주석과 분석기, 포맷터의 제어 주석은 검사에서 제외.
        if (!text.startsWith('//') ||
            content.isEmpty ||
            content.startsWith('ignore:') ||
            content.startsWith('ignore_for_file:') ||
            content.startsWith('dart format') ||
            content.startsWith('coverage:')) {
          report();
          continue;
        }

        // 주석 사이에 빈 줄이 있는 경우, 이전 주석까지 검사하고 새로 시작.
        if (lastComment != null) {
          final previous = lastComment!;
          final currentLoc = unit.lineInfo.getLocation(comment.offset);
          final previousLoc = unit.lineInfo.getLocation(previous.end);

          if (currentLoc.lineNumber > previousLoc.lineNumber + 1) {
            report();
          }
        }

        firstComment ??= comment;
        lastComment = comment;
      }

      report();
      if (token.isEof) break;
    }
  }
}

final class _Visitor extends SimpleAstVisitor<void> {
  new(this.rule);

  final ValidCommentPeriodRule rule;

  @override
  void visitCompilationUnit(CompilationUnit node) {
    rule.check(node);
  }
}
