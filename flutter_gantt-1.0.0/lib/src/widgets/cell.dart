import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../classes/activity.dart';
import '../classes/theme.dart';
import '../utils/datetime.dart';

/// A single cell representing an activity's duration in the Gantt chart.
///
/// Each cell visually represents the duration of an activity in the timeline.
/// Supports hover effects, tap actions, and custom styling.
class GanttCell extends StatefulWidget {
  /// The [GanttActivity] this cell represents.
  final GanttActivity activity;

  /// Creates a [GanttCell] for the specified activity.
  ///
  /// [activity] must not be null.
  const GanttCell({super.key, required this.activity});

  @override
  State<GanttCell> createState() => _GanttCellState();
}


class _GanttCellState extends State<GanttCell> {
  bool mouseOver = false;

  /// Gets the cell color, falling back to theme's default if not specified.
  ///
  /// Returns the activity's custom color if set, otherwise returns the
  /// default cell color from the current [GanttTheme].
  // Color get color => widget.activity.color ?? context.watch<GanttTheme>().defaultCellColor;

  /// Returns color based on task state (finished, running, or default).
  Color get color {
    final now = DateTime.now().toDate;

    if (widget.activity.completed?.toLowerCase() == 'completed') {
      //  Running
      return const Color(0xFF6F913D);
    }

    if (widget.activity.end.isBefore(now)) {
      //  Finished
      return const Color(0xFF910000);
    } else if (widget.activity.start.isBeforeOrSame(now) &&
        widget.activity.end.isAfterOrSame(now)) {
      return const Color(0XFFBF816C);

    }

    // Default: activity color or theme
    return widget.activity.color ?? context.watch<GanttTheme>().defaultCellColor;
  }


  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => widget.activity.onCellTap?.call(widget.activity),
    child: MouseRegion(
      onEnter: (event) => setState(() => mouseOver = true),
      onExit: (event) => setState(() => mouseOver = false),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.0,vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          // borderRadius: BorderRadius.only(
          //   topLeft: context.watch<GanttActivityCtrl>().cellsNotVisibleBefore
          //       ? Radius.zero
          //       : Radius.circular(context.watch<GanttTheme>().cellRounded),
          //   bottomRight:
          //   context.watch<GanttActivityCtrl>().cellsNotVisibleAfter
          //       ? Radius.zero
          //       : Radius.circular(context.watch<GanttTheme>().cellRounded),
          // ),
          color: color.withValues(alpha: color.a * (mouseOver ? 0.7 : 1)),

        ),
        child:
        widget.activity.titleWidget ??
            Text(
              widget.activity.title!,
              maxLines: 1,
              style: TextStyle(fontSize: 12,fontWeight: FontWeight.w600,color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
      ),
    ),
  );
}





