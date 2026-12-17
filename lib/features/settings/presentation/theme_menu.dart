import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/features/settings/domain/app_theme_mode.dart';
import 'package:pokedex_app/features/settings/presentation/theme_cubit.dart';
import 'package:pokedex_app/l10n/l10n.dart';

/// App bar action to pick light, dark or the system theme.
class ThemeMenu extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ThemeCubit>();

    String label(AppThemeMode mode) => switch (mode) {
      AppThemeMode.system => l10n.themeSystem,
      AppThemeMode.light => l10n.themeLight,
      AppThemeMode.dark => l10n.themeDark,
    };

    IconData icon(AppThemeMode mode) => switch (mode) {
      AppThemeMode.system => Icons.brightness_auto_rounded,
      AppThemeMode.light => Icons.light_mode_rounded,
      AppThemeMode.dark => Icons.dark_mode_rounded,
    };

    return BlocBuilder<ThemeCubit, AppThemeMode>(
      builder: (context, current) {
        return PopupMenuButton<AppThemeMode>(
          tooltip: l10n.themeTooltip,
          icon: Icon(icon(current)),
          initialValue: current,
          onSelected: cubit.select,
          itemBuilder: (context) => [
            for (final mode in AppThemeMode.values)
              CheckedPopupMenuItem(
                value: mode,
                checked: mode == current,
                child: Row(
                  children: [
                    Icon(icon(mode), size: 20),
                    const SizedBox(width: 12),
                    Text(label(mode)),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
