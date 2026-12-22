import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../data/app_state.dart';
import '../../widgets/summary_card.dart';
import '../../widgets/transaction_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onViewAll});

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final fmt = NumberFormat.currency(symbol: AppConstants.currencySymbol);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Cashora', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text('Your money, at a glance.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        const SizedBox(height: 20),
        SummaryCard(
          label: 'Total Balance',
          value: fmt.format(state.balance),
          icon: Icons.account_balance_wallet,
          color: theme.colorScheme.primaryContainer,
          onColor: theme.colorScheme.onPrimaryContainer,
          large: true,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SummaryCard(
                label: 'Income',
                value: fmt.format(state.totalIncome),
                icon: Icons.arrow_downward,
                color: Colors.green.withValues(alpha: 0.15),
                onColor: Colors.green.shade700,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryCard(
                label: 'Expense',
                value: fmt.format(state.totalExpense),
                icon: Icons.arrow_upward,
                color: Colors.red.withValues(alpha: 0.12),
                onColor: Colors.red.shade700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent transactions', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            TextButton(onPressed: onViewAll, child: const Text('View all')),
          ],
        ),
        const SizedBox(height: 8),
        if (state.recentTransactions.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(Icons.savings_outlined, size: 48, color: theme.colorScheme.outline),
                  const SizedBox(height: 8),
                  Text('No transactions yet', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text('Add your first transaction from the Transactions tab.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
          )
        else
          ...state.recentTransactions.map((t) => TransactionTile(transaction: t)),
        const SizedBox(height: 16),
        if (state.expenseByCategory.isNotEmpty) ...[
          Text('Spending by category', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          _CategoryBreakdown(data: state.expenseByCategory, total: state.totalExpense),
        ],
      ],
    );
  }
}

class _CategoryBreakdown extends StatelessWidget {
  const _CategoryBreakdown({required this.data, required this.total});
  final Map<String, double> data;
  final double total;

  @override
  Widget build(BuildContext context) {
    final entries = data.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final fmt = NumberFormat.currency(symbol: AppConstants.currencySymbol);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: entries.map((e) {
            final pct = total == 0 ? 0.0 : e.value / total;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key, style: Theme.of(context).textTheme.bodyMedium),
                      Text(fmt.format(e.value), style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(value: pct, minHeight: 8),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

