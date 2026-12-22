import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static TextTheme textTheme(ColorScheme scheme, Brightness brightness) {
    final typography = Typography.material2021(
      platform: defaultTargetPlatform,
      colorScheme: scheme,
    );
    final base = brightness == Brightness.dark ? typography.white : typography.black;
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.5),
      displayMedium: base.displayMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.4),
      displaySmall: base.displaySmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
      headlineLarge: base.headlineLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
      headlineMedium: base.headlineMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
      headlineSmall: base.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
      titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.1),
      titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0),
      titleSmall: base.titleSmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.1),
      bodyLarge: base.bodyLarge?.copyWith(fontWeight: FontWeight.w400, letterSpacing: 0.1),
      bodyMedium: base.bodyMedium?.copyWith(fontWeight: FontWeight.w400, letterSpacing: 0.1),
      bodySmall: base.bodySmall?.copyWith(fontWeight: FontWeight.w500, letterSpacing: 0.2),
      labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.3),
      labelMedium: base.labelMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.4),
      labelSmall: base.labelSmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.5),
    );
  }

  static TextStyle currency(BuildContext context, {double? fontSize, Color? color}) {
    final theme = Theme.of(context);
    return (theme.textTheme.headlineSmall ?? const TextStyle()).copyWith(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.6,
      color: color,
    );
  }

  static TextStyle heroValue(BuildContext context) {
    final theme = Theme.of(context);
    return (theme.textTheme.displaySmall ?? const TextStyle()).copyWith(
      fontWeight: FontWeight.w800,
      letterSpacing: -0.8,
      color: AppColors.white,
    );
  }

  static TextStyle onBrand(BuildContext context, TextStyle? base, {Color? color}) {
    return (base ?? const TextStyle()).copyWith(
      color: color ?? AppColors.white,
    );
  }
}
