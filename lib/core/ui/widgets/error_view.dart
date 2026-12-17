import 'package:material_ui/material_ui.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/ui/theme/app_spacing.dart';
import 'package:pokedex_app/core/ui/widgets/centered_scroll.dart';
import 'package:pokedex_app/l10n/l10n.dart';

extension FailureMessage on Failure {
  String message(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      NetworkFailure() => l10n.errorNetwork,
      ServerFailure(:final statusCode) => l10n.errorServer(
        statusCode?.toString() ?? '-',
      ),
      NotFoundFailure() => l10n.errorNotFound,
      CacheFailure() => l10n.errorCache,
      UnknownFailure() => l10n.errorUnknown,
    };
  }

  IconData get icon => switch (this) {
    NetworkFailure() => Icons.wifi_off_rounded,
    NotFoundFailure() => Icons.search_off_rounded,
    ServerFailure() ||
    CacheFailure() ||
    UnknownFailure() => Icons.error_outline_rounded,
  };
}

class ErrorView extends StatelessWidget {
  const new({required this.failure, required this.onRetry, super.key});

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CenteredScroll(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Icon(
                  failure.icon,
                  size: 48,
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              failure.message(context),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
