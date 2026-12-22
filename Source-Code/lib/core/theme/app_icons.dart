import 'package:material_ui/material_ui.dart';

abstract final class AppIcons {
  static const IconData dashboard = Icons.dashboard_rounded;
  static const IconData dashboardOutlined = Icons.dashboard_outlined;
  static const IconData transactions = Icons.receipt_long_rounded;
  static const IconData transactionsOutlined = Icons.receipt_long_outlined;
  static const IconData settings = Icons.settings_rounded;
  static const IconData settingsOutlined = Icons.settings_outlined;
  static const IconData add = Icons.add_rounded;
  static const IconData wallet = Icons.account_balance_wallet_rounded;
  static const IconData income = Icons.south_west_rounded;
  static const IconData expense = Icons.north_east_rounded;
  static const IconData about = Icons.info_outline_rounded;
  static const IconData appearance = Icons.palette_outlined;
  static const IconData storage = Icons.lock_outline_rounded;
  static const IconData calendar = Icons.calendar_today_outlined;
  static const IconData close = Icons.close_rounded;
  static const IconData check = Icons.check_rounded;
  static const IconData delete = Icons.delete_outline_rounded;
  static const IconData empty = Icons.pie_chart_outline_rounded;
  static const IconData viewAll = Icons.arrow_forward_rounded;
  static const IconData lightMode = Icons.light_mode_outlined;
  static const IconData darkMode = Icons.dark_mode_outlined;
  static const IconData autoMode = Icons.brightness_auto_outlined;
  static const IconData brand = Icons.hub_rounded;

  static IconData forCategory(String category, {bool isIncome = false}) {
    if (isIncome) return income;
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant_rounded;
      case 'bills':
        return Icons.bolt_rounded;
      case 'transport':
        return Icons.directions_car_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'health':
        return Icons.favorite_rounded;
      case 'salary':
      case 'freelance':
        return income;
      default:
        return Icons.payments_rounded;
    }
  }
}
