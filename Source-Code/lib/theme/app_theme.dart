import 'package:material_ui/material_ui.dart';

class AppTheme {
  const AppTheme._();

  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF315C50),
      surface: const Color(0xFFF7F8F5),
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F8F5),
    useMaterial3: true,
  );
}
