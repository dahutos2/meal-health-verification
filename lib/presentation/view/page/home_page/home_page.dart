import 'package:material_ui/material_ui.dart';
import 'package:meal_health_verification/l10n/app_localizations.dart';

import '../../widget/home/index.dart';
import '../common/index.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => BasePage(
        headerTitle: L10n.of(context)!.homeHeaderTitle,
        body: const Home(),
      );
}
