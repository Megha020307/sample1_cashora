import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/app_state.dart';
import '../../widgets/app_brand_header.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_section_header.dart';
import '../../widgets/responsive_layout.dart';
import '../../widgets/summary_card.dart';
import '../../widgets/transaction_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onViewAll});

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final fmt = NumberFormat.currency(symbol: AppConstants.currencySymbol);
    final isTablet = context.isTablet;

    final overview = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBrandHeader(
          title: AppConstants.appName,
          subtitle: 'Your money, clearly in view.',
          compact: !isTablet,
          trailing: IconButton(
            onPressed: onViewAll,
            tooltip: 'View transactions',
            icon: const Icon(AppIcons.viewAll, color: AppColors.white),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.white.withValues(alpha: 0.14),
              foregroundColor: AppColors.white,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        SummaryCard(
          variant: SummaryCardVariant.hero,
          label: 'Total Balance',
          value: fmt.format(state.balance),
          icon: AppIcons.wallet,
          footer: state.totalIncome == 0
              ? 'Add transactions to see your balance grow'
              : '${state.transactions.length} recorded transactions',
        ),
        const SizedBox(height: AppSpacing.md),
        ResponsiveGrid(
          phoneColumns: 2,
          tabletColumns: isTablet ? 1 : 2,
          children: [
            SummaryCard(
              variant: SummaryCardVariant.income,
              label: 'Income',
              value: fmt.format(state.totalIncome),
              icon: AppIcons.income,
            ),
            SummaryCard(
              variant: SummaryCardVariant.expense,
              label: 'Expenses',
              value: fmt.format(state.totalExpense),
              icon: AppIcons.expense,
            ),
          ],
        ),
      ],
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSectionHeader(
          title: 'Recent activity',
          subtitle: 'Your latest money movements',
          actionLabel: 'View all',
          actionIcon: AppIcons.viewAll,
          onAction: onViewAll,
        ),
        const SizedBox(height: AppSpacing.md),
        if (state.recentTransactions.isEmpty)
          AppCard(
            child: AppEmptyState(
              title: 'Nothing here yet',
              message: 'Add your first transaction from the Transactions tab.',
              actionLabel: 'Go to Transactions',
              onAction: onViewAll,
            ),
          )
        else
          ...state.recentTransactions.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: TransactionTile(transaction: t),
              )),
        if (state.expenseByCategory.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppSectionHeader(
            title: 'Spending breakdown',
            subtitle: 'Where your expenses go',
          ),
          const SizedBox(height: AppSpacing.md),
          _CategoryBreakdown(data: state.expenseByCategory, total: state.totalExpense),
        ],
      ],
    );

    return ScrollConfiguration(
      behavior: ScrollBehavior().copyWith(overscroll: false),
      child: ListView(
        padding: const EdgeInsets.only(
          top: AppSpacing.lg,
          bottom: AppSpacing.xxl,
        ),
        children: [
          ResponsiveContent(
            child: isTablet
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: overview),
                      const SizedBox(width: AppSpacing.xxl),
                      Expanded(child: details),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      overview,
                      const SizedBox(height: AppSpacing.xl),
                      details,
                    ],
                  ),
          ),
          if (isTablet) const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }
}

class _CategoryBreakdown extends StatelessWidget {
  const _CategoryBreakdown({required this.data, required this.total});

  final Map<String, double> data;
  final double total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final entries = data.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final fmt = NumberFormat.currency(symbol: AppConstants.currencySymbol);
    final palette = [
      AppColors.teal,
      AppColors.navyMid,
      AppColors.tealBright,
      AppColors.navy,
      AppColors.tealDeep,
    ];

    return AppCard(
      child: Column(
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.lg),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      AppIcons.forCategory(entries[i].key),
                      size: 18,
                      color: palette[i % palette.length],
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        entries[i].key,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      fmt.format(entries[i].value),
                      style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : entries[i].value / total,
                    minHeight: 8,
                    backgroundColor: scheme.surfaceContainerHighest,
                    color: palette[i % palette.length],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

