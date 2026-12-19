import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/models/odalan_info.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/providers/pura_provider.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';
import 'package:pengingat_odalan_pura/utils/date_utils.dart';
import 'package:pengingat_odalan_pura/utils/validators.dart';
import 'package:provider/provider.dart';

class PuraFormScreen extends StatefulWidget {
  final int? puraId;

  const PuraFormScreen({
    super.key,
    this.puraId,
  });

  bool get isEditMode => puraId != null;

  @override
  State<PuraFormScreen> createState() => _PuraFormScreenState();
}

class _PuraFormScreenState extends State<PuraFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _lokasiController = TextEditingController();

  DateTime? _tanggalAcuan;
  String? _tanggalError;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.puraId != null) {
      final existing = context.read<PuraProvider>().getById(widget.puraId!);
      if (existing != null) {
        _namaController.text = existing.nama;
        _lokasiController.text = existing.lokasi;
        _tanggalAcuan = existing.tanggalAcuan;
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _lokasiController.dispose();
    super.dispose();
  }

  Future<void> _pickTanggalAcuan() async {
    final now = DateTime.now();
    final initial = _tanggalAcuan ?? now;

    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(initial.year, initial.month, initial.day),
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime(2100, 12, 31),
      helpText: 'Pilih Tanggal Acuan Odalan',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );

    if (picked != null) {
      setState(() {
        _tanggalAcuan = AppDateUtils.normalizeUtc(picked);
        _tanggalError = null;
      });
    }
  }

  Future<void> _submit() async {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    final dateErr = Validators.validateTanggalAcuan(_tanggalAcuan);

    setState(() {
      _tanggalError = dateErr;
    });

    if (!isFormValid || dateErr != null) {
      return;
    }

    setState(() => _isSaving = true);

    final provider = context.read<PuraProvider>();
    final pura = Pura(
      id: widget.puraId,
      nama: _namaController.text.trim(),
      lokasi: _lokasiController.text.trim(),
      tanggalAcuan: _tanggalAcuan!,
    );

    final success = widget.isEditMode
        ? await provider.ubah(pura)
        : await provider.tambah(pura);

    if (!mounted) return;
    setState(() => _isSaving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? (widget.isEditMode
                  ? 'Data pura berhasil diperbarui'
                  : 'Pura baru berhasil ditambahkan')
              : (provider.error ?? 'Gagal menyimpan data pura'),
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
    final calculator = context.read<PuraProvider>().calculator;
    final OdalanInfo? previewInfo = _tanggalAcuan != null
        ? calculator.hitungInfo(_tanggalAcuan!, DateTime.now())
        : null;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.md,
                AppSpacing.pageMargin,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Tooltip(
                    message: 'Tutup',
                    child: Material(
                      color: AppColors.cardSurface,
                      shape: const CircleBorder(
                        side: BorderSide(color: AppColors.subtleBorder),
                      ),
                      child: InkWell(
                        onTap: () => context.pop(),
                        customBorder: const CircleBorder(),
                        child: const SizedBox(
                          width: 44,
                          height: 44,
                          child: Icon(
                            Icons.close,
                            size: 20,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      widget.isEditMode ? 'Ubah Pura' : 'Tambah Pura',
                      style: textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),

            // Form body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageMargin,
                  AppSpacing.md,
                  AppSpacing.pageMargin,
                  AppSpacing.xl,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Nama Pura', style: textTheme.labelLarge),
                      const SizedBox(height: AppSpacing.sm),
                      TextFormField(
                        controller: _namaController,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          hintText: 'Contoh: Pura Besakih',
                        ),
                        validator: Validators.validateNama,
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      Text('Lokasi', style: textTheme.labelLarge),
                      const SizedBox(height: AppSpacing.sm),
                      TextFormField(
                        controller: _lokasiController,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          hintText: 'Desa, Kecamatan, Kabupaten',
                        ),
                        validator: Validators.validateLokasi,
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      // Grouped settings card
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
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.sm,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today_outlined,
                                      size: 20,
                                      color: AppColors.terracottaCoral,
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(
                                      child: Text(
                                        'Tanggal Acuan',
                                        style: textTheme.titleSmall,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.sm),
                                    Material(
                                      color: AppColors.softPeach,
                                      borderRadius: AppRadius.md,
                                      child: InkWell(
                                        onTap: _pickTanggalAcuan,
                                        borderRadius: AppRadius.md,
                                        child: Container(
                                          constraints: const BoxConstraints(
                                            minHeight: 44,
                                          ),
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: AppSpacing.md,
                                            vertical: AppSpacing.sm,
                                          ),
                                          child: Text(
                                            _tanggalAcuan != null
                                                ? AppDateUtils
                                                    .formatIndonesianDate(
                                                    _tanggalAcuan!,
                                                  )
                                                : 'Pilih Tanggal',
                                            style: textTheme.labelMedium
                                                ?.copyWith(
                                              color: AppColors.onSoftPeach,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (_tanggalError != null)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 32,
                                    bottom: AppSpacing.sm,
                                  ),
                                  child: Text(
                                    _tanggalError!,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                              const Divider(),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.sm,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.repeat,
                                      size: 20,
                                      color: AppColors.terracottaCoral,
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(
                                      child: Text(
                                        'Siklus Odalan',
                                        style: textTheme.titleSmall,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppSpacing.md,
                                        vertical: AppSpacing.xs + 2,
                                      ),
                                      decoration: const BoxDecoration(
                                        color: AppColors.surfaceContainerLow,
                                        borderRadius: AppRadius.full,
                                      ),
                                      child: Text(
                                        '${calculator.siklusHari} Hari (Pawukon)',
                                        style: textTheme.labelMedium?.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      // Live Preview Card
                      if (previewInfo != null)
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: AppColors.softPeachTint,
                            borderRadius: AppRadius.card,
                            border: Border.all(color: AppColors.softPeach),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.event_available_outlined,
                                color: AppColors.terracottaCoral,
                                size: 22,
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Pratinjau Jadwal',
                                      style: textTheme.labelMedium?.copyWith(
                                        color: AppColors.terracottaDeep,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      'Odalan berikutnya: '
                                      '${AppDateUtils.formatIndonesianDate(previewInfo.tanggalBerikutnya)} '
                                      '(${previewInfo.isHariIni ? 'Hari Ini' : '${previewInfo.sisaHari} hari lagi'})',
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: AppColors.onSoftPeach,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom action bar
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.md,
                AppSpacing.pageMargin,
                AppSpacing.lg,
              ),
              decoration: const BoxDecoration(
                color: AppColors.warmBg,
                border: Border(top: BorderSide(color: AppColors.subtleBorder)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: _isSaving ? null : () => context.pop(),
                      style: TextButton.styleFrom(
                        backgroundColor: AppColors.surfaceContainerLow,
                        foregroundColor: AppColors.onSurface,
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.md,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md + 2,
                        ),
                      ),
                      child: const Text('Batal'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSaving ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.charcoalNav,
                        foregroundColor: AppColors.onCharcoalNav,
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.md,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md + 2,
                        ),
                      ),
                      child: Text(_isSaving ? 'Menyimpan...' : 'Simpan'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
