import 'package:flutter_test/flutter_test.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';

void main() {
  group('Pura Model - Skenario #11 (PRD 9.1)', () {
    test('#11: Pura.toMap() lalu Pura.fromMap() menghasilkan objek identik', () {
      final puraAsli = Pura(
        id: 1,
        nama: 'Pura Besakih',
        lokasi: 'Karangasem, Bali',
        tanggalAcuan: DateTime(2026, 7, 30),
      );

      final map = puraAsli.toMap();
      expect(map['id'], 1);
      expect(map['nama'], 'Pura Besakih');
      expect(map['lokasi'], 'Karangasem, Bali');
      expect(map['tanggal_acuan'], '2026-07-30');

      final puraHasil = Pura.fromMap(map);
      expect(puraHasil, equals(puraAsli));
    });

    test('copyWith memperbarui field tertentu tanpa mengubah field lain', () {
      final pura = Pura(
        id: 2,
        nama: 'Pura Tanah Lot',
        lokasi: 'Tabanan',
        tanggalAcuan: DateTime(2026, 1, 1),
      );

      final updated = pura.copyWith(lokasi: 'Tabanan, Bali');
      expect(updated.id, 2);
      expect(updated.nama, 'Pura Tanah Lot');
      expect(updated.lokasi, 'Tabanan, Bali');
      expect(updated.tanggalAcuan, DateTime.utc(2026, 1, 1));
    });
  });
}
