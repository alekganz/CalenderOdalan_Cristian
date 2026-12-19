import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/providers/calendar_provider.dart';
import 'package:pengingat_odalan_pura/providers/pura_provider.dart';
import 'package:pengingat_odalan_pura/services/odalan_calculator.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';
import 'package:pengingat_odalan_pura/utils/date_utils.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  Map<DateTime, List<Pura>> _buildMonthEvents({
    required DateTime focusedDay,
    required List<Pura> semuaPura,
    required OdalanCalculator calculator,
  }) {
    final firstOfMonth = DateTime.utc(focusedDay.year, focusedDay.month, 1);
    final lastOfMonth = DateTime.utc(focusedDay.year, focusedDay.month + 1, 0);
    // Sertakan rentang +-7 hari agar tanggal di tepi grid 6 minggu ikut ditandai.
    final rangeStart = firstOfMonth.subtract(const Duration(days: 7));
    final rangeEnd = lastOfMonth.add(const Duration(days: 7));

    final events = <DateTime, List<Pura>>{};
    for (final pura in semuaPura) {
      final dates = calculator.odalanInRange(
        pura.tanggalAcuan,
        rangeStart,
        rangeEnd,
      );
      for (final date in dates) {
        events.putIfAbsent(date, () => []).add(pura);
      }
    }
    return events;
  }

  String _formatMonthTitle(DateTime date) {
    final raw = DateFormat('MMMM yyyy', 'id_ID').format(date);
    if (raw.isEmpty) return raw;
    return raw[0].toUpperCase() + raw.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final puraProvider = context.watch<PuraProvider>();
    final calendarProvider = context.watch<CalendarProvider>();

    final focusedDay = calendarProvider.focusedDay;
    final selectedDay = calendarProvider.selectedDay;
    final todayUtc = AppDateUtils.normalizeUtc(DateTime.now());

    final monthEvents = _buildMonthEvents(
      focusedDay: focusedDay,
      semuaPura: puraProvider.semua,
      calculator: puraProvider.calculator,
    );

    final selectedPuraList = calendarProvider.getPuraForDay(
      selectedDay,
      puraProvider.semua,
      puraProvider.calculator,
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.md,
            AppSpacing.pageMargin,
            AppSpacing.bottomSafePadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Utility Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CircleUtilityButton(
                    icon: Icons.today,
                    tooltip: 'Kembali ke hari ini',
                    onPressed: calendarProvider.goToToday,
                  ),
                  _CircleUtilityButton(
                    icon: Icons.search,
                    tooltip: 'Cari pura',
                    onPressed: () => context.go('/'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              // Month Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      _formatMonthTitle(focusedDay),
                      style: textTheme.headlineLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Bulan sebelumnya',
                        onPressed: () => calendarProvider.setFocusedDay(
                          DateTime.utc(focusedDay.year, focusedDay.month - 1, 1),
                        ),
                        icon: const Icon(
                          Icons.chevron_left,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Bulan berikutnya',
                        onPressed: () => calendarProvider.setFocusedDay(
                          DateTime.utc(focusedDay.year, focusedDay.month + 1, 1),
                        ),
                        icon: const Icon(
                          Icons.chevron_right,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              // Kartu Kalender Bulanan
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.md,
                  ),
                  child: TableCalendar<Pura>(
                    locale: 'id_ID',
                    firstDay: DateTime.utc(1900, 1, 1),
                    lastDay: DateTime.utc(2100, 12, 31),
                    focusedDay: focusedDay,
                    startingDayOfWeek: StartingDayOfWeek.monday,
                    headerVisible: false,
                    rowHeight: 54,
                    daysOfWeekHeight: 28,
                    selectedDayPredicate: (day) =>
                        isSameDay(selectedDay, AppDateUtils.normalizeUtc(day)),
                    eventLoader: (day) =>
                        monthEvents[AppDateUtils.normalizeUtc(day)] ?? const [],
                    onDaySelected: (selected, focused) {
                      calendarProvider.selectDay(selected);
                    },
                    onPageChanged: (focused) {
                      calendarProvider.setFocusedDay(focused);
                    },
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: textTheme.labelMedium!.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                      weekendStyle: textTheme.labelMedium!.copyWith(
                        color: AppColors.terracottaDeep,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    calendarStyle: const CalendarStyle(
                      markersMaxCount: 0,
                      outsideDaysVisible: true,
                    ),
                    calendarBuilders: CalendarBuilders<Pura>(
                      defaultBuilder: (context, day, focusedDay) {
                        final normalized = AppDateUtils.normalizeUtc(day);
                        final hasOdalan =
                            (monthEvents[normalized] ?? const []).isNotEmpty;
                        final isWeekend = day.weekday == DateTime.saturday ||
                            day.weekday == DateTime.sunday;
                        return _CalendarDayCell(
                          day: day.day,
                          isSelected: false,
                          isToday: false,
                          isOutside: false,
                          isWeekend: isWeekend,
                          hasOdalan: hasOdalan,
                        );
                      },
                      outsideBuilder: (context, day, focusedDay) {
                        final normalized = AppDateUtils.normalizeUtc(day);
                        final hasOdalan =
                            (monthEvents[normalized] ?? const []).isNotEmpty;
                        return _CalendarDayCell(
                          day: day.day,
                          isSelected: false,
                          isToday: false,
                          isOutside: true,
                          isWeekend: false,
                          hasOdalan: hasOdalan,
                        );
                      },
                      todayBuilder: (context, day, focusedDay) {
                        final normalized = AppDateUtils.normalizeUtc(day);
                        final hasOdalan =
                            (monthEvents[normalized] ?? const []).isNotEmpty;
                        return _CalendarDayCell(
                          day: day.day,
                          isSelected: false,
                          isToday: true,
                          isOutside: false,
                          isWeekend: false,
                          hasOdalan: hasOdalan,
                        );
                      },
                      selectedBuilder: (context, day, focusedDay) {
                        final normalized = AppDateUtils.normalizeUtc(day);
                        final hasOdalan =
                            (monthEvents[normalized] ?? const []).isNotEmpty;
                        return _CalendarDayCell(
                          day: day.day,
                          isSelected: true,
                          isToday: isSameDay(normalized, todayUtc),
                          isOutside: false,
                          isWeekend: false,
                          hasOdalan: hasOdalan,
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Kartu Daftar Odalan pada Tanggal Terpilih
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppDateUtils.formatIndonesianDate(selectedDay),
                              style: textTheme.titleMedium,
                            ),
                          ),
                          if (isSameDay(selectedDay, todayUtc))
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: const BoxDecoration(
                                color: AppColors.softPeach,
                                borderRadius: AppRadius.full,
                              ),
                              child: Text(
                                'Hari Ini',
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.onSoftPeach,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (selectedPuraList.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),
                          child: Text(
                            'Tidak ada odalan pada tanggal ini',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: selectedPuraList.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.sm),
                          itemBuilder: (context, index) {
                            final pura = selectedPuraList[index];
                            return _SelectedDayPuraItem(
                              pura: pura,
                              onTap: () {
                                if (pura.id != null) {
                                  context.push('/pura/${pura.id}');
                                }
                              },
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleUtilityButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _CircleUtilityButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: AppColors.cardSurface,
          shape: const CircleBorder(
            side: BorderSide(color: AppColors.subtleBorder),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                icon,
                size: 20,
                color: AppColors.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CalendarDayCell extends StatelessWidget {
  final int day;
  final bool isSelected;
  final bool isToday;
  final bool isOutside;
  final bool isWeekend;
  final bool hasOdalan;

  const _CalendarDayCell({
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.isOutside,
    required this.isWeekend,
    required this.hasOdalan,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkCell = isSelected || isToday;

    final Color bgColor;
    if (isDarkCell) {
      bgColor = AppColors.charcoalNav;
    } else if (hasOdalan && !isOutside) {
      bgColor = AppColors.softPeach;
    } else {
      bgColor = Colors.transparent;
    }

    final Color textColor;
    if (isDarkCell) {
      textColor = AppColors.onCharcoalNav;
    } else if (isOutside) {
      textColor = AppColors.onSurfaceVariant;
    } else if (hasOdalan) {
      textColor = AppColors.onSoftPeach;
    } else if (isWeekend) {
      textColor = AppColors.terracottaDeep;
    } else {
      textColor = AppColors.onSurface;
    }

    return Container(
      margin: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppRadius.md,
        border: !isDarkCell && hasOdalan && !isOutside
            ? const Border(
                left: BorderSide(color: AppColors.terracottaCoral, width: 2.5),
              )
            : null,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$day',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: textColor,
                    fontWeight: isDarkCell || hasOdalan
                        ? FontWeight.w600
                        : FontWeight.w400,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
            ),
            if (hasOdalan) ...[
              const SizedBox(height: 3),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.terracottaCoral,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SelectedDayPuraItem extends StatelessWidget {
  final Pura pura;
  final VoidCallback onTap;

  const _SelectedDayPuraItem({
    required this.pura,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: AppRadius.lg,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.terracottaCoral,
                  borderRadius: AppRadius.full,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pura.nama,
                      style: textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      pura.lokasi,
                      style: textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.onSurfaceVariant,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
