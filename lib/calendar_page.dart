import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final selectedLabel =
        '${_selectedDay.year}년 ${_selectedDay.month}월 ${_selectedDay.day}일';

    return Scaffold(
      appBar: AppBar(title: const Text('다이어리')),
      body: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // table_calendar 헤더: padding 16 + chevron(아이콘 24+패딩 24) = 64
                const headerH = 64.0;
                const weekH = 20.0;
                final rowH = (constraints.maxHeight - headerH - weekH) / 6;

                return TableCalendar(
                  locale: 'ko_KR',
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2035, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  calendarFormat: CalendarFormat.month,
                  availableCalendarFormats: const {CalendarFormat.month: '월'},
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                  calendarStyle: const CalendarStyle(
                    cellMargin: EdgeInsets.all(1.5),
                    cellPadding: EdgeInsets.zero,
                  ),
                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, day, focused) =>
                        _dayCell(context, day, outside: false, selected: false),
                    todayBuilder: (context, day, focused) =>
                        _dayCell(context, day, outside: false, selected: false),
                    selectedBuilder: (context, day, focused) =>
                        _dayCell(context, day, outside: false, selected: true),
                    outsideBuilder: (context, day, focused) =>
                        _dayCell(context, day, outside: true, selected: false),
                  ),
                  rowHeight: rowH,
                  daysOfWeekHeight: weekH,
                  sixWeekMonthsEnforced: true,
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              selectedLabel,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dayCell(
    BuildContext context,
    DateTime day, {
    required bool outside,
    required bool selected,
  }) {
    final isToday = isSameDay(day, DateTime.now());
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: outside
            ? colors.surfaceContainerHighest
            : colors.surfaceContainer,
        border: Border.all(
          color: selected ? colors.primary : colors.outlineVariant,
          width: selected ? 2 : 0.5,
        ),
      ),
      child: Align(
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 2, 4, 0),
          child: Text(
            '${day.day}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: (selected || isToday)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: outside
                  ? colors.onSurface.withValues(alpha: 0.38)
                  : colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
