import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/models/odalan_info.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';

/// Badge status / hitung mundur menuju odalan berikutnya.
class CountdownBadge extends StatelessWidget {
  final OdalanInfo info;

  const CountdownBadge({
    super.key,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color textColor;
    final String label;

    if (info.isHariIni) {
      backgroundColor = AppColors.terracottaCoral;
      textColor = AppColors.onPrimary;
      label = 'Hari Ini';
    } else if (info.sisaHari <= 14) {
      backgroundColor = AppColors.softPeach;
      textColor = AppColors.onSoftPeach;
      label = '${info.sisaHari} hari lagi';
    } else {
      backgroundColor = AppColors.surfaceContainerLow;
      textColor = AppColors.onSurfaceVariant;
      label = '${info.sisaHari} hari lagi';
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadius.full,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: textColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
      ),
    );
  }
}
