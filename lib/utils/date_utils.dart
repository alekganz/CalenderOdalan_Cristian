import 'package:intl/intl.dart';

/// Utilitas normalisasi dan pemformatan tanggal aplikasi Pengingat Odalan Pura.
abstract final class AppDateUtils {
  /// Menormalisasi [DateTime] ke tanggal saja dalam UTC (jam 00:00:00Z)
  /// agar perhitungan selisih hari tidak terpengaruh jam maupun zona waktu/DST.
  static DateTime normalizeUtc(DateTime date) {
    return DateTime.utc(date.year, date.month, date.day);
  }

  /// Memformat tanggal ke string ISO `yyyy-MM-dd` (untuk penyimpanan SQLite).
  static String formatIsoDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(normalizeUtc(date));
  }

  /// Mengurai string ISO `yyyy-MM-dd` menjadi `DateTime.utc(y, m, d)`.
  static DateTime parseIsoDate(String isoDate) {
    final parsed = DateTime.parse(isoDate);
    return normalizeUtc(parsed);
  }

  /// Memformat tanggal ke format Indonesia (contoh: `30 Juli 2026`).
  /// Pastikan `initializeDateFormatting('id_ID')` sudah dipanggil sebelumnya.
  static String formatIndonesianDate(DateTime date) {
    return DateFormat('d MMMM yyyy', 'id_ID').format(normalizeUtc(date));
  }
}
