import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';

enum _StateViewType { empty, loading, error }

/// Widget reusable untuk menampilkan kondisi kosong, memuat, dan error.
class StateView extends StatelessWidget {
  final _StateViewType _type;
  final String? title;
  final String? message;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  const StateView.empty({
    super.key,
    required String this.message,
    this.title,
    this.icon = Icons.temple_hindu_outlined,
    this.actionLabel,
    this.onAction,
  }) : _type = _StateViewType.empty;

  const StateView.loading({
    super.key,
    this.message = 'Memuat data pura...',
  })  : _type = _StateViewType.loading,
        title = null,
        icon = null,
        actionLabel = null,
        onAction = null;

  const StateView.error({
    super.key,
    required String this.message,
    this.title = 'Terjadi Kesalahan',
    this.icon = Icons.error_outline,
    this.actionLabel = 'Coba Lagi',
    this.onAction,
  }) : _type = _StateViewType.error;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (_type == _StateViewType.loading) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                color: AppColors.terracottaCoral,
              ),
              if (message != null) ...[
                const SizedBox(height: AppSpacing.lg),
                Text(
                  message!,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      );
    }

    final isError = _type == _StateViewType.error;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isError
                    ? AppColors.softPeachTint
                    : AppColors.surfaceContainerLow,
                borderRadius: AppRadius.full,
              ),
              child: Icon(
                icon,
                size: 32,
                color: isError
                    ? AppColors.error
                    : AppColors.terracottaDeep,
              ),
            ),
            if (title != null) ...[
              const SizedBox(height: AppSpacing.lg),
              Text(
                title!,
                style: textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
            if (message != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                message!,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
