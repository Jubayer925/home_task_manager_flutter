import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';

import '../../controller/chore_board_controller.dart';

class NewCleaningSchedule3 extends StatefulWidget {
  const NewCleaningSchedule3({super.key});

  @override
  State<NewCleaningSchedule3> createState() => _NewCleaningSchedule3State();
}

class _NewCleaningSchedule3State extends State<NewCleaningSchedule3> {
  final controller = Get.find<ChoreBoardController>();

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
                      "New Cleaning Schedule",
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
                              color: Color(0xff121212)),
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
                    )),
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
                              color: Color(0xff121212)),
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
                    )),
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
                              color: Color(0xff121212)),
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
                    ))
                  ],
                ),
                SizedBox(height: 30.h),
                Text(
                  "Review Your Schedule",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: Container(
                      height: 65.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0xfff3f3f3)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Obx(
                            () => Text(
                              controller.roomNameList.length.toString(),
                              style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            "Rooms",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    )),
                    SizedBox(width: 12.w),
                    Expanded(
                        child: Container(
                      height: 65.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0xfff3f3f3)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            controller.taskList.length.toString(),
                            style: AppTextStyle.style(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff121212),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            "Tasks",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    ))
                  ],
                ),
                SizedBox(height: 15.h),
                Obx(() {
                  final rooms = controller.roomNameList;
                  final tasks = controller.taskList;

                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: rooms.length,
                    itemBuilder: (context, index) {
                      final room = rooms[index];

                      final roomTasks =
                          tasks.where((t) => t.roomId == room.id).toList();

                      if (roomTasks.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      final color = controller.getRoomColor(index);

                      return Container(
                        margin: EdgeInsets.only(bottom: 12.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(width: 1, color: color),
                          color: color.withValues(alpha: 0.08),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              /// ROOM HEADER
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 20,
                                        width: 4,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(2),
                                          color: color,
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(
                                        room.roomName ?? 'N/A',
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "${roomTasks.length} Tasks",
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
                                itemCount: roomTasks.length,
                                itemBuilder: (context, taskIndex) {
                                  final task = roomTasks[taskIndex];

                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 6.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          task.taskName,
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: const Color(0xff121212),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              task.frequency,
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
                                              "${task.score.toInt()}/10",
                                              style: AppTextStyle.style(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400,
                                                color: const Color(0xff121212),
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
                      );
                    },
                  );
                }),

                SizedBox(height: 30.h),

                /// UPDATE BUTTON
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
                            border:
                                Border.all(width: 1, color: Color(0xffe2e2e2))),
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
                    SizedBox(
                      width: 12.w,
                    ),
                    Expanded(
                      child: Obx(() => CustomElevatedButton(
                            height: 36.h,
                            text: controller.isChoreBoardStoreLoading.value
                                ? "Generating..."
                                : "Generate Plan Now",
                            onPressed: controller.isChoreBoardStoreLoading.value
                                ? null
                                : () async {
                                    ///  SAFETY CHECK
                                    if (controller.roomNameList.isEmpty ||
                                        controller.taskList.isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              "Please add at least one room and task"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    /// 🔹 take FIRST room (review screen logic)
                                    final selectedRoom =
                                        controller.roomNameList.first;

                                    final choresIconId =
                                        selectedRoom.choresIconId;
                                    final roomName = selectedRoom.roomName!;

                                    final activationDate = DateTime.now()
                                        .toIso8601String()
                                        .split('T')
                                        .first;

                                    final expirationDate = DateTime.now()
                                        .add(const Duration(days: 30))
                                        .toIso8601String()
                                        .split('T')
                                        .first;

                                    /// CALL API
                                    final success =
                                        await controller.addChoreBoardStore(
                                      choresIconId: choresIconId,
                                      roomName: roomName,
                                      description:
                                          "Auto generated cleaning schedule",
                                      status: "active",
                                      activationDate: activationDate,
                                      expirationDate: expirationDate,
                                    );

                                    ///  AFTER SUCCESS
                                    if (success == true && mounted) {
                                      /// 🧹 clear local state
                                      controller.roomNameList.clear();
                                      controller.taskList.clear();
                                      controller.selectedRoomId.value = 0;

                                      final messenger = ScaffoldMessenger.of(context);

                                      ///  CLOSE ALL DIALOGS SAFELY
                                      Navigator.popUntil(
                                        context,
                                        ModalRoute.withName(
                                            '/chore_board_screen'),
                                      );

                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: const Text("Chore board created"),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                          margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context).size.height - 150,
                                            left: 20,
                                            right: 20,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                          )),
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
