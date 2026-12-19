import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/providers/pura_provider.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';
import 'package:pengingat_odalan_pura/utils/date_utils.dart';
import 'package:pengingat_odalan_pura/widgets/state_view.dart';
import 'package:provider/provider.dart';

class PuraDetailScreen extends StatelessWidget {
  final int puraId;

  const PuraDetailScreen({
    super.key,
    required this.puraId,
  });

  Future<void> _confirmDelete(BuildContext context, Pura pura) async {
    final id = pura.id;
    if (id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Pura'),
        content: Text(
          'Apakah Anda yakin ingin menghapus "${pura.nama}" dari daftar pengingat?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final success = await context.read<PuraProvider>().hapus(id);
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? '"${pura.nama}" berhasil dihapus'
              : 'Gagal menghapus "${pura.nama}"',
        ),
      ),
    );

    if (success) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final provider = context.watch<PuraProvider>();
    final pura = provider.getById(puraId);

    if (pura == null) {
      return Scaffold(
        body: SafeArea(
          child: StateView.empty(
            icon: Icons.search_off_outlined,
            title: 'Data Tidak Ditemukan',
            message: 'Data pura tidak ditemukan',
            actionLabel: 'Kembali',
            onAction: () => context.pop(),
          ),
        ),
      );
    }

    final info = provider.getOdalanInfo(pura);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.md,
            AppSpacing.pageMargin,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top bar
              Row(
                children: [
                  _CircleActionButton(
                    icon: Icons.arrow_back,
                    tooltip: 'Kembali',
                    onPressed: () => context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      'Detail Pura',
                      style: textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  _CircleActionButton(
                    icon: Icons.edit_outlined,
                    tooltip: 'Ubah pura',
                    onPressed: () => context.push('/pura/${pura.id}/edit'),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _CircleActionButton(
                    icon: Icons.delete_outline,
                    tooltip: 'Hapus pura',
                    iconColor: AppColors.error,
                    onPressed: () => _confirmDelete(context, pura),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              // Hero Countdown Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: AppColors.cardSurface,
                  borderRadius: const BorderRadius.all(Radius.circular(24)),
                  border: Border.all(color: AppColors.subtleBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      pura.nama,
                      style: textTheme.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: AppColors.mutedText,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Flexible(
                          child: Text(
                            pura.lokasi,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.mutedText,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    if (info.isHariIni)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xl,
                          vertical: AppSpacing.md,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.softPeach,
                          borderRadius: AppRadius.full,
                        ),
                        child: Text(
                          'Hari Ini',
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.onSoftPeach,
                          ),
                        ),
                      )
                    else
                      Column(
                        children: [
                          Text(
                            '${info.sisaHari}',
                            style: AppTheme.monoSm.copyWith(
                              fontSize: 56,
                              height: 1.05,
                              fontWeight: FontWeight.w700,
                              color: AppColors.terracottaCoral,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'hari lagi',
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.terracottaCoral,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Info List Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      _InfoRow(
                        icon: Icons.event_available_outlined,
                        label: 'Odalan Berikutnya',
                        value: AppDateUtils.formatIndonesianDate(
                          info.tanggalBerikutnya,
                        ),
                      ),
                      const Divider(),
                      _InfoRow(
                        icon: Icons.history_outlined,
                        label: 'Tanggal Acuan Terakhir',
                        value: AppDateUtils.formatIndonesianDate(
                          pura.tanggalAcuan,
                        ),
                      ),
                      const Divider(),
                      _InfoRow(
                        icon: Icons.repeat,
                        label: 'Siklus Pengulangan',
                        value: '${provider.calculator.siklusHari} hari (Pawukon)',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Bottom Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/pura/${pura.id}/edit'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.onSurface,
                        side: const BorderSide(color: AppColors.charcoalNav),
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.md,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md + 2,
                        ),
                      ),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Ubah Data'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () => _confirmDelete(context, pura),
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.softPeach,
                        foregroundColor: AppColors.terracottaDeep,
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.md,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md + 2,
                        ),
                      ),
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: const Text('Hapus'),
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

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color iconColor;

  const _CircleActionButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.iconColor = AppColors.onSurface,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: AppColors.cardSurface,
          shape: const CircleBorder(
            side: BorderSide(color: AppColors.subtleBorder),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Icon(icon, size: 20, color: iconColor),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.softPeachTint,
              borderRadius: AppRadius.md,
            ),
            child: Icon(
              icon,
              size: 18,
              color: AppColors.terracottaCoral,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: textTheme.bodySmall),
                const SizedBox(height: 2),
                Text(value, style: textTheme.titleSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
