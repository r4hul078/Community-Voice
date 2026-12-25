import 'package:material_ui/material_ui.dart';

/// Every colour used in the app lives here.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF1E5EFF);
  static const Color primaryLight = Color(0xFF4F86FF);
  static const Color primaryDark = Color(0xFF041237);
  static const Color primarySoft = Color(0xFFE3EBFF);

  // Neutrals
  static const Color ink = Color(0xFF1B1F24);
  static const Color body = Color(0xFF4B5563);
  static const Color muted = Color(0xFF6B7280);
  static const Color line = Color(0xFFECEEF1);
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Colors.white;
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color white70 = Colors.white70;
  static const Color white24 = Colors.white24;
  static const Color shadow = Color(0x0A000000);

  // Feedback
  static const Color error = Color(0xFFE5484D);

  // Issue status
  static const Color statusReported = Color(0xFF8A8F98);
  static const Color statusInProgress = Color(0xFFE09A2F);
  static const Color statusResolved = Color(0xFF3E9B5F);

  static const LinearGradient summaryGradient = LinearGradient(
    colors: [primaryDark, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
