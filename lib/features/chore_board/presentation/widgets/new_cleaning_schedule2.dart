import 'dart:developer';

import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/custom_info_widget.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_constants/app_info_text.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';
import '../../controller/chore_board_controller.dart';
import 'new_cleaning_schedule3.dart';

class NewCleaningSchedule2 extends StatefulWidget {
  const NewCleaningSchedule2({super.key});

  @override
  State<NewCleaningSchedule2> createState() => _NewCleaningSchedule2State();
}

class _NewCleaningSchedule2State extends State<NewCleaningSchedule2> {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController selectDateController = TextEditingController();
  final TextEditingController lastCleanController = TextEditingController();
  final controller = Get.find<ChoreBoardController>();

  // ---------------- SELECTED VALUES ----------------

  var selectedFrequency = "Weekly";
  var selectedAssign = "";
  double level = 1;

  // ---------------- ERROR FLAGS ----------------
  bool roomNameError = false;
  bool taskNameError = false;
  bool frequencyError = false;
  bool dateError = false;
  bool lastCleanError = false;
  bool assignedError = false;
  bool scoreError = false;

  // ---------------- ERROR TEXTS ----------------
  String roomNameErrorText = "";
  String taskNameErrorText = "";
  String frequencyErrorText = "";
  String dateErrorText = "";
  String lastCleanErrorText = "";
  String assignedErrorText = "";
  String scoreErrorText = "";

  // ---------------- VALIDATE FORM ----------------
  void validateAndSubmit() {
    setState(() {
      roomNameError = !controller.roomNameList
          .any((room) => room.id == controller.selectedRoomId.value);

      taskNameError = taskNameController.text.trim().isEmpty;
      frequencyError = selectedFrequency.isEmpty;
      // dateError = selectDateController.text.trim().isEmpty;
      lastCleanError = lastCleanController.text.trim().isEmpty;
      assignedError = selectedAssign.isEmpty;
      scoreError = level == 0;

      roomNameErrorText = roomNameError ? "Please select a room" : "";
      taskNameErrorText = taskNameError ? "Task name is required" : "";
      frequencyErrorText = frequencyError ? "Please select frequency" : "";
      // dateErrorText = dateError ? "Select a date" : "";
      lastCleanErrorText = lastCleanError ? "Select last cleaned date" : "";
      assignedErrorText = assignedError ? "Please select a person" : "";
      scoreErrorText = scoreError ? "Please choose a score" : "";
    });

    // ❌ Stop if validation fails
    if (roomNameError ||
        taskNameError ||
        frequencyError ||
        // dateError ||
        lastCleanError ||
        assignedError ||
        scoreError) {
      return;
    }

    // ================= ADD TASK LOCALLY =================
    controller.addTaskLocal(
      roomId: controller.selectedRoomId.value,
      taskName: taskNameController.text.trim(),
      frequency: selectedFrequency,
      // date: selectDateController.text.trim(),
      lastCleanedDate: lastCleanController.text.trim(),
      assignedPersonId: selectedAssign,
      score: level,
    );

    // ================= RESET FORM =================
    taskNameController.clear();
    selectDateController.clear();
    lastCleanController.clear();

    selectedAssign = "";
    level = 1;

    // optional: force rebuild for slider / assign UI
    setState(() {});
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
                              color: Color(0xffd9d9d9)),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Review",
                          style: AppTextStyle.style(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff717171),
                          ),
                        ),
                      ],
                    ))
                  ],
                ),
                SizedBox(height: 30.h),

                Text(
                  "Add Cleaning Tasks",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 10.h),

                ///=========== Add Cleaning task
                Obx(() {
                  final roomList = controller.roomNameList;

                  // Create dropdown items
                  final items = <DropdownMenuItem<String>>[
                    DropdownMenuItem(
                      value: null,
                      child: Text("Select Room",
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff121212),
                          )),
                    ),
                    ...roomList.map((room) => DropdownMenuItem(
                          value: room.id.toString(), // use id as value
                          child: Text(room.roomName ?? 'N/A',
                              style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff121212),
                              )),
                        ))
                  ];

                  return Container(
                    height: 48.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0xfff3f3f3),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.selectedRoomId.value == 0
                            ? null
                            : controller.selectedRoomId.value.toString(),
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                          size: 16,
                          color: Color(0xff121212),
                        ),
                        items: items,
                        onChanged: (val) {
                          if (val != null) {
                            controller.selectedRoomId.value = int.parse(val);
                            if (roomNameError) {
                              setState(() { roomNameError = false; });
                            }
                            print(
                                '=========id is :${controller.selectedRoomId.value}');
                          }
                        },
                      ),
                    ),
                  );
                }),

                if (roomNameError)
                  Text(roomNameErrorText,
                      style: TextStyle(color: Colors.red, fontSize: 12)),

                SizedBox(height: 15.h),
                Obx(() {
                  final selectedRoomId = controller.selectedRoomId.value;

                  if (selectedRoomId == 0) {
                    return const SizedBox.shrink();
                  }

                  final room = controller.roomNameList.firstWhere(
                    (r) => r.id == selectedRoomId,
                  );

                  final roomTasks = controller.taskList
                      .where((task) => task.roomId == selectedRoomId)
                      .toList();

                  if (roomTasks.isEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tasks for ${room.roomName} (0)",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              vertical: 24, horizontal: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                width: 1, color: const Color(0xffe8e8e8)),
                            color: const Color(0xfff9f9f9),
                          ),
                          child: Center(
                            child: Column(
                              children: [
                                Icon(Icons.assignment_add,
                                    color: Colors.grey.shade400, size: 32),
                                SizedBox(height: 8.h),
                                Text(
                                  "No tasks added yet",
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff717171),
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  "Add a new task below for this room.",
                                  style: AppTextStyle.style(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Container(
                          height: 1.h,
                          width: double.infinity,
                          color: const Color(0xffe6e6e6),
                        ),
                      ],
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Tasks for ${room.roomName} (${roomTasks.length})",
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      ...roomTasks.map((task) => Container(
                            margin: EdgeInsets.only(bottom: 10.h),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  width: 1, color: const Color(0xffe8e8e8)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        task.taskName,
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          controller.taskList.removeWhere(
                                            (t) => t.id == task.id,
                                          );
                                        },
                                        child: SvgPicture.asset(
                                          AppImages.crossDelete,
                                          height: 20.h,
                                          width: 20.w,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5.h),
                                  Row(
                                    children: [
                                      Text(
                                        "Every ${task.frequency}",
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff717171),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      ClipOval(
                                        child: Container(
                                            height: 2,
                                            width: 2,
                                            color: Color(0xff717171)),
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        "Score: ${task.score.toInt()}/10",
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff717171),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      ClipOval(
                                        child: Container(
                                            height: 2,
                                            width: 2,
                                            color: Color(0xff717171)),
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        task.assignedTo == "Anyone"
                                            ? "Anyone"
                                            : (controller.assignPersonList
                                                    .firstWhereOrNull((p) =>
                                                        p.id.toString() ==
                                                        task.assignedTo)
                                                    ?.name ??
                                                task.assignedTo),
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff717171),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          )),
                      SizedBox(height: 20.h),
                      Container(
                        height: 1.h,
                        width: double.infinity,
                        color: const Color(0xffe6e6e6),
                      ),
                    ],
                  );
                }),
                SizedBox(height: 20.h),

                Text(
                  "Add New Task",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 15.h),

                /// Task name .............
                Text(
                  "Task Name",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 12.h),
                CustomTextField(
                  hintText: "e.g., Vacuum carpet, Clean windows, Wipe counters",
                  controller: taskNameController,
                  onChanged: (val) {
                    if (taskNameError) {
                      setState(() { taskNameError = false; });
                    }
                  },
                  height: 48.h,
                ),
                if (taskNameError)
                  Text(taskNameErrorText,
                      style: TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 18.h),

                /// -------------- FREQUENCY ----------------
                Text(
                  "Frequency",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 48.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(width: 1, color: Color(0xffcfdbd5))),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedFrequency,
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: Color(0xff121212),
                      ),
                      items: ["Weekly", "Daily", "Monthly"].map((value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedFrequency = val!;
                          frequencyError = false;
                        });
                        print("Selected: $val");
                      },
                    ),
                  ),
                ),
                if (frequencyError)
                  Text(frequencyErrorText,
                      style: TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 12.h),

                // -------------- DATE ----------------
                // Text(
                //   "Select Day",
                //   style: AppTextStyle.style(
                //     fontSize: 12.sp,
                //     fontWeight: FontWeight.w400,
                //     color: const Color(0xff121212),
                //   ),
                // ),SizedBox(height: 10.h),
                // CustomTextField(
                //   controller: selectDateController,
                //   read: true,
                //   rightIcon: SvgPicture.asset(
                //       AppImages.calendarIcon,
                //       height: 20.h,
                //       width: 20.w),
                //   onRightTap: () async {
                //     FocusScope.of(context)
                //         .requestFocus(FocusNode());
                //     DateTime? pickedDate =
                //     await showDatePicker(
                //       context: context,
                //       initialDate: DateTime.now(),
                //       firstDate: DateTime(2000),
                //       lastDate: DateTime(2100),
                //     );
                //     if (pickedDate != null) {
                //       selectDateController.text =
                //       "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                //     }
                //   },
                //   hintText: "DD/MM/YYYY",
                //   fieldColor: Colors.transparent,
                //   borderColor: Color(0xffebebeb),
                //   height: 45.h,
                // ),
                // if (dateError)
                //   Text(dateErrorText,
                //       style: TextStyle(color: Colors.red, fontSize: 12)),
                //
                // SizedBox(height: 12.h),

                /// -------------- LAST CLEANED ----------------
                Text(
                  "Last Cleaned",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 10.h),

                CustomTextField(
                  controller: lastCleanController,
                  read: true,
                  rightIcon: SvgPicture.asset(AppImages.calendarIcon,
                      height: 20.h, width: 20.w),
                  onRightTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        lastCleanController.text =
                            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                        lastCleanError = false;
                      });
                    }
                  },
                  hintText: "DD/MM/YYYY",
                  fieldColor: Colors.transparent,
                  borderColor: Color(0xffebebeb),
                  height: 45.h,
                ),

                if (lastCleanError)
                  Text(lastCleanErrorText,
                      style: TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 18.h),

                /// -------------- ASSIGN TO ----------------
                Text(
                  "Assigned To",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 12.h),

                /// assign member is calling here
                Obx(
                  () => SizedBox(
                    height: 38.h,
                    child: controller.assignPersonList.isEmpty
                        ? Center(
                            child: Text(
                              "No members found",
                              style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : ListView.separated(
                            separatorBuilder: (BuildContext context, index) =>
                                SizedBox(
                              width: 10.w,
                            ),
                            scrollDirection: Axis.horizontal,
                            itemCount: controller.assignPersonList.length,
                            itemBuilder: (BuildContext context, index) {
                              final person = controller.assignPersonList[index];

                              return GestureDetector(
                                onTap: () {
                                  selectedAssign = person.id.toString();
                                  assignedError = false;
                                  setState(() {});
                                },
                                child: Container(
                                  height: 38.h,
                                  //width: 95.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      width: 1,
                                      color: selectedAssign ==
                                              person.id.toString()
                                          ? Colors.black // <-- selected border
                                          : Color(
                                              0xffcfdbd5), // <-- normal border
                                    ),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 4.0, right: 4),
                                      child: Text(
                                        person.name ?? 'N/A',
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),

                SizedBox(
                  height: 12.h,
                ),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedAssign = "Anyone";
                      assignedError = false;
                    });
                  },
                  child: Container(
                    height: 38.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: selectedAssign == "Anyone"
                            ? Color(0xfff1f1f1)
                            : Colors.transparent,
                        border: Border.all(
                            width: 1,
                            color: selectedAssign == "Anyone"
                                ? Color(0xff121212)
                                : Color(0xffcfdbd5))),
                    child: Center(
                      child: Text(
                        "Anyone",
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                    ),
                  ),
                ),
                if (assignedError)
                  Text(assignedErrorText,
                      style: TextStyle(color: Colors.red, fontSize: 12)),

                SizedBox(height: 18.h),

                /// -------------- SCORE ----------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Cleanliness Contribution Score: ",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff121212),
                          ),
                        ),
                        Text(
                          "$level/10",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xffBF816C),
                          ),
                        ),
                      ],
                    ),

                    CustomInfoWidget(
                        text: InfoTextName.cleanlinessContributionScore),

                    // SvgPicture.asset(AppImages.infoIcon)
                  ],
                ),
                SizedBox(height: 12.h),
                Builder(
                  builder: (context) {
                    const Color activeColor = Color(0xffBF816C);
                    const Color inactiveColor = Colors.grey;

                    return Column(
                      children: [
                        SizedBox(height: 13.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(10, (index) {
                            bool isSelected =
                                index < level; // highlight up to level
                            return Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? activeColor : inactiveColor,
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: 8.h),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            double fullWidth = constraints.maxWidth;
                            final sliderKey = GlobalKey();

                            return GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onPanDown: (details) {
                                _updateLevel(details.globalPosition, sliderKey,
                                    fullWidth);
                              },
                              onPanUpdate: (details) {
                                _updateLevel(details.globalPosition, sliderKey,
                                    fullWidth);
                              },
                              child: SizedBox(
                                key: sliderKey,
                                height: 16.h,
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  clipBehavior: Clip.none,
                                  children: [
                                    // Grey background bar
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      top: 5.h,
                                      child: Container(
                                        height: 6.h,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(3),
                                          color: inactiveColor.withValues(alpha: 0.3),
                                        ),
                                      ),
                                    ),
                                    // Active filled bar
                                    Positioned(
                                      left: 0,
                                      top: 5.h,
                                      child: Container(
                                        height: 6.h,
                                        width: ((level - 1) / 9) * fullWidth,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(3),
                                          color: activeColor,
                                        ),
                                      ),
                                    ),
                                    // Knob
                                    Positioned(
                                      left: (level - 1) * (fullWidth / 9) - 8,
                                      top: 0,
                                      child: Container(
                                        height: 16.h,
                                        width: 16.h,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                          border: Border.all(
                                            color: Colors.black,
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
                if (scoreError)
                  Text(scoreErrorText,
                      style: TextStyle(color: Colors.red, fontSize: 12)),

                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Low Impact",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),
                    Text(
                      "High Impact",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18.h),

                /// Add task for kitchen
                CustomElevatedButton(
                    height: 36.h,
                    backgroundColor: Color(0xfff2e6e2),
                    textColor: Color(0xff121212),
                    onPressed: () {
                      validateAndSubmit();
                    },
                    text: "Add Task"),
                SizedBox(height: 30.h),

                /// UPDATE BUTTON
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back();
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
                      child: CustomElevatedButton(
                        onPressed: () {
                          if (controller.taskList.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text("Please add at least one task"),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                                margin: EdgeInsets.only(
                                  bottom: MediaQuery.of(context).size.height - 150,
                                  left: 20,
                                  right: 20,
                                ),
                              ),
                            );
                            return;
                          }
                          showDialog(
                            context: context,
                            builder: (context) => NewCleaningSchedule3(),
                          );
                        },
                        text: 'Continue',
                        height: 36.h,
                      ),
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

  void _updateLevel(Offset globalPosition, GlobalKey key, double fullWidth) {
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;
    final local = box.globalToLocal(globalPosition);

    double dx = local.dx.clamp(0, fullWidth);
    double unitWidth = fullWidth / 10;

    int newLevel = (dx / unitWidth).ceil().clamp(1, 10);

    if (newLevel.toDouble() != level) {
      setState(() {
        level = newLevel.toDouble();
        scoreError = false;
      });
      print("Selected level: $newLevel");
    }
  }
}
