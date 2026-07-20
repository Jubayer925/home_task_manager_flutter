import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../flutter_gantt.dart';
import '../utils/datetime.dart';
import 'controller_extension.dart';

class CalendarGrid extends StatelessWidget {
  /// The list of holidays to highlight in the calendar.
  ///
  /// Holidays will be displayed with special background color and tooltips.
  final List<GantDateHoliday>? holidays;
  final ScrollController? controller;

  /// Creates a [CalendarGrid] widget.
  ///
  /// [holidays] is optional and can be null if no holidays need to be shown.
  const CalendarGrid({super.key, this.holidays, this.controller});

  /// Gets the background color for a specific date based on theme and holidays.
  ///
  /// Returns:
  /// - [GanttTheme.holidayColor] for holidays
  /// - [GanttTheme.weekendColor] for weekends
  /// - [Colors.transparent] for normal weekdays
  Color getDayColor(GanttTheme theme, DateTime date) {
    if ((holidays ?? []).map((e) => e.date).contains(date)) {
      return theme.holidayColor;
    }
    if (date.isWeekend) {
      return Colors.transparent;
      // return theme.weekendColor;
    }
    return Colors.transparent;
  }

  /// Gets the holiday name for a specific date, if any.
  ///
  /// Returns the holiday name if the date matches a holiday in [holidays],
  /// otherwise returns null.
  String? getDayHoliday(DateTime date) =>
      (holidays ?? [])
          .where((e) => e.date.isAtSameMomentAs(date))
          .firstOrNull
          ?.holiday;

  int getIsoWeekNumber(DateTime date) {
    final firstDayOfYear = DateTime(date.year, 1, 1);
    final daysOffset = firstDayOfYear.weekday - 1;
    final firstMonday = firstDayOfYear.subtract(Duration(days: daysOffset));

    final diff = date.difference(firstMonday).inDays;
    return (diff / 7).floor() + 1;
  }

  @override
  Widget build(BuildContext context) => Consumer<GanttController>(
    builder:
        (context, c, child) => Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  controller: controller,
                  physics: const NeverScrollableScrollPhysics(),
                  child: SizedBox(
                    width: c.totalGridWidth,
                    child: Row(
                      children: List.generate(
                        c.isWeekly ? c.totalWeeks : c.days.length,
                        (i) {
                          final day =
                              c.isWeekly
                                  ? c.startDate.add(Duration(days: i * 7))
                                  : c.days[i];

                          final holiday = getDayHoliday(day);

                          final child = Container(
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: day.isToday ? Colors.black : null,
                            ),
                            child: Text(
                              c.isWeekly
                                  ? 'Wk${getIsoWeekNumber(day)}'
                                  : 'DAY${day.day}',
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(
                                color:
                                    day.isToday
                                        ? context
                                            .watch<GanttTheme>()
                                            .todayTextColor
                                        : null,
                                fontWeight:
                                    day.isToday
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                              ),
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          );

                          return SizedBox(
                            width: c.columnWidth,
                            child: Container(
                              color: getDayColor(
                                context.watch<GanttTheme>(),
                                day,
                              ),
                              height: double.infinity,
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ),
                                  child:
                                      holiday != null
                                          ? Tooltip(
                                            message: holiday,
                                            child: child,
                                          )
                                          : child,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
  );


}













