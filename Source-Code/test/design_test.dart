import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cashora/core/theme/app_colors.dart';
import 'package:cashora/core/theme/app_spacing.dart';
import 'package:cashora/core/theme/app_theme.dart';
import 'package:cashora/core/theme/app_typography.dart';
import 'package:cashora/data/app_state.dart';
import 'package:cashora/data/transaction_repository.dart';
import 'package:cashora/main.dart';

Future<AppState> _loadedState() async {
  final state = AppState(TransactionRepository());
  await state.load();
  return state;
}

void _setSurface(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Finder _navTo(WidgetTester tester, String label) => find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text(label),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Design system', () {
    test('light and dark themes use Material 3 with navy, teal and white', () {
      final light = AppTheme.light();
      final dark = AppTheme.dark();

      expect(light.useMaterial3, isTrue);
      expect(dark.useMaterial3, isTrue);

      expect(light.colorScheme.primary, AppColors.teal);
      expect(light.colorScheme.secondary, AppColors.navy);
      expect(light.colorScheme.surface, AppColors.white);
      expect(light.colorScheme.onSurface, AppColors.navyDark);

      expect(dark.colorScheme.surface, AppColors.navyDark);
      expect(dark.colorScheme.primary, AppColors.tealBright);

      expect(light.textTheme.titleLarge?.fontWeight, FontWeight.w700);
      expect(dark.textTheme.labelLarge?.fontWeight, FontWeight.w700);
      expect(light.appBarTheme.scrolledUnderElevation, 0);
      expect(light.cardTheme.shape, isA<RoundedRectangleBorder>());
      expect(light.pageTransitionsTheme.builders.containsKey(TargetPlatform.android), isTrue);
      expect(light.textTheme.headlineSmall?.fontWeight, FontWeight.w700);
      expect(AppTypography.textTheme(light.colorScheme, Brightness.light).displaySmall?.fontWeight,
          FontWeight.w700);
    });

    test('spacing and breakpoints are consistent', () {
      expect(AppSpacing.xs, 4);
      expect(AppSpacing.sm, 8);
      expect(AppSpacing.md, 12);
      expect(AppSpacing.lg, 16);
      expect(AppSpacing.xxl, 24);
      expect(AppBreakpoints.compactMax, 599);
      expect(AppBreakpoints.mediumMax, 839);
    });
  });

  group('Responsive UI across Android screen sizes', () {
    for (final entry in {
      'small phone 360x640': const Size(360, 640),
      'phone 393x851': const Size(393, 851),
      'large phone 411x915': const Size(411, 915),
      'tablet 768x1024': const Size(768, 1024),
      'landscape tablet 1280x800': const Size(1280, 800),
    }.entries) {
      testWidgets('renders dashboard, transactions and settings on ${entry.key}', (tester) async {
        _setSurface(tester, entry.value);
        final state = await _loadedState();
        await tester.pumpWidget(CashoraApp(state: state));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('TOTAL BALANCE'), findsOneWidget);
        expect(find.byType(NavigationBar), findsOneWidget);

        await tester.tap(_navTo(tester, 'Transactions'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(SegmentedButton<String>), findsWidgets);

        await tester.tap(_navTo(tester, 'Settings'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Appearance'), findsOneWidget);
      });
    }
  });

  group('Interactions and transitions', () {
    testWidgets('adds a transaction and updates the balance', (tester) async {
      _setSurface(tester, const Size(393, 851));
      final state = await _loadedState();
      await tester.pumpWidget(CashoraApp(state: state));
      await tester.pumpAndSettle();

      final initialBalance = state.balance;
      await tester.tap(_navTo(tester, 'Transactions'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(find.text('Add transaction'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextFormField, 'Title'), 'Design review');
      await tester.enterText(find.widgetWithText(TextFormField, 'Amount'), '25.50');
      await tester.ensureVisible(find.text('Save transaction'));
      await tester.tap(find.text('Save transaction'));
      await tester.pumpAndSettle();

      expect(find.text('Design review'), findsOneWidget);
      expect(state.balance, initialBalance - 25.50);
    });

    testWidgets('switches theme mode in settings', (tester) async {
      _setSurface(tester, const Size(393, 851));
      final state = await _loadedState();
      await tester.pumpWidget(CashoraApp(state: state));
      await tester.pumpAndSettle();

      await tester.tap(_navTo(tester, 'Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      expect(state.themeMode, ThemeMode.dark);
      final context = tester.element(find.byType(Scaffold));
      expect(Theme.of(context).colorScheme.surface, AppColors.navyDark);
    });
  });
}

