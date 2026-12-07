// Copyright © 2026 Grimity. All rights reserved.
// Licensed under the Grimity Source-Available License v1.0.
// AI/ML training and dataset use are prohibited. See LICENSE.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:gds_flutter/gds_flutter.dart';
import 'package:pervice/pervice.dart';

/// 디자인 시스템에서 테마와 공통 스크롤 설정을 적용하는 앱의 최상위 위젯.
class GdsApp extends StatelessWidget {
  const new({
    super.key,
    required this.themeMode,
    required this.initialPage,
    this.navigatorObservers = const [],
  });

  final ThemeMode themeMode;
  final Widget initialPage;
  final List<NavigatorObserver> navigatorObservers;

  /// 앱의 내비게이터 상태에 전역으로 접근하기 위한 키.
  static final navigationKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: .light(),
      darkTheme: .dark(),
      themeMode: themeMode,
      navigatorKey: navigationKey,
      navigatorObservers: navigatorObservers,
      scrollBehavior: const GdsScrollBehavior(),
      localizationsDelegates: const [
        FlutterQuillLocalizations.delegate,
      ],
      builder: (context, child) {
        return ServiceScope.withState(
          child: GdsThemeScope(
            theme: themeMode.theme,
            child: child!,
          ),
        );
      },
      home: initialPage,
    );
  }
}
