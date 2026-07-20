import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:shimmer/shimmer.dart';

import '../../controller/chore_board_controller.dart';
import '../../../home_scope/widget/room_task_card.dart';
import '../widgets/room_shimmer_widget.dart';
import '../widgets/task_edit_2_alert.dart';

class RoomTaskScreen extends StatefulWidget {
  final dynamic roomId;
  static const String routeName = '/room_task_screen';
  const RoomTaskScreen({super.key, required this.roomId});

  @override
  State<RoomTaskScreen> createState() => _RoomTaskScreenState();
}

class _RoomTaskScreenState extends State<RoomTaskScreen> {
  final choreBoardController = Get.find<ChoreBoardController>();

  @override
  void initState() {
    super.initState();
    choreBoardController.getAllTaskViewInfo(roomId: widget.roomId);
  }

  int calculateEveryDays(DateTime? date, DateTime? lastCleaned) {
    if (date == null || lastCleaned == null) return 0;

    final diff = date.difference(lastCleaned).inDays;
    return diff < 0 ? 0 : diff;
  }

  Color getTaskProgressColor(double score) {
    if (score <= 30) {
      return const Color(0xffD64545); // Red
    } else if (score > 30 && score <= 70) {
      return const Color(0xffDB6E00); // Orange
    } else {
      return const Color(0xff6F913D); // Light Green
    }
  }

  Color getTaskBgColor(double score) {
    if (score <= 30) {
      return const Color(0xFFFFCFCF); // Red bg
    } else if (score <= 70) {
      return const Color(0xFFFFE0C2); // Orange bg
    } else {
      return const Color(0xFFC8DDAF); // Green bg
    }
  }


  Color getCircularProgressColor(dynamic score) {
    if (score <= 3) {
      return const Color(0xffD64545);
    } else if (score > 3 && score <= 7) {
      return const Color(0xffDB6E00);
    } else {
      return const Color(0xff6F913D);
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
        automaticallyImplyLeading: false,
        elevation: 1,
        //backgroundColor: AppColors.backGroundColor,
        leading: Builder(
          builder: (context) {
            return GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
                // Get.back();
              },
              child: Padding(
                  padding: EdgeInsets.only(left: 8.w, bottom: 12.h, top: 12.h),
                  child: Icon(Icons.arrow_back_ios_new_rounded)),
            );
          },
        ),
        title: Text(
          'Chore Board',
          style: AppTextStyle.title18(),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 280.h,
                  color: Color(0xfff1eae5),
                ),
                Positioned(
                  left: 0,
                  top: 0,
                  right: 0,
                  bottom: 0,
                  child: Center(
                    child: Obx(() {
                      final isLoading =
                          choreBoardController.isAllChoresTaskLoading.value;
                      final imageUrl =
                          choreBoardController.taskData.value.choreIcon;

                      if (isLoading) {
                        return Shimmer.fromColors(
                          baseColor: AppColors.backGroundColor,
                          highlightColor: Colors.white,
                          child: Image.asset(
                            AppImages.bedroom3d,
                            height: 300.h,
                            width: 300.w,
                            fit: BoxFit.contain,
                          ),
                        );
                      }

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        child: CachedNetworkImage(
                          imageUrl: (imageUrl != null && imageUrl.isNotEmpty)
                              ? imageUrl
                              : 'https://via.placeholder.com/150',
                          height: 280.h,
                          width: 300.w,
                          fit: BoxFit.contain,

                          /// Loading Effect
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: AppColors.backGroundColor,
                            highlightColor: Colors.white,
                            child: Image.asset(
                              AppImages.bedroom3d,
                              height: 300.h,
                              width: 300.w,
                              fit: BoxFit.contain,
                            ),
                          ),

                          /// Error fallback
                          errorWidget: (context, url, error) => Image.asset(
                            AppImages.bedroom3d,
                            height: 300.h,
                            width: 300.w,
                            fit: BoxFit.contain,
                          ),

                          /// Smooth image appearance
                          fadeInDuration: const Duration(milliseconds: 400),
                          fadeOutDuration: const Duration(milliseconds: 200),
                        ),
                      );
                    }),
                  ),
                ),


                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Container(
                    //height: 77.h,
                   // width: 105.w,
                    decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.all(Radius.circular(12.r))),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Obx(() {
                            final score = choreBoardController.taskData.value.roomCleanlinessScore ?? 0;


                            print("========scccccccc=====================$score");

                            return CircularPercentIndicator(
                              radius: 20.0,
                              lineWidth: 8,
                              percent: (score / 10).clamp(0.0, 1.0),
                              center: Text(
                                score % 1 == 0
                                    ? score.toInt().toString()
                                    : score.toString(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              
                              progressColor: getCircularProgressColor(score),
                              backgroundColor: Colors.grey,
                              circularStrokeCap: CircularStrokeCap.round,
                            );
                          }),
                          SizedBox(height: 4.h,),
                          Text(
                            "Room Cleanliness",
                            style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff121212)),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),



            SizedBox(
              height: 45.h,
            ),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() {
                    return Text(
                      "All Tasks - ${choreBoardController.taskData.value.roomName ?? ''}",
                      style: AppTextStyle.style(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff121212),
                      ),
                    );
                  }),
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                            final taskData =
                                choreBoardController.taskData.value;
                            Get.dialog(
                              TaskEditAlert2(
                                choreBoardId: taskData.id ?? 0,
                                roomName: taskData.roomName ?? '',
                                existingTasks: taskData.tasks ?? [],
                              ),
                              barrierDismissible: false,
                            );
                          },
                          child: SvgPicture.asset(
                            AppImages.editIcon2,
                            height: 26.h,
                            width: 26.w,
                          )),
                      SizedBox(
                        width: 8.w,
                      ),
                      GestureDetector(
                        onTap: () {
                          choreBoardController.sortTasksByName();
                        },
                        child: Container(
                          height: 32.h,
                          width: 80.w,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFe9e5e2), // light background (adjust as needed)
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                               Text(
                                "Sort",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Obx(() => Icon(
                                choreBoardController.isTaskAscending.value
                                    ? Icons.arrow_drop_down
                                    : Icons.arrow_drop_up,
                                color: Colors.black,
                              )),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Obx(() {
                /// Loading
                if (choreBoardController.isAllChoresTaskLoading.value) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (_, __) => Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: RoomsShimmer(),
                    ),
                  );
                }

                final tasks = choreBoardController.taskData.value.tasks ?? [];

                ///  Empty state
                if (tasks.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 40.h),
                    child: Center(
                      child: Text(
                        "No tasks found",
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                }

                ///  Data loaded

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];

                    final totalDays = task.frequency ?? 0;
                    final passedDays = task.daysPassed ?? 0;

                    final remainingDays =
                        (totalDays - passedDays).clamp(0, totalDays);

                    final taskType = task.taskType ?? '';
                    final taskStatus = task.status ?? '';

                    Color progressColor;
                    Color bgColor;
                    String icon;
                    String statusText;

                    double cleanScore = 0;
                    if (task.cleanlinessScore != null) {
                      if (task.cleanlinessScore is num) {
                        cleanScore = (task.cleanlinessScore as num).toDouble();
                      } else if (task.cleanlinessScore is String) {
                        cleanScore = double.tryParse(task.cleanlinessScore) ?? 0.0;
                      }
                    }

                    bool toggleDisabled = false;

                    progressColor = getTaskProgressColor(cleanScore);
                    bgColor = getTaskBgColor(cleanScore);

                    if (cleanScore >= 100) {
                      icon = AppImages.ck;
                      statusText = "Completed";
                      toggleDisabled = false;
                    } else {
                      icon = AppImages.unck;
                      statusText = "Pending";
                      toggleDisabled = false;
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: RoomTaskCard(
                        key: ValueKey('task_${task.id}'),
                        title: task.title ?? '',

                        lastClean: task.lastCleaned == null
                            ? '--'
                            : DateFormat('dd MMM, EEEE')
                                .format(task.lastCleaned!),

                        every: "Every $totalDays days",

                        status: statusText,
                        statusColor: progressColor,
                        ckIcon: icon,

                        total: 100, // max score
                        complete: cleanScore <= 5 ? 5 : cleanScore.toInt(), // ensure minimum fill so color is visible

                        colors: [progressColor, progressColor],
                        bgColor: bgColor,
                        userName: (task.assignedUser?.name != null && task.assignedUser!.name!.isNotEmpty)
                            ? task.assignedUser!.name!
                            : 'Anyone',
                        isToggleDisabled: toggleDisabled,
                        onToggleTask: () async {
                          final result = await choreBoardController
                              .toggleChoreTaskCompletion(
                            taskId: task.id!,
                          );
                          // The optimistic update is already applied
                          // No need for additional refresh
                          return result;
                        },
                        isCompleted: icon == AppImages.ck,
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
