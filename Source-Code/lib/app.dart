import 'package:material_ui/material_ui.dart';

import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class AltitudePackApp extends StatelessWidget {
  const AltitudePackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Altitude Pack',
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
