import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../classes/activity.dart';
import '../classes/theme.dart';
import '../utils/datetime.dart';
import 'cell.dart';
import 'controller.dart';
import 'controller_extension.dart';

/// A single row in the Gantt chart representing an activity.
///
/// This widget handles the display and interaction for a single activity,
/// including drag-to-move and resize functionality.
class GanttActivityRow extends StatefulWidget {
  /// The [GanttActivity] to display in this row.
  final GanttActivity activity;

  /// Creates a row for the specified activity.
  const GanttActivityRow({super.key, required this.activity});

  @override
  State<GanttActivityRow> createState() => _GanttActivityRowState();
}

class _GanttActivityRowState extends State<GanttActivityRow> {
  late GanttActivityCtrl _ctrl;
  double? _movementX;
  double? _movementStartX;
  double? _movementStartOffset;
  double? _movementEndX;
  double? _movementEndOffset;
  int? daysDelta;

  @override
  void initState() {
    super.initState();
    _ctrl = GanttActivityCtrl(
      controller: context.read<GanttController>(),
      activity: widget.activity,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _createController();
  }

  void _createController() {
    // Check if the GanttController in context has changed
    final newController = context.read<GanttController>();
    if (newController != _ctrl.controller) {
      _ctrl.dispose();
      _ctrl = GanttActivityCtrl(
        controller: newController,
        activity: widget.activity,
      );
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider.value(
    value: _ctrl,
    builder:
        (context, child) => SizedBox(
          // height: context.watch<GanttTheme>().cellHeight,
          height: (MediaQuery.of(context).orientation == Orientation.landscape) ? 40 : 38,

          /// Nurnabi aikhane modify korsi
          child: _buildContent(context),
        ),
  );

  /// Builds the row content based on activity visibility.
  Widget _buildContent(BuildContext context) {
    final activity = widget.activity;
    final ctrl = context.watch<GanttActivityCtrl>();

    if (!activity.showCell) return Container();

    final theme = context.read<GanttTheme>();
    if (ctrl.cellVisible) {
      final Widget draggableEdge = MouseRegion(
        cursor: SystemMouseCursors.resizeRight,
        child: Container(
          color: Colors.white.withValues(alpha: .3),
          width: 4,
          height: theme.cellHeight / 1.5,
        ),
      );

      final cell =
          activity.builder != null
              ? activity.builder!(activity)
              : activity.cellBuilder != null
              ? Row(
                children: List<Widget>.generate(
                  ctrl.cellVisibleDays,
                  (index) => Expanded(
                    child: activity.cellBuilder!(
                      context
                          .read<GanttController>()
                          .clampToGanttRange(activity.start)
                          .add(Duration(days: index)),
                    ),
                  ),
                ),
              )
              : Tooltip(
                message: activity.tooltip ?? '',
                child: GanttCell(activity: activity),
              );

      final cellContent = Stack(fit: StackFit.expand, children: [cell]);

      final dragCell = LongPressDraggable<GanttActivity>(
        data: activity,
        axis: Axis.horizontal,
        feedback: Material(
          elevation: 6,
          color: Colors.transparent,
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider.value(value: _ctrl),
              Provider.value(value: theme),
            ],
            builder:
                (context, child) => Opacity(
                  opacity: 0.85,
                  child: SizedBox(
                    width: ctrl.cellVisibleWidth,
                    height: theme.cellHeight,
                    child: cellContent,
                  ),
                ),
          ),
        ),
        childWhenDragging: const SizedBox.shrink(),
        onDragStarted: () {
          _movementX = null;
        },
        onDragUpdate: (details) {
          _movementX ??= details.globalPosition.dx;
          final dxTotal = details.globalPosition.dx - _movementX!;
          final daysDeltaTemp = (dxTotal / _ctrl.dayColumnWidth).round();
          if (widget.activity.validMove(daysDeltaTemp) ||
              (_ctrl.controller.allowParentIndependentDateMovement &&
                  widget.activity.validMoveToParent(daysDeltaTemp))) {
            daysDelta = daysDeltaTemp;
          }
        },
        onDragEnd: (_) {
          if (daysDelta != null && daysDelta != 0) {
            _ctrl.controller.onActivityChanged(
              widget.activity,
              start: widget.activity.start.addDays(daysDelta!),
              end: widget.activity.end.addDays(daysDelta!),
            );
          }
          _movementX = null;
        },
        child: cellContent,
      );

      return Row(
        children: [
          SizedBox(
            width: ctrl.spaceBefore + (_movementStartOffset ?? 0),
            child: Container(),
          ),
          SizedBox(
            width:
                ctrl.cellVisibleWidth -
                (_movementStartOffset ?? 0) +
                (_movementEndOffset ?? 0),
            child: _ctrl.controller.enableDraggable ? dragCell : cell,
          ),
        ],
      );
    }

    final isBefore = ctrl.showBefore;
    final alignment = isBefore ? Alignment.centerLeft : Alignment.centerRight;
    final icon = isBefore ? Icons.navigate_before : Icons.navigate_next;
    final children =
        isBefore
            ? [Icon(icon), activity.titleWidget ?? Text(activity.title!)]
            : [activity.titleWidget ?? Text(activity.title!), Icon(icon)];

    return Align(
      alignment: alignment,
      child: Tooltip(
        message: '${activity.start.toLocal()} - ${activity.end.toLocal()}',
        child: InkWell(
          onTap:
              () => context.read<GanttController>().startDate = activity.start,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: children,
          ),
        ),
      ),
    );
  }
}
