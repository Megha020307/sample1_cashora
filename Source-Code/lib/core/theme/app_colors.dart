import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color navy = Color(0xFF102A4C);
  static const Color navyDark = Color(0xFF0B1F3A);
  static const Color navyDeep = Color(0xFF071629);
  static const Color navyMid = Color(0xFF1B426B);
  static const Color navySoft = Color(0xFFDCE7F5);
  static const Color navyMuted = Color(0xFFB7C7DB);

  static const Color teal = Color(0xFF0D9488);
  static const Color tealBright = Color(0xFF2DD4BF);
  static const Color tealDeep = Color(0xFF0F766E);
  static const Color tealSoft = Color(0xFFCCFBF1);
  static const Color tealDark = Color(0xFF115E59);

  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFF4F7FB);
  static const Color surfaceMist = Color(0xFFEDF2F9);
  static const Color outline = Color(0xFFC5D2E0);

  static const Color income = Color(0xFF0F9D8A);
  static const Color expense = Color(0xFFC94F5B);
  static const Color incomeSoft = Color(0xFFD9F7F1);
  static const Color expenseSoft = Color(0xFFFCE8EA);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [navyDark, navy, tealDeep],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient tealGradient = LinearGradient(
    colors: [tealDeep, teal, tealBright],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ColorScheme lightScheme() => const ColorScheme.light(
        primary: teal,
        onPrimary: white,
        primaryContainer: tealSoft,
        onPrimaryContainer: tealDark,
        secondary: navy,
        onSecondary: white,
        secondaryContainer: navySoft,
        onSecondaryContainer: navyDark,
        tertiary: tealDeep,
        onTertiary: white,
        tertiaryContainer: Color(0xFFD5F5EF),
        onTertiaryContainer: Color(0xFF0B3B3C),
        error: Color(0xFFB3261E),
        onError: white,
        surface: white,
        onSurface: navyDark,
        surfaceTint: teal,
        surfaceContainerLowest: white,
        surfaceContainerLow: surfaceTint,
        surfaceContainer: surfaceMist,
        surfaceContainerHigh: Color(0xFFE3EBF5),
        surfaceContainerHighest: Color(0xFFD8E3F0),
        onSurfaceVariant: Color(0xFF4A6078),
        outline: outline,
        outlineVariant: Color(0xFFDCE5EF),
      );

  static ColorScheme darkScheme() => const ColorScheme.dark(
        primary: tealBright,
        onPrimary: navyDeep,
        primaryContainer: tealDark,
        onPrimaryContainer: tealSoft,
        secondary: Color(0xFF9FC4F0),
        onSecondary: navyDeep,
        secondaryContainer: Color(0xFF1B426B),
        onSecondaryContainer: white,
        tertiary: Color(0xFF5EEAD4),
        onTertiary: navyDeep,
        tertiaryContainer: tealDark,
        onTertiaryContainer: tealSoft,
        error: Color(0xFFF2B8B5),
        onError: Color(0xFF601410),
        surface: navyDark,
        onSurface: Color(0xFFEDF3FA),
        surfaceTint: tealBright,
        surfaceContainerLowest: navyDeep,
        surfaceContainerLow: Color(0xFF102A4C),
        surfaceContainer: Color(0xFF153559),
        surfaceContainerHigh: navyMid,
        surfaceContainerHighest: Color(0xFF214D7A),
        onSurfaceVariant: navyMuted,
        outline: Color(0xFF3B597A),
        outlineVariant: Color(0xFF274463),
      );
}
