import 'package:flutter/foundation.dart';
import 'package:pengingat_odalan_pura/models/odalan_info.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/services/odalan_calculator.dart';
import 'package:pengingat_odalan_pura/services/pura_repository.dart';

/// State management utama untuk daftar pura, pencarian, dan operasi CRUD.
class PuraProvider extends ChangeNotifier {
  final PuraRepository _repository;
  final OdalanCalculator _calculator;
  final DateTime Function() _nowProvider;

  List<Pura> _semua = [];
  String _query = '';
  bool _isLoading = false;
  String? _error;

  PuraProvider({
    PuraRepository? repository,
    OdalanCalculator? calculator,
    DateTime Function()? nowProvider,
  })  : _repository = repository ?? PuraRepository(),
        _calculator = calculator ?? const OdalanCalculator(),
        _nowProvider = nowProvider ?? DateTime.now;

  OdalanCalculator get calculator => _calculator;
  List<Pura> get semua => List.unmodifiable(_semua);
  String get query => _query;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Mengembalikan hasil perhitungan [OdalanInfo] untuk sebuah [Pura].
  OdalanInfo getOdalanInfo(Pura pura) {
    return _calculator.hitungInfo(pura.tanggalAcuan, _nowProvider());
  }

  /// Mencari [Pura] berdasarkan [id] dari cache state saat ini.
  Pura? getById(int id) {
    for (final pura in _semua) {
      if (pura.id == id) return pura;
    }
    return null;
  }

  /// Daftar pura yang difilter berdasarkan [_query] (case-insensitive) dan
  /// diurutkan secara menaik menurut `sisaHari` ("Hari Ini" / 0 selalu paling atas).
  List<Pura> get daftarTampil {
    final normalizedQuery = _query.trim().toLowerCase();
    final today = _nowProvider();

    final filtered = normalizedQuery.isEmpty
        ? List<Pura>.from(_semua)
        : _semua
            .where((p) => p.nama.toLowerCase().contains(normalizedQuery))
            .toList();

    filtered.sort((a, b) {
      final infoA = _calculator.hitungInfo(a.tanggalAcuan, today);
      final infoB = _calculator.hitungInfo(b.tanggalAcuan, today);
      final cmp = infoA.sisaHari.compareTo(infoB.sisaHari);
      if (cmp != 0) return cmp;
      return a.nama.toLowerCase().compareTo(b.nama.toLowerCase());
    });

    return filtered;
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _semua = await _repository.getAllPura();
    } catch (_) {
      _error = 'Gagal memuat data pura. Silakan coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> tambah(Pura pura) async {
    _error = null;
    try {
      final id = await _repository.insertPura(pura);
      _semua = [..._semua, pura.copyWith(id: id)];
      notifyListeners();
      return true;
    } catch (_) {
      _error = 'Gagal menambahkan data pura. Silakan coba lagi.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> ubah(Pura pura) async {
    _error = null;
    try {
      await _repository.updatePura(pura);
      _semua = _semua.map((item) => item.id == pura.id ? pura : item).toList();
      notifyListeners();
      return true;
    } catch (_) {
      _error = 'Gagal memperbarui data pura. Silakan coba lagi.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> hapus(int id) async {
    _error = null;
    try {
      await _repository.deletePura(id);
      _semua = _semua.where((item) => item.id != id).toList();
      notifyListeners();
      return true;
    } catch (_) {
      _error = 'Gagal menghapus data pura. Silakan coba lagi.';
      notifyListeners();
      return false;
    }
  }

  void setQuery(String query) {
    if (_query == query) return;
    _query = query;
    notifyListeners();
  }
}
