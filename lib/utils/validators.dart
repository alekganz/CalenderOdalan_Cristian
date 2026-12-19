/// Validator form Tambah/Ubah Pura sesuai PRD bagian 7.4.
abstract final class Validators {
  static String? validateNama(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Nama pura wajib diisi';
    }
    if (trimmed.length < 3) {
      return 'Nama minimal 3 karakter';
    }
    if (trimmed.length > 100) {
      return 'Nama maksimal 100 karakter';
    }
    return null;
  }

  static String? validateLokasi(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Lokasi wajib diisi';
    }
    if (trimmed.length < 3) {
      return 'Lokasi minimal 3 karakter';
    }
    if (trimmed.length > 150) {
      return 'Lokasi maksimal 150 karakter';
    }
    return null;
  }

  static String? validateTanggalAcuan(DateTime? value) {
    if (value == null) {
      return 'Pilih tanggal odalan terakhir';
    }
    if (value.year < 1900 || value.year > 2100) {
      return 'Tahun harus antara 1900 sampai 2100';
    }
    return null;
  }
}
