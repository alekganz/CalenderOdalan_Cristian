import 'package:flutter_test/flutter_test.dart';
import 'package:pengingat_odalan_pura/utils/validators.dart';

void main() {
  group('Validators - Skenario #12 (PRD 9.1)', () {
    test('validateNama menolak kosong, hanya spasi, terlalu pendek, dan terlalu panjang', () {
      expect(Validators.validateNama(null), 'Nama pura wajib diisi');
      expect(Validators.validateNama(''), 'Nama pura wajib diisi');
      expect(Validators.validateNama('   '), 'Nama pura wajib diisi');
      expect(Validators.validateNama('Ab'), 'Nama minimal 3 karakter');
      expect(Validators.validateNama('A' * 101), 'Nama maksimal 100 karakter');
      expect(Validators.validateNama('Pura Uluwatu'), isNull);
    });

    test('validateLokasi menolak kosong, hanya spasi, terlalu pendek, dan terlalu panjang', () {
      expect(Validators.validateLokasi(null), 'Lokasi wajib diisi');
      expect(Validators.validateLokasi(''), 'Lokasi wajib diisi');
      expect(Validators.validateLokasi('   '), 'Lokasi wajib diisi');
      expect(Validators.validateLokasi('Ab'), 'Lokasi minimal 3 karakter');
      expect(Validators.validateLokasi('A' * 151), 'Lokasi maksimal 150 karakter');
      expect(Validators.validateLokasi('Badung, Bali'), isNull);
    });

    test('validateTanggalAcuan menolak null dan tahun di luar rentang 1900-2100', () {
      expect(Validators.validateTanggalAcuan(null), 'Pilih tanggal odalan terakhir');
      expect(Validators.validateTanggalAcuan(DateTime(1899, 12, 31)), isNotNull);
      expect(Validators.validateTanggalAcuan(DateTime(2101, 1, 1)), isNotNull);
      expect(Validators.validateTanggalAcuan(DateTime(2026, 7, 30)), isNull);
    });
  });
}
