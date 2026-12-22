import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../core/constants/app_constants.dart';
import '../data/app_state.dart';
import '../models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction, this.showDelete = false});

  final TransactionModel transaction;
  final bool showDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isIncome = transaction.type == TransactionType.income;
    final color = isIncome ? Colors.green.shade700 : Colors.red.shade700;
    final fmt = NumberFormat.currency(symbol: AppConstants.currencySymbol);
    final dateFmt = DateFormat('MMM d, yyyy');

    final tile = Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(_iconFor(transaction.category, isIncome), color: color, size: 20),
        ),
        title: Text(transaction.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${transaction.category} • ${dateFmt.format(transaction.date)}'),
        trailing: Text(
          '${isIncome ? '+' : '-'}${fmt.format(transaction.amount)}',
          style: theme.textTheme.bodyLarge?.copyWith(color: color, fontWeight: FontWeight.w700),
        ),
      ),
    );

    if (!showDelete) return tile;

    return Dismissible(
      key: ValueKey(transaction.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(color: Colors.red.shade400, borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        AppStateScope.of(context).deleteTransaction(transaction.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Deleted "${transaction.title}"')),
        );
      },
      child: tile,
    );
  }

  IconData _iconFor(String category, bool isIncome) {
    if (isIncome) return Icons.trending_up;
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'bills':
        return Icons.receipt;
      case 'transport':
        return Icons.directions_car;
      case 'shopping':
        return Icons.shopping_bag;
      case 'health':
        return Icons.favorite;
      default:
        return Icons.payments;
    }
  }
}

