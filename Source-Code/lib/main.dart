import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'data/app_state.dart';
import 'data/transaction_repository.dart';
import 'features/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState(TransactionRepository());
  runApp(CashoraApp(state: state));
}

class CashoraApp extends StatefulWidget {
  const CashoraApp({super.key, required this.state});

  final AppState state;

  @override
  State<CashoraApp> createState() => _CashoraAppState();
}

class _CashoraAppState extends State<CashoraApp> {
  @override
  void initState() {
    super.initState();
    widget.state.load();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: widget.state,
      child: AnimatedBuilder(
        animation: widget.state,
        builder: (context, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: widget.state.themeMode,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}

