import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/app_state.dart';
import '../../models/transaction_model.dart';
import '../../widgets/app_brand_header.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_empty_state.dart';
import '../../widgets/app_section_header.dart';
import '../../widgets/responsive_layout.dart';
import '../../widgets/transaction_tile.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final items = state.transactions.where((t) {
      if (_filter == 'Income') return t.type == TransactionType.income;
      if (_filter == 'Expense') return t.type == TransactionType.expense;
      return true;
    }).toList();

    return Column(
      children: [
        ResponsiveContent(
          child: Padding(
            padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.md),
            child: AppBrandHeader(
              title: 'Transactions',
              subtitle: '${state.transactions.length} recorded entries',
              compact: true,
              trailing: AppButton(
                label: 'Add',
                icon: AppIcons.add,
                onPressed: widget.onAdd,
                variant: AppButtonVariant.tonal,
                compact: true,
              ),
            ),
          ),
        ),
        ResponsiveContent(
          child: _FilterBar(filter: _filter, onChange: (v) => setState(() => _filter = v)),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: AppMotion.medium,
            switchInCurve: AppMotion.easing,
            child: items.isEmpty
                ? AppEmptyState(
                    key: ValueKey('empty_$_filter'),
                    title: 'No transactions to show',
                    message: _filter == 'All'
                        ? 'Tap Add to record your first income or expense.'
                        : 'No $_filter entries yet. Try another filter.',
                    icon: AppIcons.transactionsOutlined,
                    actionLabel: _filter == 'All' ? 'Add transaction' : null,
                    onAction: _filter == 'All' ? widget.onAdd : null,
                  )
                : ListView.builder(
                    key: ValueKey('list_$_filter'),
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenPadding,
                      AppSpacing.sm,
                      AppSpacing.screenPadding,
                      AppSpacing.xxl,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, i) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: TransactionTile(transaction: items[i], showDelete: true),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.filter, required this.onChange});

  final String filter;
  final ValueChanged<String> onChange;

  @override
  Widget build(BuildContext context) {
    final isCompact = context.isCompact;
    final segmented = SegmentedButton<String>(
      segments: const [
        ButtonSegment(value: 'All', label: Text('All')),
        ButtonSegment(value: 'Income', label: Text('Income'), icon: Icon(AppIcons.income, size: 16)),
        ButtonSegment(value: 'Expense', label: Text('Expense'), icon: Icon(AppIcons.expense, size: 16)),
      ],
      selected: {filter},
      onSelectionChanged: (s) => onChange(s.first),
      showSelectedIcon: false,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: isCompact
          ? SizedBox(width: double.infinity, child: segmented)
          : Row(
              children: [
                Expanded(
                  child: AppSectionHeader(
                    title: 'Your ledger',
                    subtitle: 'Swipe left on an entry to remove it',
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                segmented,
              ],
            ),
    );
  }
}

class AddTransactionSheet extends StatefulWidget {
  const AddTransactionSheet({super.key});

  @override
  State<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends State<AddTransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  TransactionType _type = TransactionType.expense;
  String _category = 'Food';
  DateTime _date = DateTime.now();

  static const _categories = [
    'Food',
    'Bills',
    'Transport',
    'Shopping',
    'Health',
    'Salary',
    'Freelance',
    'Other',
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final theme = Theme.of(context);
    final isCompact = context.isCompact;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            isCompact ? AppSpacing.lg : AppSpacing.xxl,
            AppSpacing.lg,
            isCompact ? AppSpacing.lg : AppSpacing.xxl,
            AppSpacing.xxl + bottom,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Add transaction',
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(AppIcons.close),
                      tooltip: 'Close',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Record an income or an expense to keep your balance up to date.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                AnimatedContainer(
                  duration: AppMotion.short,
                  curve: AppMotion.easing,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: _type == TransactionType.income
                        ? AppColors.incomeSoft
                        : AppColors.expenseSoft,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: SegmentedButton<TransactionType>(
                    segments: const [
                      ButtonSegment(
                        value: TransactionType.expense,
                        label: Text('Expense'),
                        icon: Icon(AppIcons.expense),
                      ),
                      ButtonSegment(
                        value: TransactionType.income,
                        label: Text('Income'),
                        icon: Icon(AppIcons.income),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (s) => setState(() => _type = s.first),
                    showSelectedIcon: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ResponsiveGrid(
                  phoneColumns: 1,
                  tabletColumns: 2,
                  children: [
                    TextFormField(
                      controller: _titleCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        prefixIcon: Icon(Icons.edit_outlined),
                      ),
                      textCapitalization: TextCapitalization.sentences,
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
                    ),
                    TextFormField(
                      controller: _amountCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Amount',
                        prefixIcon: Icon(Icons.attach_money_rounded),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) {
                        final n = double.tryParse(v?.trim() ?? '');
                        if (n == null || n <= 0) return 'Enter a valid amount';
                        return null;
                      },
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _category,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        prefixIcon: Icon(Icons.category_outlined),
                      ),
                      items: _categories
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) => setState(() => _category = v ?? 'Other'),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Date',
                          prefixIcon: Icon(AppIcons.calendar),
                        ),
                        child: Text(DateFormat('MMM d, yyyy').format(_date)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  controller: _noteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Note (optional)',
                    prefixIcon: Icon(Icons.notes_outlined),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Cancel',
                        variant: AppButtonVariant.outlined,
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      flex: 2,
                      child: AppButton(
                        label: 'Save transaction',
                        icon: AppIcons.check,
                        onPressed: _save,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final tx = TransactionModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      amount: double.parse(_amountCtrl.text.trim()),
      type: _type,
      category: _category,
      date: _date,
      note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
    );
    AppStateScope.of(context).addTransaction(tx);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Transaction added')),
    );
  }
}
