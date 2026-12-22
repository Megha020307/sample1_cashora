import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_icons.dart';
import '../../data/app_state.dart';
import '../../widgets/app_page_transition.dart';
import '../dashboard/dashboard_screen.dart';
import '../settings/settings_screen.dart';
import '../transactions/transactions_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final pages = [
      DashboardScreen(onViewAll: () => _select(1)),
      TransactionsScreen(onAdd: _openAddSheet),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        child: AppPageTransition(
          switchKey: ValueKey('page_$_index'),
          child: state.loaded
              ? pages[_index]
              : const Center(child: CircularProgressIndicator()),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: const [
          NavigationDestination(
            icon: Icon(AppIcons.dashboardOutlined),
            selectedIcon: Icon(AppIcons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.transactionsOutlined),
            selectedIcon: Icon(AppIcons.transactions),
            label: 'Transactions',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.settingsOutlined),
            selectedIcon: Icon(AppIcons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  void _select(int index) {
    if (_index == index) return;
    setState(() => _index = index);
  }

  void _openAddSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const AddTransactionSheet(),
    );
  }
}
