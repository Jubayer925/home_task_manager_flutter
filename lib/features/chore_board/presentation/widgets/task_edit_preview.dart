import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/chore_board_controller.dart';
import '../../data/models/chores_task_view_model.dart';
import '../screens/room_tasks_screen.dart';
import 'task_edit_2_alert.dart';

class TaskEditPreview extends StatefulWidget {
  final dynamic choreBoardId;
  final String roomName;
  final List<Task> remainingExisting;
  final List<PendingTask> pendingTasks;
  final Set<int> tasksToDelete;
  final Set<int> modifiedTaskIds;

  const TaskEditPreview({
    super.key,
    required this.choreBoardId,
    required this.roomName,
    required this.remainingExisting,
    required this.pendingTasks,
    required this.tasksToDelete,
    required this.modifiedTaskIds,
  });

  @override
  State<TaskEditPreview> createState() => _TaskEditPreviewState();
}

class _TaskEditPreviewState extends State<TaskEditPreview> {
  final controller = Get.find<ChoreBoardController>();

  String _mapFrequencyToLabel(int? freq) {
    switch (freq) {
      case 1:
        return "Daily";
      case 2:
        return "Weekly";
      case 3:
        return "Monthly";
      default:
        return "Weekly";
    }
  }

  String _mapLabelToFrequency(String label) {
    switch (label.toLowerCase()) {
      case "daily":
        return "daily";
      case "monthly":
        return "monthly";
      default:
        return "weekly";
    }
  }

  Future<void> _onSaveChanges() async {
    bool anyFailure = false;

    // 1. Delete removed tasks
    for (final taskId in widget.tasksToDelete) {
      final success = await controller.deleteChoreTask(taskId: taskId);
      if (success != true) anyFailure = true;
    }

    // 2. Update modified existing tasks
    for (final task in widget.remainingExisting) {
      if (widget.modifiedTaskIds.contains(task.id)) {
        String freqString = "weekly";
        if (task.frequency == 1) freqString = "daily";
        if (task.frequency == 3) freqString = "monthly";

        final lastCleanedStr = task.lastCleaned != null
            ? "${task.lastCleaned!.year}-${task.lastCleaned!.month.toString().padLeft(2, '0')}-${task.lastCleaned!.day.toString().padLeft(2, '0')}"
            : "";

        double rawScore = 0.0;
        if (task.cleanlinessScore != null) {
          if (task.cleanlinessScore is num) {
            rawScore = (task.cleanlinessScore as num).toDouble();
          } else if (task.cleanlinessScore is String) {
            rawScore = double.tryParse(task.cleanlinessScore.toString()) ?? 0.0;
          }
        }
        double finalScore = rawScore > 10 ? rawScore / 10 : rawScore;
        finalScore = finalScore.roundToDouble().clamp(1.0, 10.0);

        final success = await controller.updateAndAddChoreRoomTask(
          taskId: task.id!,
          choreId: widget.choreBoardId,
          taskName: task.title ?? "",
          frequency: freqString,
          lastCleaned: lastCleanedStr,
          assignedBy: task.assignedUser?.id,
          score: finalScore,
          impact: finalScore >= 6,
          status: "pending",
        );
        if (success != true) anyFailure = true;
      }
    }

    // 3. Add new pending tasks

    if (widget.pendingTasks.isNotEmpty) {
      for (final t in widget.pendingTasks) {
        final success = await controller.updateAndAddChoreRoomTask(
          choreId: widget.choreBoardId,
          taskName: t.taskName,
          frequency: _mapLabelToFrequency(t.frequency),
          lastCleaned: t.lastCleaned,
          assignedBy: t.assignedTo == "Anyone" || t.assignedTo.isEmpty
              ? "anyone"
              : int.tryParse(t.assignedTo),
          score: t.score.toDouble(),
          impact: t.score >= 6,
          status: "pending",
          // taskId দিবে না
        );

        if (success != true) {
          anyFailure = true;
        }
      }
    }


    // if (widget.pendingTasks.isNotEmpty) {
    //   final taskPayloads = widget.pendingTasks.map((t) {
    //     return {
    //       "task_name": t.taskName,
    //       "frequency": _mapLabelToFrequency(t.frequency),
    //       "last_cleaned": t.lastCleaned,
    //       "assigned_by": t.assignedTo == "Anyone" || t.assignedTo.isEmpty
    //           ? null
    //           : int.tryParse(t.assignedTo),
    //       "score": t.score.toInt(),
    //       "impact": t.score >= 6,
    //       "status": "pending",
    //     };
    //   }).toList();
    //
    //   final success = await controller.addTaskToExistingBoard(
    //     choreBoardId: widget.choreBoardId,
    //     tasks: taskPayloads,
    //   );
    //   if (success != true) anyFailure = true;
    // }

    if (!anyFailure && mounted) {
      await controller.refreshAllTaskInfo();
      Navigator.popUntil(
        context,
        ModalRoute.withName(RoomTaskScreen.routeName),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Edit Cleaning Schedule",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff121212),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        AppImages.crossSvg,
                        height: 24.h,
                        width: 24.h,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25.h),

                /// STEP INDICATOR (Step 3: Review is active)
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 4.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: const Color(0xff121212),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            "Rooms",
                            style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 4.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: const Color(0xff121212),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            "Tasks",
                            style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 4.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: const Color(0xff121212),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            "Review",
                            style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),

                Text(
                  "Review Your Changes",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 15.h),

                /// STATS SUMMARY
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        height: 65.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xfff3f3f3),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${widget.remainingExisting.length + widget.pendingTasks.length}",
                              style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff121212),
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              "Total Tasks",
                              style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Container(
                        height: 65.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xfff3f3f3),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${widget.pendingTasks.length}",
                              style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff121212),
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              "New Tasks",
                              style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Container(
                        height: 65.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xfff3f3f3),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${widget.tasksToDelete.length}",
                              style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff121212),
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              "Removed",
                              style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15.h),

                /// ROOM TASKS CONTAINER
                Container(
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(width: 1, color: const Color(0xffBF816C)),
                    color: const Color(0xffBF816C).withValues(alpha: 0.08),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// ROOM HEADER
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 20,
                                  width: 4,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    color: const Color(0xffBF816C),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Text(
                                  widget.roomName,
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "${widget.remainingExisting.length + widget.pendingTasks.length} Tasks",
                              style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 15.h),

                        /// TASK LIST
                        ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget.remainingExisting.length + widget.pendingTasks.length,
                          itemBuilder: (context, index) {
                            final isExisting = index < widget.remainingExisting.length;
                            final String title;
                            final String frequency;
                            final double score;
                            final String assignedTo;
                            final bool isModified;
                            final bool isNew;

                            if (isExisting) {
                              final task = widget.remainingExisting[index];
                              title = task.title ?? 'N/A';
                              frequency = _mapFrequencyToLabel(task.frequency);
                              double rawScore = 0.0;
                              if (task.cleanlinessScore != null) {
                                if (task.cleanlinessScore is num) {
                                  rawScore = (task.cleanlinessScore as num).toDouble();
                                } else if (task.cleanlinessScore is String) {
                                  rawScore = double.tryParse(task.cleanlinessScore.toString()) ?? 0.0;
                                }
                              }
                              score = (rawScore > 10 ? rawScore / 10 : rawScore).roundToDouble().clamp(0.0, 10.0);
                              assignedTo = task.assignedUser?.name ?? 'Anyone';
                              isModified = widget.modifiedTaskIds.contains(task.id);
                              isNew = false;
                            } else {
                              final task = widget.pendingTasks[index - widget.remainingExisting.length];
                              title = task.taskName;
                              frequency = task.frequency;
                              score = task.score;
                              assignedTo = task.assignedTo == "Anyone"
                                  ? "Anyone"
                                  : (controller.assignPersonList
                                      .firstWhereOrNull((p) => p.id.toString() == task.assignedTo)
                                      ?.name ?? task.assignedTo);
                              isModified = false;
                              isNew = true;
                            }

                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        if (isNew) ...[
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                                            decoration: BoxDecoration(
                                              color: const Color(0xffe6f4ea),
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              "NEW",
                                              style: TextStyle(
                                                color: const Color(0xff137333),
                                                fontSize: 8.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 6.w),
                                        ] else if (isModified) ...[
                                          Container(
                                            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                                            decoration: BoxDecoration(
                                              color: const Color(0xfffef7e0),
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              "EDITED",
                                              style: TextStyle(
                                                color: const Color(0xffb06000),
                                                fontSize: 8.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 6.w),
                                        ],
                                        Expanded(
                                          child: Text(
                                            title,
                                            style: AppTextStyle.style(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xff121212),
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        frequency,
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      ClipOval(
                                        child: Container(
                                          height: 2,
                                          width: 2,
                                          color: const Color(0xff717171),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        "${score.toInt()}/10",
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      ClipOval(
                                        child: Container(
                                          height: 2,
                                          width: 2,
                                          color: const Color(0xff717171),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      Container(
                                        constraints: BoxConstraints(maxWidth: 60.w),
                                        child: Text(
                                          assignedTo,
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: const Color(0xff121212),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30.h),

                /// SAVE BUTTONS
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 36.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(width: 1, color: const Color(0xffe2e2e2)),
                        ),
                        child: Center(
                          child: Text(
                            "Go Back",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Obx(() {
                        final isSaving = controller.isLoadingDeleteTask.value ||
                            controller.isLoadingAddTask.value ||
                            controller.isLoadingUpdateTask.value;

                        return CustomElevatedButton(
                          height: 36.h,
                          text: isSaving ? "Saving Changes..." : "Save Changes Now",
                          onPressed: isSaving ? null : _onSaveChanges,
                        );
                      }),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
