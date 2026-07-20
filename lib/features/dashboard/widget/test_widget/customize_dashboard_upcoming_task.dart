import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/controller/family_flow_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/widget/add_task_dialouge_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../../features/falimy_flow_calender/data/model/upcoming_task_model.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/screens/family_flow_calender_screen.dart';
import 'dashboard_container.dart';

class CustomizeDashboardUpcomingTasks extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const CustomizeDashboardUpcomingTasks({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final familyFlowController = Get.find<FamilyFlowController>();

    // Trigger data fetch if not already done
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (familyFlowController.upcomingTaskList.isEmpty &&
          !familyFlowController.isUpComingTaskLoading.value) {
        familyFlowController.getAllUpcomingTaskInfo();
      }
    });

    return Obx(() {
      if (familyFlowController.isUpComingTaskLoading.value) {
        return const CleanlinessShimmer();
      }

      final days = familyFlowController.upcomingTaskList;
      final bool isEmpty = days.isEmpty;

      if (isEmpty) {
        if (showAction) {
          return SizedBox(
            height: 240.h,
            child: DashboardContainer(
              title: "Upcoming Tasks Calendar",
              chip: "Family Flow",
              onAction: onAction,
              isAdded: isAdded,
              showAction: true,
              showChip: showChip,
              child: EmptyDashboardCard(
                buttonText: 'Add Task',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AddTaskDialog(
                      onEventAdded: (event) {
                        familyFlowController.addEvent(event);
                        Navigator.pop(context);
                        familyFlowController.getAllUpcomingTaskInfo();
                      },
                    ),
                  );
                },
                showAction: true,
                isCompact: false,
                isWithinContainer: true,
              ),
            ),
          );
        } else {
          return EmptyDashboardCard(
            title: 'No upcoming tasks scheduled',
            buttonText: 'Add Task',
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AddTaskDialog(
                  onEventAdded: (event) {
                    familyFlowController.addEvent(event);
                    Navigator.pop(context);
                    familyFlowController.getAllUpcomingTaskInfo();
                  },
                ),
              );
            },
          );
        }
      }

      if (!showAction) {
        // DASHBOARD VIEW
        return GestureDetector(
          onTap: () {
            Get.toNamed(FamilyFlowCalendarStyleScreen.routeName);
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Upcoming Tasks Calendar",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4A4A4A),
                ),
              ),
              SizedBox(height: 12.h),
              // We could show month here if we had it easily accessible
              // For now, list the upcoming tasks
              ...days.take(3).map((e) => _dayItem(e)),
            ],
          ),
        ),
      );
    }

    // CUSTOMIZE VIEW
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: const Color(0xffF4F4F4),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xff6C8E3D)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Upcoming Tasks Calendar",
                  style: AppTextStyle.style(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (showAction)
                  GestureDetector(
                    onTap: onAction,
                    child: Container(
                      height: 34.w,
                      width: 34.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xff6C8E3D),
                      ),
                      child: Icon(
                        isAdded ? Icons.remove : Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),

            if (showChip) ...[
              SizedBox(height: 6.h),

              /// CHIP
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xffEAEAEA),
                  border: Border.all(color: const Color(0xffD0D0D0)),
                ),
                child: Text(
                  "Family Flow",
                  style: AppTextStyle.style(fontSize: 11.sp),
                ),
              ),
            ],

            SizedBox(height: 12.h),

            /// INNER CARD
            Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...days.take(3).map((e) => _dayItem(e)),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _dayItem(DayData day) {
    if (day.tasks == null || day.tasks!.isEmpty) return const SizedBox.shrink();

    // Map the tasks of this day
    return Column(
      children: day.tasks!.map((task) => _taskRow(day, task)).toList(),
    );
  }

  Widget _taskRow(DayData day, Task task) {
    // Map hex color or use default
    Color taskColor = const Color(0xff6C8E3D); // Default
    if (task.color != null) {
      try {
        String hex = task.color.toString().replaceAll('#', '');
        if (hex.length == 6) hex = "FF$hex";
        taskColor = Color(int.parse(hex, radix: 16));
      } catch (_) {}
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          /// DATE COLUMN
          SizedBox(
            width: 60.w,
            child: Column(
              children: [
                Text(
                  day.dayName ?? "",
                  style: AppTextStyle.style(fontSize: 13.sp),
                ),
                Text(
                  day.day ?? "",
                  style: AppTextStyle.style(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          /// TASK CARD
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: taskColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10.r),
                border: Border(
                  left: BorderSide(
                    color: taskColor,
                    width: 3,
                  ),
                ),
              ),
              child: Text(
                task.title ?? "",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  color: taskColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

