import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../data/transaction_repository.dart';
import '../models/transaction_model.dart';

class AppState extends ChangeNotifier {
  AppState(this._repository);

  final TransactionRepository _repository;
  List<TransactionModel> _transactions = [];
  ThemeMode _themeMode = ThemeMode.system;
  bool _loaded = false;

  List<TransactionModel> get transactions => List.unmodifiable(_transactions);
  ThemeMode get themeMode => _themeMode;
  bool get loaded => _loaded;

  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0, (s, t) => s + t.amount);

  double get totalExpense => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0, (s, t) => s + t.amount);

  double get balance => totalIncome - totalExpense;

  List<TransactionModel> get recentTransactions =>
      _transactions.take(5).toList();

  Map<String, double> get expenseByCategory {
    final map = <String, double>{};
    for (final t in _transactions.where((t) => t.type == TransactionType.expense)) {
      map[t.category] = (map[t.category] ?? 0) + t.amount;
    }
    return map;
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final modeName = prefs.getString(AppConstants.themeModeKey);
    _themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.system,
    );
    _transactions = await _repository.load();
    _loaded = true;
    notifyListeners();
  }

  Future<void> addTransaction(TransactionModel tx) async {
    _transactions = [tx, ..._transactions]..sort((a, b) => b.date.compareTo(a.date));
    await _repository.save(_transactions);
    notifyListeners();
  }

  Future<void> deleteTransaction(String id) async {
    _transactions = _transactions.where((t) => t.id != id).toList();
    await _repository.save(_transactions);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.themeModeKey, mode.name);
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({super.key, required AppState notifier, required super.child})
      : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in context');
    return scope!.notifier!;
  }
}

