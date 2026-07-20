import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../flutter_gantt.dart';
import '../utils/datetime.dart';
import 'controller_extension.dart';

class ActivitiesGrid extends StatelessWidget {
  final List<GanttActivity> activities;
  final ScrollController? controller;

  const ActivitiesGrid({super.key, required this.activities, this.controller});

  List<Widget> getItems(
    List<GanttActivity> activities,
    GanttTheme theme, {
    int nested = 0,
  }) => List.generate(
    activities.length,
    (index) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GanttActivityRow(activity: activities[index]),
          if (activities[index].children?.isNotEmpty == true)
            ...getItems(activities[index].children!, theme, nested: nested + 1),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final ganttCtrl = context.watch<GanttController>();
    final theme = context.watch<GanttTheme>();

    final totalColumns =
        ganttCtrl.isWeekly ? ganttCtrl.totalWeeks : ganttCtrl.internalDaysViews;
    final dayWidth = ganttCtrl.dayColumnWidth;

    final today = DateTime.now().toDate;
    final startDate = ganttCtrl.startDate.toDate;
    final diff = today.difference(startDate).inDays;
    final todayIndex = ganttCtrl.isWeekly ? (diff ~/ 7) : diff;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: controller,
      child: SizedBox(
        width: ganttCtrl.totalGridWidth,
        child: Stack(
          children: [
            // Vertical grid lines
            ...List.generate(totalColumns, (i) {
              final x = i * dayWidth;
              return Positioned(
                left: x,
                top: 0,
                bottom: 0,
                child: Container(width: 0.4, color: const Color(0XFFCFDBD5)),
              );
            }),


            // Main grid tasks
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: getItems(activities, theme),
            ),
            // Today line
            if (todayIndex >= 0 && todayIndex < totalColumns)
              Positioned(
                left: (todayIndex * dayWidth) + (dayWidth / 2),
                top: 0,
                bottom: 0,
                child: Container(width: 1, color: Colors.black),
              ),

          ],
        ),
      ),
    );
  }
}











