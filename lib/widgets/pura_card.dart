import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/models/odalan_info.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';
import 'package:pengingat_odalan_pura/utils/date_utils.dart';
import 'package:pengingat_odalan_pura/widgets/countdown_badge.dart';

enum _PuraCardAction { edit, delete }

/// Kartu daftar pura sesuai Design System (flat bordered elevation, radius 20px).
class PuraCard extends StatelessWidget {
  final Pura pura;
  final OdalanInfo odalanInfo;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const PuraCard({
    super.key,
    required this.pura,
    required this.odalanInfo,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Indikator aksen vertikal di sisi kiri saat odalan hari ini atau dekat.
              Container(
                width: 4,
                height: 44,
                margin: const EdgeInsets.only(right: AppSpacing.md, top: 2),
                decoration: BoxDecoration(
                  color: odalanInfo.isHariIni || odalanInfo.sisaHari <= 14
                      ? AppColors.terracottaCoral
                      : AppColors.subtleBorder,
                  borderRadius: AppRadius.full,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            pura.nama,
                            style: textTheme.titleMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        CountdownBadge(info: odalanInfo),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            pura.lokasi,
                            style: textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        const Icon(
                          Icons.event_outlined,
                          size: 14,
                          color: AppColors.terracottaDeep,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            'Odalan: ${AppDateUtils.formatIndonesianDate(odalanInfo.tanggalBerikutnya)}',
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.onSurface,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<_PuraCardAction>(
                tooltip: 'Opsi pura',
                icon: const Icon(
                  Icons.more_vert,
                  color: AppColors.onSurfaceVariant,
                ),
                constraints: const BoxConstraints(minWidth: 140),
                onSelected: (action) {
                  switch (action) {
                    case _PuraCardAction.edit:
                      onEdit();
                    case _PuraCardAction.delete:
                      onDelete();
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: _PuraCardAction.edit,
                    child: Row(
                      children: [
                        Icon(Icons.edit_outlined, size: 18),
                        SizedBox(width: AppSpacing.sm),
                        Text('Ubah'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: _PuraCardAction.delete,
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: AppColors.error,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          'Hapus',
                          style: TextStyle(color: AppColors.error),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
