import 'package:pengingat_odalan_pura/models/odalan_info.dart';
import 'package:pengingat_odalan_pura/utils/date_utils.dart';

/// Logika bisnis perhitungan jadwal odalan pura (Dart murni, tanpa Flutter).
///
/// Odalan berulang setiap [siklusHari] hari (default: 210 hari / 1 siklus pawukon).
class OdalanCalculator {
  final int siklusHari;

  const OdalanCalculator({this.siklusHari = 210}) : assert(siklusHari > 0);

  /// Menghitung tanggal odalan berikutnya yang sama dengan atau sesudah [today].
  ///
  /// Algoritma (PRD bagian 4.1):
  /// - Jika `acuan >= today`, maka `k = 0` sehingga hasilnya `acuan`.
  /// - Jika `acuan < today`, maka `k = ceil(selisih / siklusHari)` dan
  ///   hasilnya `acuan + k * siklusHari`.
  DateTime nextOdalan(DateTime acuan, DateTime today) {
    final acuanUtc = AppDateUtils.normalizeUtc(acuan);
    final todayUtc = AppDateUtils.normalizeUtc(today);

    if (!acuanUtc.isBefore(todayUtc)) {
      return acuanUtc;
    }

    final selisih = todayUtc.difference(acuanUtc).inDays;
    final k = (selisih / siklusHari).ceil();
    return acuanUtc.add(Duration(days: k * siklusHari));
  }

  /// Menghitung sisa hari dari [today] menuju odalan berikutnya.
  int daysUntil(DateTime acuan, DateTime today) {
    final todayUtc = AppDateUtils.normalizeUtc(today);
    final berikutnya = nextOdalan(acuan, todayUtc);
    return berikutnya.difference(todayUtc).inDays;
  }

  /// Mengembalikan `true` jika odalan jatuh tepat pada [today].
  bool isToday(DateTime acuan, DateTime today) {
    return daysUntil(acuan, today) == 0;
  }

  /// Menghitung ringkasan [OdalanInfo] (tanggal berikutnya, sisa hari, status hari ini).
  OdalanInfo hitungInfo(DateTime acuan, DateTime today) {
    final todayUtc = AppDateUtils.normalizeUtc(today);
    final berikutnya = nextOdalan(acuan, todayUtc);
    final sisaHari = berikutnya.difference(todayUtc).inDays;
    return OdalanInfo(
      tanggalBerikutnya: berikutnya,
      sisaHari: sisaHari,
      isHariIni: sisaHari == 0,
    );
  }

  /// Mengembalikan daftar tanggal odalan dalam rentang inklusif `[start, end]`.
  /// Digunakan untuk menandai tanggal odalan pada kalender bulanan.
  List<DateTime> odalanInRange(DateTime acuan, DateTime start, DateTime end) {
    final startUtc = AppDateUtils.normalizeUtc(start);
    final endUtc = AppDateUtils.normalizeUtc(end);

    if (endUtc.isBefore(startUtc)) {
      return const [];
    }

    final hasil = <DateTime>[];
    var current = nextOdalan(acuan, startUtc);
    while (!current.isAfter(endUtc)) {
      hasil.add(current);
      current = current.add(Duration(days: siklusHari));
    }
    return hasil;
  }
}
