import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/core/constants/app_constants.dart';
import 'package:cashora/data/app_state.dart';
import 'package:cashora/data/transaction_repository.dart';
import 'package:cashora/main.dart';
import 'package:cashora/models/transaction_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App renders dashboard', (WidgetTester tester) async {
    final state = AppState(TransactionRepository());
    await state.load();
    await tester.pumpWidget(CashoraApp(state: state));
    await tester.pumpAndSettle();

    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text('TOTAL BALANCE'), findsOneWidget);
    expect(find.text('Transactions'), findsWidgets);
  });

  test('Transaction model serializes and deserializes', () {
    final tx = TransactionModel(
      id: '1',
      title: 'Coffee',
      amount: 4.5,
      type: TransactionType.expense,
      category: 'Food',
      date: DateTime(2026, 1, 2),
      note: 'Latte',
    );
    final json = tx.toJson();
    final restored = TransactionModel.fromJson(json);
    expect(restored.id, tx.id);
    expect(restored.title, tx.title);
    expect(restored.amount, tx.amount);
    expect(restored.type, tx.type);
    expect(restored.category, tx.category);
    expect(restored.note, tx.note);
  });
}

