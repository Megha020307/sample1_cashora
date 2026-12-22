import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/transaction_model.dart';

class TransactionRepository {
  Future<List<TransactionModel>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.transactionsKey);
    if (raw == null || raw.isEmpty) return _seed();
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => TransactionModel.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> save(List<TransactionModel> items) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(AppConstants.transactionsKey, raw);
  }

  List<TransactionModel> _seed() {
    final now = DateTime.now();
    return [
      TransactionModel(
        id: 't1',
        title: 'Salary',
        amount: 3200,
        type: TransactionType.income,
        category: 'Salary',
        date: DateTime(now.year, now.month, 1),
        note: 'Monthly paycheck',
      ),
      TransactionModel(
        id: 't2',
        title: 'Groceries',
        amount: 86.40,
        type: TransactionType.expense,
        category: 'Food',
        date: now.subtract(const Duration(days: 1)),
        note: 'Supermarket',
      ),
      TransactionModel(
        id: 't3',
        title: 'Electric bill',
        amount: 120.00,
        type: TransactionType.expense,
        category: 'Bills',
        date: now.subtract(const Duration(days: 3)),
      ),
      TransactionModel(
        id: 't4',
        title: 'Freelance',
        amount: 450.00,
        type: TransactionType.income,
        category: 'Freelance',
        date: now.subtract(const Duration(days: 5)),
      ),
    ]..sort((a, b) => b.date.compareTo(a.date));
  }
}

