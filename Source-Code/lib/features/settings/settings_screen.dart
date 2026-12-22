import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/app_state.dart';
import '../../widgets/app_brand_header.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_section_header.dart';
import '../../widgets/responsive_layout.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isTablet = context.isTablet;

    final appearance = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSectionHeader(
            title: 'Appearance',
            subtitle: 'Choose light, dark, or system theme',
          ),
          const SizedBox(height: AppSpacing.lg),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text('System'), icon: Icon(AppIcons.autoMode)),
              ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(AppIcons.lightMode)),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(AppIcons.darkMode)),
            ],
            selected: {state.themeMode},
            onSelectionChanged: (s) => state.setThemeMode(s.first),
            showSelectedIcon: false,
          ),
        ],
      ),
    );

    final about = AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(AppIcons.about, color: AppColors.teal),
            title: Text('About Cashora', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
            subtitle: const Text('A simple personal finance tracker built with Flutter.'),
          ),
          const Divider(height: 1),
          const ListTile(
            leading: Icon(AppIcons.check, color: AppColors.teal),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
          const Divider(height: 1),
          const ListTile(
            leading: Icon(AppIcons.storage, color: AppColors.teal),
            title: Text('Data storage'),
            subtitle: Text('Your data is stored locally on this device.'),
          ),
        ],
      ),
    );

    return ListView(
      padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.xxl),
      children: [
        ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppBrandHeader(
                title: 'Settings',
                subtitle: 'Personalize your Cashora experience',
                compact: !isTablet,
              ),
              const SizedBox(height: AppSpacing.lg),
              isTablet
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: appearance),
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(child: about),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        appearance,
                        const SizedBox(height: AppSpacing.md),
                        about,
                      ],
                    ),
              const SizedBox(height: AppSpacing.xxl),
              Center(
                child: Text(
                  '$AppConstants.appName • Made with Flutter',
                  style: theme.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
