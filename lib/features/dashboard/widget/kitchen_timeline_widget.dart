import 'package:alexavierhar_flutter/features/home_scope/data/model/home_scope_allproject_model.dart' as all_project;
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gantt/flutter_gantt.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

class KitchenTimelineWidget extends StatefulWidget {
  final bool showOuterBox;
  final List<all_project.Task> tasks;
  final List<all_project.Milestone> milestones;
  final bool isLoading;

  const KitchenTimelineWidget({
    super.key,
    this.showOuterBox = true,
    this.tasks = const [],
    this.milestones = const [],
    this.isLoading = false,
  });

  @override
  State<KitchenTimelineWidget> createState() => _KitchenTimelineWidgetState();
}

class _KitchenTimelineWidgetState extends State<KitchenTimelineWidget> {
  GanttController? _controller;
  List<GanttActivity> _activities = [];
  int _dataVersion = 0;
  bool _isProcessing = false;
  bool isDaily = true; // true = Daily, false = Weekly

  @override
  void initState() {
    super.initState();
    _updateGantt(widget.tasks);
  }

  @override
  void didUpdateWidget(covariant KitchenTimelineWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isLoading != oldWidget.isLoading ||
        !_areTaskListsEqual(widget.tasks, oldWidget.tasks)) {
      _updateGantt(widget.tasks);
    }
  }

  bool _areTaskListsEqual(List<all_project.Task> list1, List<all_project.Task> list2) {
    if (list1.length != list2.length) return false;

    for (int i = 0; i < list1.length; i++) {
      if (list1[i].id != list2[i].id ||
          list1[i].startDate != list2[i].startDate ||
          list1[i].endDate != list2[i].endDate ||
          list1[i].taskName != list2[i].taskName ||
          list1[i].status != list2[i].status) {
        return false;
      }
    }
    return true;
  }

  Future<void> _updateGantt(List<all_project.Task> tasks) async {
    if (mounted) {
      setState(() => _isProcessing = true);
    }

    if (widget.isLoading) {
      return;
    }

    await Future.delayed(const Duration(milliseconds: 300));

    final validTasks =
        tasks.where((t) => t.startDate != null && t.endDate != null).toList();

    if (validTasks.isEmpty) {
      if (mounted) {
        setState(() {
          _controller = null;
          _activities = [];
          _dataVersion++;
          _isProcessing = false;
        });
      }
      return;
    }

    try {
      final startDate = validTasks
          .map((t) => t.startDate!)
          .reduce((a, b) => a.isBefore(b) ? a : b);

      final daysViews = isDaily ? 6 : 365;

      DateTime initialStartDate = startDate;
      final today = DateTime.now();

      if (isDaily) {
        initialStartDate = today.subtract(const Duration(days: 2));
      }

      final controller = GanttController(
        startDate: initialStartDate,
        daysViews: daysViews,
      );
      controller.isWeekly = !isDaily;

      final List<GanttActivity> activities = validTasks.map((task) {
        return GanttActivity(
          key: task.id.toString(),
          start: task.startDate!,
          end: task.endDate!,
          title: task.taskName ?? 'Task',
          color: Colors
              .primaries[validTasks.indexOf(task) % Colors.primaries.length],
          completed: task.status,
        );
      }).toList();

      for (final milestone in widget.milestones) {
        if (milestone.date == null) continue;

        final date = DateTime(
          milestone.date!.year,
          milestone.date!.month,
          milestone.date!.day,
        );

        activities.add(
          GanttActivity(
            key: 'milestone_${milestone.id}',
            start: date,
            end: date.add(const Duration(days: 1)),
            title: '',
            color: Colors.transparent,
            showCell: true,
            builder: (_) {
              return Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.centerLeft,
                children: [
                  Positioned(
                    left: 8,
                    child: Transform.rotate(
                      angle: 0.785398,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xFFBF816C),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 32,
                    child: Text(
                      milestone.description ?? 'Milestone',
                      style: AppTextStyle.body14(),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      }

      _dataVersion++;

      if (mounted) {
        setState(() {
          _controller = controller;
          _activities = activities;
          _isProcessing = false;
        });
      }
    } catch (e) {
      debugPrint('Error in _updateGantt: $e');
      if (mounted) {
        setState(() {
          _controller = null;
          _activities = [];
          _isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.showOuterBox) {
      return SizedBox(
        height: 300.h,
        child: _buildBody(),
      );
    }
    return Container(
      width: double.infinity,
      height: 220.h,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.h, top: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Kitchen Refurbishment\nTimeline',
                style: AppTextStyle.title18().copyWith(fontSize: 16.sp),
              ),
              GestureDetector(
                onTap: () async {
                  if (_controller == null || _activities.isEmpty) return;

                  await SystemChrome.setPreferredOrientations([
                    DeviceOrientation.landscapeRight,
                    DeviceOrientation.landscapeLeft,
                  ]);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => KitchenTimelineFullscreen(
                        tasks: widget.tasks,
                        milestones: widget.milestones,
                        initialIsDaily: isDaily,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: SvgPicture.asset(AppImages.enlarge),
                ),
              )
            ],
          ),
        ),
        Expanded(
          child: _buildContent(),
        ),
      ],
    );
  }

  Widget _buildContent() {
    if (_isProcessing || widget.isLoading) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: 4,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: Container(
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              );
            },
          ),
        ),
      );
    }

    if (_controller == null || _activities.isEmpty) {
      return Center(
        child: Text(
          'No timeline tasks available',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.grey,
          ),
        ),
      );
    }

    return KeyedSubtree(
      key: ValueKey<int>(_dataVersion),
      child: Gantt(
        controller: _controller!,
        activitiesAsync: (startDate, endDate, activity) async => _activities,
        onActivityChanged: (activity, start, end) {
          if (!mounted) return;
          if (start != null) {
            final activityToUpdate = _activities.firstWhere(
              (a) => a.key == activity.key,
              orElse: () => activity,
            );
            activityToUpdate.start = start;
          }
          if (end != null) {
            final activityToUpdate = _activities.firstWhere(
              (a) => a.key == activity.key,
              orElse: () => activity,
            );
            activityToUpdate.end = end;
          }
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _controller!.update();
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}


class KitchenTimelineFullscreen extends StatefulWidget {
  final List<all_project.Task> tasks;
  final List<all_project.Milestone> milestones;
  final bool initialIsDaily;

  const KitchenTimelineFullscreen({
    super.key,
    required this.tasks,
    required this.milestones,
    required this.initialIsDaily,
  });

  @override
  State<KitchenTimelineFullscreen> createState() => _KitchenTimelineFullscreenState();
}

class _KitchenTimelineFullscreenState extends State<KitchenTimelineFullscreen> {
  GanttController? _controller;
  List<GanttActivity> _activities = [];
  bool isDaily = true;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    isDaily = widget.initialIsDaily;
    _updateGantt();
  }

  Future<void> _updateGantt() async {
    setState(() => _isLoading = true);

    final tasks = widget.tasks;
    final validTasks = tasks.where((t) => t.startDate != null && t.endDate != null).toList();

    if (validTasks.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final startDate = validTasks.map((t) => t.startDate!).reduce((a, b) => a.isBefore(b) ? a : b);
      final daysViews = isDaily ? 30 : 365;
      DateTime initialStartDate = startDate;
      final today = DateTime.now();

      if (isDaily) {
        initialStartDate = today.subtract(const Duration(days: 2));
      }

      final controller = GanttController(
        startDate: initialStartDate,
        daysViews: daysViews,
      );
      controller.isWeekly = !isDaily;

      final List<GanttActivity> activities = validTasks.map((task) {
        return GanttActivity(
          key: task.id.toString(),
          start: task.startDate!,
          end: task.endDate!,
          title: task.taskName ?? 'Task',
          color: Colors.primaries[validTasks.indexOf(task) % Colors.primaries.length],
          completed: task.status,
        );
      }).toList();

      for (final milestone in widget.milestones) {
        if (milestone.date == null) continue;
        final date = DateTime(milestone.date!.year, milestone.date!.month, milestone.date!.day);
        activities.add(
          GanttActivity(
            key: 'milestone_${milestone.id}',
            start: date,
            end: date.add(const Duration(days: 1)),
            title: '',
            color: Colors.transparent,
            showCell: true,
            builder: (_) => Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.centerLeft,
              children: [
                Positioned(
                  left: 8,
                  child: Transform.rotate(
                    angle: 0.785398,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBF816C),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 32,
                  child: Text(
                    milestone.description ?? 'Milestone',
                    style: AppTextStyle.body14(),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      if (mounted) {
        setState(() {
          _controller = controller;
          _activities = activities;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      SystemChrome.setPreferredOrientations([
                        DeviceOrientation.portraitUp,
                        DeviceOrientation.portraitDown,
                      ]);
                      Navigator.pop(context);
                    },
                  ),

                  SizedBox(width: 25.w,),

                  Text(
                    "Kitchen Refurbishment Timeline",
                    style: AppTextStyle.title18().copyWith(fontSize: 12.sp),
                  ),
                  // const Spacer(),
                  // Container(
                  //   height: 35.h,
                  //   padding: const EdgeInsets.all(3),
                  //   decoration: BoxDecoration(
                  //     color: const Color(0xFFE5E5E5),
                  //     borderRadius: BorderRadius.circular(8),
                  //   ),
                  //   child: Row(
                  //     children: [
                  //       _buildToggleButton('Daily', true),
                  //       _buildToggleButton('Weekly', false),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _controller == null
                      ? const Center(child: Text('No timeline tasks available'))
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Gantt(
                            key: ValueKey<GanttController?>(_controller),
                            controller: _controller!,
                            activitiesAsync: (s, e, a) async => _activities,
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleButton(String label, bool value) {
    final isSelected = isDaily == value;
    return GestureDetector(
      onTap: () {
        if (isDaily != value) {
          setState(() {
            isDaily = value;
          });
          _updateGantt();
        }
      },
      child: Container(
        width: 55.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: AppTextStyle.style(
            fontSize: 10.sp,
            fontWeight: FontWeight.w400,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
}
