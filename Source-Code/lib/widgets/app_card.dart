import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.cardPadding),
    this.gradient,
    this.color,
    this.borderColor,
    this.borderRadius = AppRadius.lg,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Gradient? gradient;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final side = borderColor != null
        ? BorderSide(color: borderColor!, width: 1)
        : (gradient != null || color != null)
            ? BorderSide.none
            : BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6));

    final decoration = BoxDecoration(
      gradient: gradient,
      color: gradient == null ? color ?? scheme.surfaceContainerLow : null,
      borderRadius: BorderRadius.circular(borderRadius),
      border: side == BorderSide.none ? null : Border.all(color: side.color, width: side.width),
    );

    final content = Padding(padding: padding, child: child);

    if (onTap == null) {
      return Container(decoration: decoration, child: content);
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        splashColor: scheme.primary.withValues(alpha: 0.12),
        child: Container(decoration: decoration, child: content),
      ),
    );
  }
}
