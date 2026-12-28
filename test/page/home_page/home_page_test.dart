import 'package:material_ui/material_ui.dart';
import 'package:meal_health_verification/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:meal_health_verification/presentation/view/index.dart';

void main() {
  ProviderScope homeWidget(Widget widget) {
    return ProviderScope(
      child: MaterialApp(
        localizationsDelegates: L10n.localizationsDelegates,
        supportedLocales: L10n.supportedLocales,
        locale: const Locale('ja'),
        home: widget,
      ),
    );
  }

  testWidgets('ホーム画面にタイトルと読み込み中の案内が表示されること', (tester) async {
    await tester.pumpWidget(homeWidget(const HomePage()));
    expect(find.text('読み込み中です...'), findsOneWidget);

    await tester.pumpAndSettle(const Duration(seconds: 3));
    expect(find.text('〜本日のおすすめ〜'), findsOneWidget);
  });

  testWidgets('カメラを起動するためのボタンが存在すること', (tester) async {
    // given
    await tester.pumpWidget(homeWidget(const HomePage()));
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // when
    // then
    expect(find.byType(IconButton), findsWidgets);
  });
}
