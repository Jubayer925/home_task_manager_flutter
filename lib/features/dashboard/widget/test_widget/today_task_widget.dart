import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/controller/family_flow_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/screens/family_flow_calender_screen.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/widget/add_task_dialouge_box.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../util/app_colors/app_colors.dart';
import 'dashboard_container.dart';

class TodayTasksWidget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const TodayTasksWidget({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final familyFlowController = Get.find<FamilyFlowController>();
    final settingsController = Get.find<SettingsController>();

    // Trigger data fetch if not already done
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (familyFlowController.todayTaskList.isEmpty && 
          !familyFlowController.isTodayTaskLoading.value) {
        familyFlowController.getAllTodayTaskInfo();
      }
    });

    return Obx(() {
      if (familyFlowController.isTodayTaskLoading.value) {
        return CleanlinessShimmer(height: showAction == false ? 180.h : 240.h);
      }

      final tasks = familyFlowController.todayTaskList;
      final bool isEmpty = tasks.isEmpty;

      if (isEmpty) {
        if (showAction) {
          return SizedBox(
            height: 240.h,
            child: DashboardContainer(
              title: "Today's Tasks",
              chip: "Family Flow",
              onAction: onAction,
              isAdded: isAdded,
              showAction: true,
              showChip: showChip,
              child: EmptyDashboardCard(
                buttonText: 'Add Task',
                onTap: () {
                  if (settingsController.hasAddAccess("Family Flow")) {
                    showDialog(
                      context: context,
                      builder: (context) => AddTaskDialog(
                        onEventAdded: (event) {
                          familyFlowController.addEvent(event);
                          Navigator.pop(context);
                          familyFlowController.getAllTodayTaskInfo();
                        },
                      ),
                    );
                  } else {
                    settingsController.showAddDeniedMessage();
                  }
                },
                showAction: true,
                isCompact: false,
                isWithinContainer: true,
              ),
            ),
          );
        } else {
          return SizedBox(
            height: 180.h,
            child: EmptyDashboardCard(
              title: 'No tasks scheduled for today',
              buttonText: 'Add Task',
              onTap: () {
                if (settingsController.hasAddAccess("Family Flow")) {
                  showDialog(
                    context: context,
                    builder: (context) => AddTaskDialog(
                      onEventAdded: (event) {
                        familyFlowController.addEvent(event);
                        Navigator.pop(context);
                        familyFlowController.getAllTodayTaskInfo();
                      },
                    ),
                  );
                } else {
                  settingsController.showAddDeniedMessage();
                }
              },
            ),
          );
        }
      }

      return GestureDetector(
        onTap: () {
          if (tasks.isNotEmpty) {
            Get.toNamed(FamilyFlowCalendarStyleScreen.routeName);
          }
        },

        child: SizedBox(
          height: showAction == false ? 180.h : 240.h,
          child: DashboardContainer(
            title: "Today's Tasks",
            chip: "Family Flow",
            onAction: onAction,
            isAdded: isAdded,
            showAction: showAction,
            showChip: showChip,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...tasks.take(3).map((task) {
                      // Map hex color or use default
                      Color taskColor = const Color(0xffB07A59); // Fallback
                      if (task.colorCode != null) {
                        try {
                          String hex = task.colorCode!.replaceAll('#', '');
                          if (hex.length == 6) hex = "FF$hex";
                          taskColor = Color(int.parse(hex, radix: 16));
                        } catch (_) {}
                      }

                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: _taskRow(taskColor, task.title ?? "Untitled Task"),
                      );
                    }),

                    // Show only if there are more than 3 tasks
                    if (tasks.length > 3)
                      Padding(
                        padding: EdgeInsets.only(top: 0.h),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                            onTap: () {
                              Get.toNamed(FamilyFlowCalendarStyleScreen.routeName);
                            },
                            child: Text(
                                "View More (${tasks.length - 3})",
                              style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.btnColor // আপনার theme color
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),


                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     ...tasks.take(3).map((task) {
                //       // Map hex color or use default
                //       Color taskColor = const Color(0xffB07A59); // Fallback
                //       if (task.colorCode != null) {
                //         try {
                //           String hex = task.colorCode!.replaceAll('#', '');
                //           if (hex.length == 6) hex = "FF$hex";
                //           taskColor = Color(int.parse(hex, radix: 16));
                //         } catch (_) {}
                //       }
                //       return Padding(
                //         padding: EdgeInsets.only(bottom: 12.h),
                //         child: _taskRow(taskColor, task.title ?? "Untitled Task"),
                //       );
                //     }),
                //   ],
                // ),
                if (showAction == false) const Spacer(),
                Text.rich(
                  TextSpan(
                    text: "Total Tasks: ",
                    style: AppTextStyle.style(
                      fontSize: 11.sp,
                      color: const Color(0xff8A8A8A),
                    ),
                    children: [
                      TextSpan(
                        text: "${tasks.length}",
                        style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _taskRow(Color color, String task) {
    return Row(
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            task,
            style: AppTextStyle.style(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xff2D2D2D),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

