import 'package:pengingat_odalan_pura/utils/date_utils.dart';

/// Hasil perhitungan jadwal odalan berikutnya untuk sebuah Pura.
class OdalanInfo {
  final DateTime tanggalBerikutnya;
  final int sisaHari;
  final bool isHariIni;

  OdalanInfo({
    required DateTime tanggalBerikutnya,
    required this.sisaHari,
    required this.isHariIni,
  }) : tanggalBerikutnya = AppDateUtils.normalizeUtc(tanggalBerikutnya);

  String get status => isHariIni ? 'Hari Ini' : 'Akan Datang';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OdalanInfo &&
        other.tanggalBerikutnya == tanggalBerikutnya &&
        other.sisaHari == sisaHari &&
        other.isHariIni == isHariIni;
  }

  @override
  int get hashCode => Object.hash(tanggalBerikutnya, sisaHari, isHariIni);

  @override
  String toString() {
    return 'OdalanInfo(tanggalBerikutnya: '
        '${AppDateUtils.formatIsoDate(tanggalBerikutnya)}, '
        'sisaHari: $sisaHari, isHariIni: $isHariIni)';
  }
}
