import 'package:flutter/foundation.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/services/odalan_calculator.dart';
import 'package:pengingat_odalan_pura/utils/date_utils.dart';

/// State management untuk layar Kalender Bulanan.
class CalendarProvider extends ChangeNotifier {
  DateTime _focusedDay;
  DateTime _selectedDay;

  CalendarProvider({DateTime? initialDay})
      : _focusedDay = AppDateUtils.normalizeUtc(initialDay ?? DateTime.now()),
        _selectedDay = AppDateUtils.normalizeUtc(initialDay ?? DateTime.now());

  DateTime get focusedDay => _focusedDay;
  DateTime get selectedDay => _selectedDay;

  void setFocusedDay(DateTime day) {
    final normalized = AppDateUtils.normalizeUtc(day);
    if (_focusedDay == normalized) return;
    _focusedDay = normalized;
    notifyListeners();
  }

  void selectDay(DateTime day) {
    final normalized = AppDateUtils.normalizeUtc(day);
    if (_selectedDay == normalized && _focusedDay == normalized) return;
    _selectedDay = normalized;
    _focusedDay = normalized;
    notifyListeners();
  }

  void goToToday() {
    selectDay(DateTime.now());
  }

  /// Mengambil daftar pura yang jadwal odalannya jatuh tepat pada [day].
  List<Pura> getPuraForDay(
    DateTime day,
    List<Pura> semuaPura,
    OdalanCalculator calculator,
  ) {
    final dayUtc = AppDateUtils.normalizeUtc(day);
    return semuaPura
        .where((pura) => calculator.isToday(pura.tanggalAcuan, dayUtc))
        .toList();
  }
}
