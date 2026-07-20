import 'package:flutter/material.dart';
import 'package:linked_scroll_controller/linked_scroll_controller.dart';
import 'package:provider/provider.dart';
import '../../flutter_gantt.dart';
import 'activities_grid.dart';
import 'calendar_grid.dart';
import 'controller_extension.dart';

class Gantt extends StatefulWidget {
  /// The initial start date to display.
  final DateTime? startDate;

  /// The list of activities to display (mutually exclusive with [activitiesAsync]).
  final List<GanttActivity>? activities;

  /// Async function to load activities (mutually exclusive with [activities]).
  ///
  /// This function is called when the date range changes to fetch new activities.
  final Future<List<GanttActivity>> Function(
    DateTime startDate,
    DateTime endDate,
    List<GanttActivity> activities,
  )?
  activitiesAsync;

  /// The list of holidays to highlight (mutually exclusive with [holidaysAsync]).
  final List<GantDateHoliday>? holidays;

  /// Async function to load holidays (mutually exclusive with [holidays]).
  final Future<List<GantDateHoliday>> Function(
    DateTime startDate,
    DateTime endDate,
    List<GantDateHoliday> holidays,
  )?
  holidaysAsync;

  /// The theme to use for the Gantt chart.
  final GanttTheme? theme;

  /// The controller for managing Gantt chart state.
  final GanttController? controller;

  /// Callback when an activity's dates changes.
  final GanttActivityOnChangedEvent? onActivityChanged;

  /// Enable draggable cell.
  final bool enableDraggable;

  /// When set to true, this parameter enables the independent movement of a parent task within the Gantt chart, regardless of the fixed date boundaries of its child tasks.
  final bool allowParentIndependentDateMovement;

  /// The list of dates to highlight
  final List<DateTime>? highlightedDates;

  /// Creates a [Gantt] chart widget.
  ///
  /// Throws an [AssertionError] if:
  /// - Neither [startDate] nor [controller] is provided
  /// - Both [activities] and [activitiesAsync] are provided or both are null
  /// - Both [holidays] and [holidaysAsync] are provided
  const Gantt({
    super.key,
    this.startDate,
    this.theme,
    this.activities,
    this.activitiesAsync,
    this.holidays,
    this.holidaysAsync,
    this.controller,
    this.onActivityChanged,
    this.highlightedDates,
    this.enableDraggable = true,
    this.allowParentIndependentDateMovement = false,
  }) : assert(
         (startDate != null || controller != null) &&
             ((activities == null) != (activitiesAsync == null)) &&
             (holidays == null || holidaysAsync == null),
       );

  @override
  State<Gantt> createState() => _GanttState();
}

class _GanttState extends State<Gantt> {
  late GanttTheme theme;
  late GanttController controller;
  Offset? _lastPosition;
  late LinkedScrollControllerGroup _linkedControllers;
  late ScrollController _listController;
  late ScrollController _gridColumnsController;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _linkedControllers = LinkedScrollControllerGroup();
    _listController = _linkedControllers.addAndGet();
    _gridColumnsController = _linkedControllers.addAndGet();
    theme = widget.theme ?? GanttTheme();
    controller =
        widget.controller ?? GanttController(startDate: widget.startDate);
    controller.theme = theme;
    controller.addFetchListener(_getAsync);
    if (widget.onActivityChanged != null) {
      controller.addOnActivityChangedListener(widget.onActivityChanged!);
    }
    if (widget.holidays != null) {
      controller.setHolidays(widget.holidays!, notify: false);
    }
    if (widget.activities != null) {
      controller.setActivities(widget.activities!, notify: false);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) controller.fetch();
      });
    }
    if (widget.highlightedDates != null) {
      controller.setHighlightedDates(widget.highlightedDates!, notify: false);
    }
    controller.enableDraggable = widget.enableDraggable;
    controller.allowParentIndependentDateMovement =
        widget.allowParentIndependentDateMovement;

    // _GanttState.initState()

    _gridColumnsController.addListener(() {
      controller.gridScrollOffset = _gridColumnsController.offset;
      controller.notifyListeners();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToToday();
    });
  }

  void _scrollToToday() {
    if (_gridColumnsController.hasClients) {
      if (controller.isWeekly) {
        final viewportWidth = controller.gridWidth;
        if (viewportWidth > 0) {
          final today = DateTime.now();
          final x = controller.getAbsoluteDatePosition(today);

          // Center today if possible
          final targetScroll =
              x - (viewportWidth / 2) + (controller.columnWidth / 2);

          final maxScroll = _gridColumnsController.position.maxScrollExtent;
          final clampedScroll = targetScroll.clamp(0.0, maxScroll);

          if (clampedScroll > 0) {
            _gridColumnsController.animateTo(
              clampedScroll,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
        } else {
          // Viewport width not yet available, retry shortly
          Future.delayed(const Duration(milliseconds: 100), () {
            if (mounted) _scrollToToday();
          });
        }
      }
    }
  }

  @override
  void dispose() {
    controller.removeFetchListener(_getAsync);
    if (widget.onActivityChanged != null) {
      controller.removeOnActivityChangedListener(widget.onActivityChanged!);
    }
    if (widget.controller == null) {
      controller.dispose();
    }
    _listController.dispose();
    _gridColumnsController.dispose();
    super.dispose();
  }

  void _handlePanStart(DragStartDetails details) =>
      _lastPosition = details.localPosition;

  void _handlePanUpdate(DragUpdateDetails details, double maxWidth) {
    if (controller.isWeekly) return;

    final dayWidth = maxWidth / controller.internalDaysViews;
    final dx = (details.localPosition.dx - _lastPosition!.dx);
    if (_lastPosition != null && dx.abs() > dayWidth) {
      if (dx.isNegative) {
        controller.next(fetchData: false);
      } else {
        controller.prev(fetchData: false);
      }
      _lastPosition = details.localPosition;
    }
  }

  void _handlePanEnd(DragEndDetails details) => _reset();

  void _handlePanCancel() => _reset();

  void _reset() {
    _lastPosition = null;
    controller.fetch();
  }

  Future<void> _getAsync() async {
    if (widget.activitiesAsync != null || widget.holidaysAsync != null) {
      var activities = <GanttActivity>[];
      var holidays = <GantDateHoliday>[];
      Future.microtask(() {
        if (mounted) {
          setState(() {
            _loading = true;
          });
        }
      });
      if (widget.activitiesAsync != null) {
        activities = await widget.activitiesAsync!(
          controller.startDate,
          controller.endDate,
          controller.activities,
        );
        controller.setActivities(activities, notify: false);
      }
      if (widget.holidaysAsync != null) {
        holidays = await widget.holidaysAsync!(
          controller.startDate,
          controller.endDate,
          controller.holidays,
        );
        controller.setHolidays(holidays, notify: false);
      }
      Future.microtask(() {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      Provider<GanttTheme>.value(value: theme),
      ChangeNotifierProvider<GanttController>.value(value: controller),
    ],
    builder: (context, child) {
      final c = context.watch<GanttController>();
      return Container(
        decoration: BoxDecoration(
          color: Color(0XFFFFFFFF),
          borderRadius: BorderRadius.circular(16),
        ),
        // color: theme.backgroundColor,
        child: Column(
          children: [
            // SizedBox(
            //   height: 4,
            //   child: _loading ? LinearProgressIndicator() : Container(),
            // ),
            Expanded(
              flex: 4,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  controller.gridWidth = constraints.maxWidth;
                  const double calendarHeight = 41;

                  return GestureDetector(
                    onPanStart: _handlePanStart,
                    onPanUpdate:
                        (details) =>
                            _handlePanUpdate(details, constraints.maxWidth),
                    onPanEnd: _handlePanEnd,
                    onPanCancel: _handlePanCancel,

                    child: Stack(
                      children: [
                        CalendarGrid(
                          holidays: c.holidays,
                          controller: _listController,
                        ),

                        Positioned(
                          top: 40, // Month + Day row height
                          left: 0,
                          right: 0,
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: const Color(0xFFCFDBD5),
                          ),
                        ),

                        Positioned(
                          top: calendarHeight,
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: ActivitiesGrid(
                            activities: c.activities,
                            controller: _gridColumnsController,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
}












