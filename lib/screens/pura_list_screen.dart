import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/providers/pura_provider.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';
import 'package:pengingat_odalan_pura/widgets/pura_card.dart';
import 'package:pengingat_odalan_pura/widgets/search_field.dart';
import 'package:pengingat_odalan_pura/widgets/state_view.dart';
import 'package:provider/provider.dart';

class PuraListScreen extends StatefulWidget {
  const PuraListScreen({super.key});

  @override
  State<PuraListScreen> createState() => _PuraListScreenState();
}

class _PuraListScreenState extends State<PuraListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = context.read<PuraProvider>();
      if (provider.semua.isEmpty && !provider.isLoading) {
        provider.load();
      }
    });
  }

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
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Consumer<PuraProvider>(
          builder: (context, provider, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageMargin,
                    AppSpacing.lg,
                    AppSpacing.pageMargin,
                    AppSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Daftar Pura', style: textTheme.headlineLarge),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Diurutkan dari odalan terdekat',
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SearchField(
                        value: provider.query,
                        onChanged: provider.setQuery,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _buildBody(context, provider),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, PuraProvider provider) {
    if (provider.isLoading) {
      return const StateView.loading();
    }

    if (provider.error != null) {
      return StateView.error(
        message: provider.error!,
        onAction: provider.load,
      );
    }

    if (provider.semua.isEmpty) {
      return StateView.empty(
        message: 'Belum ada pura. Tambahkan pura pertama Anda',
        actionLabel: 'Tambah Pura',
        onAction: () => context.push('/pura/baru'),
      );
    }

    final daftar = provider.daftarTampil;
    if (daftar.isEmpty) {
      return const StateView.empty(
        icon: Icons.search_off_outlined,
        message: 'Pura tidak ditemukan',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageMargin,
        AppSpacing.xs,
        AppSpacing.pageMargin,
        AppSpacing.bottomSafePadding,
      ),
      itemCount: daftar.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final pura = daftar[index];
        final info = provider.getOdalanInfo(pura);

        return PuraCard(
          pura: pura,
          odalanInfo: info,
          onTap: () {
            if (pura.id != null) {
              context.push('/pura/${pura.id}');
            }
          },
          onEdit: () {
            if (pura.id != null) {
              context.push('/pura/${pura.id}/edit');
            }
          },
          onDelete: () => _confirmDelete(context, pura),
        );
      },
    );
  }
}
