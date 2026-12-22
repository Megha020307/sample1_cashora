import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';

class AppPageTransition extends StatelessWidget {
  const AppPageTransition({
    super.key,
    required this.child,
    required this.switchKey,
  });

  final Widget child;
  final ValueKey<String> switchKey;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppMotion.medium,
      switchInCurve: AppMotion.easing,
      switchOutCurve: AppMotion.easing,
      transitionBuilder: (widget, animation) {
        final curved = CurvedAnimation(parent: animation, curve: AppMotion.easing);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(curved),
            child: widget,
          ),
        );
      },
      child: KeyedSubtree(key: switchKey, child: child),
    );
  }
}
