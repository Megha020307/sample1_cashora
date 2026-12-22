import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_typography.dart';
import 'app_card.dart';

enum SummaryCardVariant { hero, income, expense, neutral }

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.variant = SummaryCardVariant.neutral,
    this.footer,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final SummaryCardVariant variant;
  final String? footer;
  final VoidCallback? onTap;

  bool get _isHero => variant == SummaryCardVariant.hero;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final Gradient? gradient = _isHero ? AppColors.brandGradient : null;

    final Color? cardColor = switch (variant) {
      SummaryCardVariant.hero => null,
      SummaryCardVariant.income => isDark ? scheme.surfaceContainer : AppColors.tealSoft,
      SummaryCardVariant.expense => isDark ? scheme.surfaceContainer : AppColors.expenseSoft,
      SummaryCardVariant.neutral => isDark ? scheme.surfaceContainer : null,
    };

    final accentColor = switch (variant) {
      SummaryCardVariant.hero => AppColors.tealBright,
      SummaryCardVariant.income => isDark ? AppColors.tealBright : AppColors.tealDeep,
      SummaryCardVariant.expense => isDark ? const Color(0xFFFF9DA6) : AppColors.expense,
      SummaryCardVariant.neutral => scheme.primary,
    };

    final textColor = switch (variant) {
      SummaryCardVariant.hero => AppColors.white,
      SummaryCardVariant.income => isDark ? AppColors.tealSoft : AppColors.tealDark,
      SummaryCardVariant.expense => isDark ? const Color(0xFFFCE8EA) : const Color(0xFF8E2E38),
      SummaryCardVariant.neutral => scheme.onSurface,
    };

    final mutedColor = _isHero
        ? AppColors.white.withValues(alpha: 0.76)
        : textColor.withValues(alpha: 0.78);

    return AppCard(
      gradient: gradient,
      color: cardColor,
      borderColor: _isHero ? null : (isDark ? scheme.outlineVariant.withValues(alpha: 0.4) : null),
      padding: EdgeInsets.all(_isHero ? AppSpacing.xxl : AppSpacing.lg),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: _isHero
                      ? AppColors.white.withValues(alpha: 0.14)
                      : accentColor.withValues(alpha: isDark ? 0.18 : 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, color: _isHero ? AppColors.tealBright : accentColor, size: _isHero ? 26 : 22),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: mutedColor,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: _isHero ? AppSpacing.xl : AppSpacing.md),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _isHero
                ? AppTypography.heroValue(context)
                : AppTypography.currency(context, color: textColor, fontSize: 22),
          ),
          if (footer != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(footer!, style: theme.textTheme.bodySmall?.copyWith(color: mutedColor)),
          ],
        ],
      ),
    );
  }
}

String formatCurrency(double amount) =>
    NumberFormat.currency(symbol: AppConstants.currencySymbol).format(amount);
