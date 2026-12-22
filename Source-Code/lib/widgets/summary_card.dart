import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.onColor,
    this.large = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color onColor;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: color,
      child: Padding(
        padding: EdgeInsets.all(large ? 20 : 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: onColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: onColor, size: large ? 28 : 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: onColor.withValues(alpha: 0.85))),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: (large ? theme.textTheme.headlineSmall : theme.textTheme.titleLarge)
                        ?.copyWith(color: onColor, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String formatCurrency(double amount) => NumberFormat.currency(symbol: AppConstants.currencySymbol).format(amount);

