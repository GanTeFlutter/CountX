import 'package:akillisletme/feature/statistics/widget/heat_map_day_cell.dart';
import 'package:akillisletme/feature/statistics/widget/heat_map_legend.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:flutter/material.dart';

class HeatMapCalendar extends StatelessWidget {
  const HeatMapCalendar({
    required this.dailyCounts,
    this.weeksToShow = 16,
    super.key,
  });

  final Map<DateTime, int> dailyCounts;
  final int weeksToShow;

  static const double _dayLabelWidth = 24;
  static const double _cellSpacing = 3;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final rawStart =
        todayDate.subtract(Duration(days: (weeksToShow * 7) - 1));
    final startWeekday = rawStart.weekday;
    final adjustedStart = startWeekday == 1
        ? rawStart
        : rawStart.subtract(Duration(days: startWeekday - 1));

    final dates = <DateTime?>[];
    var cursor = adjustedStart;
    while (!cursor.isAfter(todayDate)) {
      dates.add(cursor);
      cursor = cursor.add(const Duration(days: 1));
    }
    while (dates.length % 7 != 0) {
      dates.add(null);
    }

    final weekCount = dates.length ~/ 7;
    final dayLabels = ['P', 'S', 'Ç', 'P', 'C', 'C', 'P'];

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth =
            constraints.maxWidth - _dayLabelWidth - (weekCount * _cellSpacing);
        final cellSize = (availableWidth / weekCount).floorToDouble();
        final rowHeight = cellSize + _cellSpacing;

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Day labels column
                SizedBox(
                  width: _dayLabelWidth,
                  child: Column(
                    children: List.generate(
                      7,
                      (row) => SizedBox(
                        height: rowHeight,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            dayLabels[row],
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontSize: 11),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Week columns — fill remaining width
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (var week = 0; week < weekCount; week++)
                        Column(
                          children: List.generate(7, (dayOfWeek) {
                            final index = week * 7 + dayOfWeek;
                            if (index >= dates.length ||
                                dates[index] == null) {
                              return SizedBox(
                                width: cellSize,
                                height: rowHeight,
                              );
                            }
                            final date = dates[index]!;
                            final count = dailyCounts[date] ?? 0;
                            final level =
                                HeatMapDayCell.levelFromCount(count);
                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: _cellSpacing),
                              child: HeatMapDayCell(
                                date: date,
                                count: count,
                                intensityLevel: level,
                                size: cellSize,
                              ),
                            );
                          }),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppPaddings.m),
            const HeatMapLegend(),
          ],
        );
      },
    );
  }
}
