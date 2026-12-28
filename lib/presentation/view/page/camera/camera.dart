import 'package:material_ui/material_ui.dart';
import 'package:meal_health_verification/l10n/app_localizations.dart';

import '../../widget/camera/index.dart';
import '../common/index.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  @override
  Widget build(BuildContext context) => BasePage(
        headerTitle: L10n.of(context)!.cameraHeaderTitle,
        body: const Camera(),
      );
}
