import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../core/theme/app_spacing.dart';
import '../data/app_state.dart';
import '../models/transaction_model.dart';
import 'app_card.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    this.showDelete = false,
    this.onTap,
  });

  final TransactionModel transaction;
  final bool showDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final isIncome = transaction.type == TransactionType.income;
    final color = isIncome
        ? (isDark ? AppColors.tealBright : AppColors.income)
        : (isDark ? const Color(0xFFFF9DA6) : AppColors.expense);
    final softBackground = isIncome
        ? (isDark ? AppColors.tealDark : AppColors.incomeSoft)
        : (isDark ? Color(0xFF5A2733) : AppColors.expenseSoft);
    final fmt = NumberFormat.currency(symbol: AppConstants.currencySymbol);
    final dateFmt = DateFormat('MMM d, yyyy');

    final tile = AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      onTap: onTap,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        visualDensity: VisualDensity.comfortable,
        leading: CircleAvatar(
          radius: 22,
          backgroundColor: softBackground,
          child: Icon(
            AppIcons.forCategory(transaction.category, isIncome: isIncome),
            color: color,
            size: 20,
          ),
        ),
        title: Text(
          transaction.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          '${transaction.category}  •  ${dateFmt.format(transaction.date)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        trailing: Text(
          '${isIncome ? '+' : '-'}${fmt.format(transaction.amount)}',
          style: theme.textTheme.titleSmall?.copyWith(color: color, fontWeight: FontWeight.w800),
        ),
      ),
    );

    if (!showDelete) return tile;

    return AnimatedSwitcher(
      duration: AppMotion.medium,
      child: Dismissible(
        key: ValueKey(transaction.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: AppSpacing.xl),
          margin: const EdgeInsets.only(bottom: AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.expense,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: const Icon(AppIcons.delete, color: AppColors.white),
        ),
        confirmDismiss: (_) async {
          return await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Delete transaction?'),
              content: Text('Remove "${transaction.title}" from your records?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Delete'),
                ),
              ],
            ),
          );
        },
        onDismissed: (_) {
          AppStateScope.of(context).deleteTransaction(transaction.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Deleted "${transaction.title}"')),
          );
        },
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: tile,
        ),
      ),
    );
  }
}
