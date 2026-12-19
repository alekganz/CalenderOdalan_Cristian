import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.lg,
            AppSpacing.pageMargin,
            AppSpacing.bottomSafePadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Tentang', style: textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Informasi aplikasi dan pengembang',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.lg),

              // Kartu Profil Aplikasi
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              color: AppColors.softPeach,
                              borderRadius: AppRadius.lg,
                            ),
                            child: const Icon(
                              Icons.temple_hindu_outlined,
                              color: AppColors.terracottaDeep,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pengingat Odalan Pura',
                                  style: textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Versi 1.0.0',
                                  style: AppTheme.monoSm.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Aplikasi pencatat jadwal odalan pura berdasarkan siklus '
                        '210 hari (satu siklus Pawukon). Masukkan satu tanggal '
                        'acuan odalan, dan aplikasi akan menghitung jadwal '
                        'berikutnya, hitung mundur hari, serta menandainya di '
                        'kalender bulanan secara otomatis.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Kartu Identitas Pengembang
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.md,
                          bottom: AppSpacing.xs,
                        ),
                        child: Text(
                          'Identitas Pengembang',
                          style: textTheme.titleMedium,
                        ),
                      ),
                      const _DeveloperRow(
                        label: 'Nama',
                        value: 'I Putu Gede Cristian Redita',
                      ),
                      const Divider(),
                      const _DeveloperRow(
                        label: 'NIM',
                        value: '2401020037',
                      ),
                      const Divider(),
                      const _DeveloperRow(
                        label: 'Kelas',
                        value: 'TI PAGI2 (Kelas B)',
                      ),
                      const Divider(),
                      const _DeveloperRow(
                        label: 'Mata Kuliah',
                        value: 'Pemrograman Mobile (IF23P1903)',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeveloperRow extends StatelessWidget {
  final String label;
  final String value;

  const _DeveloperRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.bodySmall),
          const SizedBox(height: 2),
          Text(value, style: textTheme.titleSmall),
        ],
      ),
    );
  }
}
