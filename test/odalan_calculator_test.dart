import 'package:flutter_test/flutter_test.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/services/odalan_calculator.dart';

void main() {
  const calculator = OdalanCalculator();

  group('OdalanCalculator - Skenario #1 sampai #10 (PRD 9.1)', () {
    test('#1 (Uji Dosen 1): Acuan 1 Jan 2026, hari ini 1 Jan 2026 -> Hari Ini (sisa 0)', () {
      final acuan = DateTime(2026, 1, 1);
      final today = DateTime(2026, 1, 1);

      expect(calculator.nextOdalan(acuan, today), DateTime.utc(2026, 1, 1));
      expect(calculator.daysUntil(acuan, today), 0);
      expect(calculator.isToday(acuan, today), isTrue);
    });

    test('#2 (Uji Dosen 2): Acuan 1 Jan 2026, hari ini 2 Jan 2026 -> 30 Jul 2026', () {
      final acuan = DateTime(2026, 1, 1);
      final today = DateTime(2026, 1, 2);

      expect(calculator.nextOdalan(acuan, today), DateTime.utc(2026, 7, 30));
      expect(calculator.daysUntil(acuan, today), 209);
      expect(calculator.isToday(acuan, today), isFalse);
    });

    test('#3 (Uji Dosen 3): Acuan 30 Jul 2026, hari ini 2 Jan 2026 -> 30 Jul 2026 (masa depan)', () {
      final acuan = DateTime(2026, 7, 30);
      final today = DateTime(2026, 1, 2);

      expect(calculator.nextOdalan(acuan, today), DateTime.utc(2026, 7, 30));
      expect(calculator.daysUntil(acuan, today), 209);
      expect(calculator.isToday(acuan, today), isFalse);
    });

    test('#4: Hari ini tepat k x 210 setelah acuan -> isToday true, sisa 0', () {
      final acuan = DateTime(2025, 1, 1);
      final today = DateTime.utc(2025, 1, 1).add(const Duration(days: 210 * 3));

      expect(calculator.nextOdalan(acuan, today), today);
      expect(calculator.daysUntil(acuan, today), 0);
      expect(calculator.isToday(acuan, today), isTrue);
    });

    test('#5: Sehari setelah odalan -> berikutnya +209 hari', () {
      final acuan = DateTime(2026, 1, 1);
      final today = DateTime(2026, 1, 2);

      expect(calculator.daysUntil(acuan, today), 209);
      expect(
        calculator.nextOdalan(acuan, today),
        DateTime.utc(2026, 1, 2).add(const Duration(days: 209)),
      );
    });

    test('#6: Sehari sebelum odalan -> sisa 1 hari', () {
      final acuan = DateTime(2026, 1, 1);
      final today = DateTime(2026, 7, 29);

      expect(calculator.nextOdalan(acuan, today), DateTime.utc(2026, 7, 30));
      expect(calculator.daysUntil(acuan, today), 1);
      expect(calculator.isToday(acuan, today), isFalse);
    });

    test('#7: Acuan sangat lama (tahun 2000) -> hasil >= hari ini dan selisih habis dibagi 210', () {
      final acuan = DateTime(2000, 1, 1);
      final today = DateTime(2026, 12, 19);

      final berikutnya = calculator.nextOdalan(acuan, today);
      final acuanUtc = DateTime.utc(2000, 1, 1);
      final todayUtc = DateTime.utc(2026, 12, 19);

      expect(berikutnya.isBefore(todayUtc), isFalse);
      expect(berikutnya.difference(acuanUtc).inDays % 210, 0);
      expect(berikutnya.difference(todayUtc).inDays, lessThan(210));
    });

    test('#8: Jam pada DateTime diabaikan (23:59 vs 00:00) -> hasil sama', () {
      final acuanPagi = DateTime(2026, 1, 1, 0, 0, 0);
      final acuanMalam = DateTime(2026, 1, 1, 23, 59, 59);
      final todayPagi = DateTime(2026, 1, 2, 0, 0, 0);
      final todayMalam = DateTime(2026, 1, 2, 23, 59, 59);

      expect(
        calculator.nextOdalan(acuanPagi, todayMalam),
        calculator.nextOdalan(acuanMalam, todayPagi),
      );
      expect(
        calculator.daysUntil(acuanPagi, todayMalam),
        calculator.daysUntil(acuanMalam, todayPagi),
      );
    });

    test('#9: Pengurutan daftar pura berdasarkan sisa hari -> urutan menaik', () {
      final today = DateTime(2026, 1, 2);
      final daftarPura = [
        Pura(id: 1, nama: 'Pura C (jauh)', lokasi: 'Badung', tanggalAcuan: DateTime(2026, 1, 1)),
        Pura(id: 2, nama: 'Pura A (hari ini)', lokasi: 'Denpasar', tanggalAcuan: DateTime(2026, 1, 2)),
        Pura(id: 3, nama: 'Pura B (10 hari)', lokasi: 'Gianyar', tanggalAcuan: DateTime(2026, 1, 12)),
      ];

      daftarPura.sort(
        (a, b) => calculator
            .daysUntil(a.tanggalAcuan, today)
            .compareTo(calculator.daysUntil(b.tanggalAcuan, today)),
      );

      expect(daftarPura.map((p) => p.nama).toList(), [
        'Pura A (hari ini)',
        'Pura B (10 hari)',
        'Pura C (jauh)',
      ]);
    });

    test('#10: odalanInRange untuk satu bulan -> daftar tanggal benar', () {
      final acuan = DateTime(2026, 1, 1);

      // Bulan Juli 2026: ada 1 odalan pada 30 Juli 2026 (1 Jan + 210 hari)
      final juli = calculator.odalanInRange(
        acuan,
        DateTime(2026, 7, 1),
        DateTime(2026, 7, 31),
      );
      expect(juli, [DateTime.utc(2026, 7, 30)]);

      // Bulan Agustus 2026: tidak ada odalan
      final agustus = calculator.odalanInRange(
        acuan,
        DateTime(2026, 8, 1),
        DateTime(2026, 8, 31),
      );
      expect(agustus, isEmpty);
    });
  });
}
