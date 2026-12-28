import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_health_verification/l10n/app_localizations.dart';
import 'package:meal_health_verification/presentation/view/widget/home/loading_recommend_image.dart';

void main() {
  testWidgets('おすすめ画像の読込中は日本語の案内を表示する', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      locale: Locale('ja'),
      localizationsDelegates: L10n.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      home: LoadingRecommendImage(),
    ));
    await tester.pumpAndSettle();
    expect(find.text('読み込み中です...'), findsOneWidget);
  });
}
