import 'package:material_ui/material_ui.dart';
import 'package:meal_health_verification/l10n/app_localizations.dart';

import '../../widget/data_confirm/index.dart';
import '../common/index.dart';

class DataConfirmPage extends StatelessWidget {
  const DataConfirmPage({super.key});

  @override
  Widget build(BuildContext context) => BasePage(
        headerTitle: L10n.of(context)!.confirmHeaderTitle,
        body: const DataConfirm(),
      );
}
