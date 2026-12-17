import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/ui/theme/app_colors.dart';
import 'package:pokedex_app/core/ui/theme/app_radius.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/l10n/l10n.dart';

class OfflineBanner extends StatelessWidget {
  const new({this.onRetry, super.key});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.xs,
          AppSpacing.md,
          0,
        ),
        decoration: BoxDecoration(
          color: colors.offlineBanner,
          borderRadius: AppRadius.borderLg,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: 18,
                color: colors.onOfflineBanner,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.l10n.offlineBanner,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: colors.onOfflineBanner),
                ),
              ),
              if (onRetry != null)
                TextButton(
                  onPressed: onRetry,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.onOfflineBanner,
                  ),
                  child: Text(context.l10n.retry),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
