import 'package:pengingat_odalan_pura/utils/date_utils.dart';

/// Model data entitas Pura.
class Pura {
  final int? id;
  final String nama;
  final String lokasi;
  final DateTime tanggalAcuan;

  Pura({
    this.id,
    required this.nama,
    required this.lokasi,
    required DateTime tanggalAcuan,
  }) : tanggalAcuan = AppDateUtils.normalizeUtc(tanggalAcuan);

  factory Pura.fromMap(Map<String, dynamic> map) {
    return Pura(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      lokasi: map['lokasi'] as String,
      tanggalAcuan: AppDateUtils.parseIsoDate(map['tanggal_acuan'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'lokasi': lokasi,
      'tanggal_acuan': AppDateUtils.formatIsoDate(tanggalAcuan),
    };
  }

  Pura copyWith({
    int? id,
    String? nama,
    String? lokasi,
    DateTime? tanggalAcuan,
  }) {
    return Pura(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      lokasi: lokasi ?? this.lokasi,
      tanggalAcuan: tanggalAcuan ?? this.tanggalAcuan,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Pura &&
        other.id == id &&
        other.nama == nama &&
        other.lokasi == lokasi &&
        other.tanggalAcuan == tanggalAcuan;
  }

  @override
  int get hashCode => Object.hash(id, nama, lokasi, tanggalAcuan);

  @override
  String toString() {
    return 'Pura(id: $id, nama: $nama, lokasi: $lokasi, '
        'tanggalAcuan: ${AppDateUtils.formatIsoDate(tanggalAcuan)})';
  }
}
