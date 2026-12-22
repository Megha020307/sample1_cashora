import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const double cardPadding = lg;
  static const double screenPadding = lg;
  static const double maxContentWidth = 900;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;
}

abstract final class AppMotion {
  static const Duration short = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 280);
  static const Curve easing = Curves.easeOutCubic;
}

abstract final class AppBreakpoints {
  static const double compactMax = 599;
  static const double mediumMax = 839;
}

enum ScreenSize { compact, medium, expanded }

extension ResponsiveContext on BuildContext {
  ScreenSize get screenSize {
    final width = MediaQuery.sizeOf(this).width;
    if (width <= AppBreakpoints.compactMax) return ScreenSize.compact;
    if (width <= AppBreakpoints.mediumMax) return ScreenSize.medium;
    return ScreenSize.expanded;
  }

  bool get isCompact => screenSize == ScreenSize.compact;
  bool get isTablet => screenSize != ScreenSize.compact;

  double get contentWidth {
    final width = MediaQuery.sizeOf(this).width;
    final horizontalPadding = AppSpacing.screenPadding * 2;
    return (width - horizontalPadding).clamp(0, AppSpacing.maxContentWidth);
  }

  int get summaryColumns => isCompact ? 1 : 2;
}
