
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/chore_board_controller.dart';
import '../../data/models/chores_task_view_model.dart';


class TaskEditAlert extends StatefulWidget {
  final Task task;
  final String roomName;
  const TaskEditAlert({super.key,required this.task,required this.roomName});

  @override
  State<TaskEditAlert> createState() => _TaskEditAlertState();
}

class _TaskEditAlertState extends State<TaskEditAlert>  {

  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController selectDateController = TextEditingController();
  final TextEditingController lastCleanController = TextEditingController();
  final TextEditingController roomNameController = TextEditingController();

  final controller = Get.find<ChoreBoardController>();


  // ---------------- SELECTED VALUES ----------------


  var selectedFrequency = "Weekly";
  var selectedAssign = "";
  double level = 1;

  // ---------------- ERROR TEXTS ----------------
  String roomNameErrorText = "";
  String taskNameErrorText = "";
  String frequencyErrorText = "";
  String dateErrorText = "";
  String lastCleanErrorText = "";
  String assignedErrorText = "";
  String scoreErrorText = "";


  @override
  void initState() {
    super.initState();

    roomNameController.text = widget.roomName;
    taskNameController.text = widget.task.title ?? '';

    /// LAST CLEANED
    if (widget.task.lastCleaned != null) {
      lastCleanController.text =
          DateFormat('yyyy-MM-dd').format(widget.task.lastCleaned!);
    }

    /// ASSIGNED USER
    if (widget.task.assignedUser != null) {
      if (widget.task.assignedUser!.id != null) {
        selectedAssign = widget.task.assignedUser!.id.toString();
      } else if (widget.task.assignedUser!.name != null) {
        final person = controller.assignPersonList.firstWhereOrNull((p) => p.name == widget.task.assignedUser!.name);
        selectedAssign = person != null ? person.id.toString() : "Anyone";
      } else {
        selectedAssign = "Anyone";
      }
    } else {
      selectedAssign = "Anyone";
    }

    /// LEVEL (cleanliness score → 1-10)
    if (widget.task.cleanlinessScore != null) {
      double rawScore = 1.0;
      if (widget.task.cleanlinessScore is num) {
        rawScore = (widget.task.cleanlinessScore as num).toDouble();
      } else if (widget.task.cleanlinessScore is String) {
        rawScore = double.tryParse(widget.task.cleanlinessScore.toString()) ?? 10.0;
      }
      level = (rawScore > 10 ? rawScore / 10 : rawScore).roundToDouble().clamp(1.0, 10.0);
    }

    /// FREQUENCY (int → string)
    selectedFrequency = _mapFrequencyToLabel(widget.task.frequency);
  }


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



  // @override
  // void initState() {
  //   super.initState();
  //   roomNameController.text = widget.roomName;
  //   taskNameController.text = widget.task.title ?? '';
  //
  //   if (widget.task.date != null) {
  //     selectDateController.text =
  //         DateFormat('yyyy-MM-dd').format(widget.task.date!);
  //   }
  //
  //   if (widget.task.lastCleaned != null) {
  //     lastCleanController.text =
  //         DateFormat('yyyy-MM-dd').format(widget.task.lastCleaned!);
  //   }
  //
  //   if (widget.task.assignedUser != null) {
  //     selectedAssign = widget.task.assignedUser!.id.toString();
  //   }
  //
  //   if (widget.task.progress != null) {
  //     level = widget.task.progress!
  //         .clamp(1, 10)
  //
  //         .toDouble();
  //   }
  //
  //
  //   /// ---------------- FREQUENCY ----------------
  //   if (widget.task.frequency != null &&
  //       ["daily", "weekly", "monthly"]
  //           .contains(widget.task.frequency!.toLowerCase())) {
  //     selectedFrequency = _capitalize(widget.task.frequency!);
  //   } else {
  //     selectedFrequency = "Weekly"; // safe default
  //   }
  //
  //
  // }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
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
                      "Edit Task Schedule",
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


                Text(
                  "Room Name",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 10.h),

                CustomTextField(
                  hintText: "e.g., Vacuum carpet, Clean windows, Wipe counters",
                  controller: roomNameController,
                  height: 48.h,
                  read: true,
                ),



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
                    return const SizedBox.shrink();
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
                          border: Border.all(width: 1, color: const Color(0xffe8e8e8)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    child: Container(height: 2, width: 2, color: Color(0xff717171)),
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
                                    child: Container(height: 2, width: 2, color: Color(0xff717171)),
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    task.assignedTo,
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
                  "Edit Task",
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
                  height: 48.h,
                ),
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
                      border: Border.all(width: 1, color: Color(0xffcfdbd5))
                  ),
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
                        });
                        print("Selected: $val");
                      },
                    ),
                  ),
                ),
                SizedBox(height: 12.h),



                /// -------------- LAST CLEANED ----------------
                Text(
                  "Last Cleaned",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),SizedBox(height: 10.h),
                CustomTextField(
                  controller: lastCleanController,
                  read: true,
                  rightIcon: SvgPicture.asset(
                      AppImages.calendarIcon,
                      height: 20.h,
                      width: 20.w),
                  onRightTap: () async {
                    FocusScope.of(context)
                        .requestFocus(FocusNode());
                    DateTime? pickedDate =
                    await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (pickedDate != null) {
                      lastCleanController.text =
                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                    }
                  },
                  hintText: "DD/MM/YYYY",
                  fieldColor: Colors.transparent,
                  borderColor: Color(0xffebebeb),
                  height: 45.h,
                ),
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
                Obx(()=>SizedBox(
                  height: 38.h,
                  child: controller.assignPersonList.isEmpty?
                  Center(
                    child: Text(
                      "No members found",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  )
                      :ListView.separated(
                    separatorBuilder: (BuildContext context, index) =>SizedBox(width: 10.w,),
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.assignPersonList.length,
                    itemBuilder: (BuildContext context,index){
                      final person = controller.assignPersonList[index];

                      return GestureDetector(
                        onTap: (){
                          selectedAssign = person.id.toString();
                          setState(() {

                          });
                        },
                        child: Container(
                          height: 38.h,
                          //width: 95.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: selectedAssign == person.id.toString()
                                  ? const Color(0xfff1f1f1)
                                  : Colors.transparent,
                            border: Border.all(
                              width: 1,
                              color: selectedAssign == person.id.toString()
                                  ? const Color(0xff121212)
                                  : const Color(0xffcfdbd5),
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 4.0,right: 4),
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
                ),),
                SizedBox(height: 12.h,),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedAssign = "Anyone";
                    });
                  },
                  child: Container(
                    height: 38.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: selectedAssign == "Anyone" ? Color(0xfff1f1f1) : Colors.transparent ,
                        border: Border.all(width: 1, color: selectedAssign == "Anyone" ? Color(0xff121212) : Color(0xffcfdbd5))
                    ),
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


                SizedBox(height: 18.h),
                /// -------------- SCORE ----------------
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
                      "${level.toInt()}/10",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xffBF816C),
                      ),
                    ),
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
                            bool isSelected = index < level; // highlight up to level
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
                                _updateLevel(details.globalPosition, sliderKey, fullWidth);
                              },
                              onPanUpdate: (details) {
                                _updateLevel(details.globalPosition, sliderKey, fullWidth);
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
                                          borderRadius: BorderRadius.circular(3),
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
                                          borderRadius: BorderRadius.circular(3),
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
                Obx(() => CustomElevatedButton(
                  height: 36.h,
                  backgroundColor: AppColors.btnColor,
                  // textColor: AppColors.whiteColor,

                  /// 🔒 Disable button while loading
                  onPressed: controller.isLoadingUpdateTask.value
                      ? null
                      : () async {

                    // -------- BASIC VALIDATION --------
                    if (taskNameController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text("Task name is required"),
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

                    if (lastCleanController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text("Last cleaned date is required"),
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

                    final success = await controller.updateChoreRoomTask(
                      taskId: widget.task.id!,
                      taskName: taskNameController.text.trim(),
                      frequency: selectedFrequency,
                      lastCleaned: lastCleanController.text,
                      assignedBy: selectedAssign == "Anyone"
                          ? "anyone"
                          : int.tryParse(selectedAssign),
                      score: level,
                      impact: level >= 6,
                      status: "active",
                    );

                    if (success == true) {
                      Navigator.pop(context);
                    }
                  },

                  /// 🔁 Button child switch
                  child: controller.isLoadingUpdateTask.value
                      ? SizedBox(
                    height: 18.h,
                    width: 18.h,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                    ),
                  )
                      : Text(
                    "Edit Task",
                    style: AppTextStyle.body16(
                        fontWeight: FontWeight.w600,
                        color: AppColors.whiteColor
                    ).copyWith(fontSize: 14),
                  ),
                )),

                SizedBox(height: 30.h),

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
      });
      print("Selected level: $newLevel");
    }
  }



}







/// previous
// class TaskEditAlert extends StatefulWidget {
//   final Task task;
//   final String roomName;
//   const TaskEditAlert({super.key,required this.task,required this.roomName});
//
//   @override
//   State<TaskEditAlert> createState() => _TaskEditAlertState();
// }
//
// class _TaskEditAlertState extends State<TaskEditAlert>  {
//
//   final TextEditingController taskNameController = TextEditingController();
//   final TextEditingController selectDateController = TextEditingController();
//   final TextEditingController lastCleanController = TextEditingController();
//   final TextEditingController roomNameController = TextEditingController();
//
//   final controller = Get.find<ChoreBoardController>();
//
//
//   // ---------------- SELECTED VALUES ----------------
//
//
//   var selectedFrequency = "Weekly";
//   var selectedAssign = "";
//   double level = 1;
//
//   // ---------------- ERROR TEXTS ----------------
//   String roomNameErrorText = "";
//   String taskNameErrorText = "";
//   String frequencyErrorText = "";
//   String dateErrorText = "";
//   String lastCleanErrorText = "";
//   String assignedErrorText = "";
//   String scoreErrorText = "";
//
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     roomNameController.text = widget.roomName;
//     taskNameController.text = widget.task.title ?? '';
//
//     if (widget.task.date != null) {
//       selectDateController.text =
//           DateFormat('yyyy-MM-dd').format(widget.task.date!);
//     }
//
//     if (widget.task.lastCleaned != null) {
//       lastCleanController.text =
//           DateFormat('yyyy-MM-dd').format(widget.task.lastCleaned!);
//     }
//
//     if (widget.task.assignedUser != null) {
//       selectedAssign = widget.task.assignedUser!.id.toString();
//     }
//
//     if (widget.task.progress != null) {
//       level = widget.task.progress!
//           .clamp(1, 10)
//           .toDouble();
//     }
//
//
//     /// ---------------- FREQUENCY ----------------
//     if (widget.task.frequency != null &&
//         ["daily", "weekly", "monthly"]
//             .contains(widget.task.frequency!.toLowerCase())) {
//       selectedFrequency = _capitalize(widget.task.frequency!);
//     } else {
//       selectedFrequency = "Weekly"; // safe default
//     }
//
//
//   }
//
//   String _capitalize(String value) {
//     if (value.isEmpty) return value;
//     return value[0].toUpperCase() + value.substring(1).toLowerCase();
//   }
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.white,
//       insetPadding: const EdgeInsets.symmetric(horizontal: 15),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(
//           maxHeight: MediaQuery.of(context).size.height * 0.9,
//         ),
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 /// HEADER
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       "Edit Task Schedule",
//                       style: AppTextStyle.style(
//                         fontSize: 18.sp,
//                         fontWeight: FontWeight.w800,
//                         color: const Color(0xff121212),
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: SvgPicture.asset(
//                         AppImages.crossSvg,
//                         height: 24.h,
//                         width: 24.h,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 25.h),
//
//
//                 Text(
//                   "Room Name",
//                   style: AppTextStyle.style(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w600,
//                     color: const Color(0xff121212),
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//
//                 CustomTextField(
//                   hintText: "e.g., Vacuum carpet, Clean windows, Wipe counters",
//                   controller: roomNameController,
//                   height: 48.h,
//                   read: true,
//                 ),
//
//
//
//
//
//
//                 SizedBox(height: 15.h),
//                 Obx(() {
//                   final selectedRoomId = controller.selectedRoomId.value;
//
//                   if (selectedRoomId == 0) {
//                     return const SizedBox.shrink();
//                   }
//
//                   final room = controller.roomNameList.firstWhere(
//                         (r) => r.id == selectedRoomId,
//                   );
//
//                   final roomTasks = controller.taskList
//                       .where((task) => task.roomId == selectedRoomId)
//                       .toList();
//
//                   if (roomTasks.isEmpty) {
//                     return const SizedBox.shrink();
//                   }
//
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Tasks for ${room.roomName} (${roomTasks.length})",
//                         style: AppTextStyle.style(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w400,
//                           color: const Color(0xff121212),
//                         ),
//                       ),
//                       SizedBox(height: 12.h),
//
//                       ...roomTasks.map((task) => Container(
//                         margin: EdgeInsets.only(bottom: 10.h),
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(width: 1, color: const Color(0xffe8e8e8)),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Column(
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     task.taskName,
//                                     style: AppTextStyle.style(
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w500,
//                                       color: const Color(0xff121212),
//                                     ),
//                                   ),
//                                   GestureDetector(
//                                     onTap: () {
//                                       controller.taskList.removeWhere(
//                                             (t) => t.id == task.id,
//                                       );
//                                     },
//                                     child: SvgPicture.asset(
//                                       AppImages.crossDelete,
//                                       height: 20.h,
//                                       width: 20.w,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: 5.h),
//                               Row(
//                                 children: [
//                                   Text(
//                                     "Every ${task.frequency}",
//                                     style: AppTextStyle.style(
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w400,
//                                       color: const Color(0xff717171),
//                                     ),
//                                   ),
//                                   SizedBox(width: 4.w),
//                                   ClipOval(
//                                     child: Container(height: 2, width: 2, color: Color(0xff717171)),
//                                   ),
//                                   SizedBox(width: 4.w),
//                                   Text(
//                                     "Score: ${task.score.toInt()}/10",
//                                     style: AppTextStyle.style(
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w400,
//                                       color: const Color(0xff717171),
//                                     ),
//                                   ),
//                                   SizedBox(width: 4.w),
//                                   ClipOval(
//                                     child: Container(height: 2, width: 2, color: Color(0xff717171)),
//                                   ),
//                                   SizedBox(width: 4.w),
//                                   Text(
//                                     task.assignedTo,
//                                     style: AppTextStyle.style(
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w400,
//                                       color: const Color(0xff717171),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       )),
//
//                       SizedBox(height: 20.h),
//                       Container(
//                         height: 1.h,
//                         width: double.infinity,
//                         color: const Color(0xffe6e6e6),
//                       ),
//                     ],
//                   );
//                 }),
//                 SizedBox(height: 20.h),
//
//                 Text(
//                   "Edit Task",
//                   style: AppTextStyle.style(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: const Color(0xff121212),
//                   ),
//                 ),
//                 SizedBox(height: 15.h),
//
//
//                 /// Task name .............
//                 Text(
//                   "Task Name",
//                   style: AppTextStyle.style(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xff121212),
//                   ),
//                 ),
//                 SizedBox(height: 12.h),
//                 CustomTextField(
//                   hintText: "e.g., Vacuum carpet, Clean windows, Wipe counters",
//                   controller: taskNameController,
//                   height: 48.h,
//                 ),
//                 SizedBox(height: 18.h),
//
//
//
//                 /// -------------- FREQUENCY ----------------
//                 Text(
//                   "Frequency",
//                   style: AppTextStyle.style(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xff121212),
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//                 Container(
//                   height: 48.h,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(width: 1, color: Color(0xffcfdbd5))
//                   ),
//                   padding: const EdgeInsets.symmetric(horizontal: 12),
//                   child: DropdownButtonHideUnderline(
//                     child: DropdownButton<String>(
//                       value: selectedFrequency,
//                       icon: const Icon(
//                         Icons.keyboard_arrow_down,
//                         size: 16,
//                         color: Color(0xff121212),
//                       ),
//                       items: ["Weekly", "Daily", "Monthly"].map((value) {
//                         return DropdownMenuItem<String>(
//                           value: value,
//                           child: Text(
//                             value,
//                             style: AppTextStyle.style(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w500,
//                               color: const Color(0xff121212),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                       onChanged: (val) {
//                         setState(() {
//                           selectedFrequency = val!;
//                         });
//                         print("Selected: $val");
//                       },
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 12.h),
//
//
//
//                 /// -------------- LAST CLEANED ----------------
//                 Text(
//                   "Last Cleaned",
//                   style: AppTextStyle.style(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xff121212),
//                   ),
//                 ),SizedBox(height: 10.h),
//                 CustomTextField(
//                   controller: lastCleanController,
//                   read: true,
//                   rightIcon: SvgPicture.asset(
//                       AppImages.calendarIcon,
//                       height: 20.h,
//                       width: 20.w),
//                   onRightTap: () async {
//                     FocusScope.of(context)
//                         .requestFocus(FocusNode());
//                     DateTime? pickedDate =
//                     await showDatePicker(
//                       context: context,
//                       initialDate: DateTime.now(),
//                       firstDate: DateTime(2000),
//                       lastDate: DateTime(2100),
//                     );
//                     if (pickedDate != null) {
//                       lastCleanController.text =
//                       "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
//                     }
//                   },
//                   hintText: "DD/MM/YYYY",
//                   fieldColor: Colors.transparent,
//                   borderColor: Color(0xffebebeb),
//                   height: 45.h,
//                 ),
//                 SizedBox(height: 18.h),
//
//
//
//                 /// -------------- ASSIGN TO ----------------
//                 Text(
//                   "Assigned To",
//                   style: AppTextStyle.style(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: const Color(0xff121212),
//                   ),
//                 ),
//                 SizedBox(height: 12.h),
//
//                 /// assign member is calling here
//                 Obx(()=>SizedBox(
//                   height: 38.h,
//                   child: controller.assignPersonList.isEmpty?
//                   Center(
//                     child: Text(
//                       "No members found",
//                       style: AppTextStyle.style(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   )
//                       :ListView.separated(
//                     separatorBuilder: (BuildContext context, index) =>SizedBox(width: 10.w,),
//                     scrollDirection: Axis.horizontal,
//                     itemCount: controller.assignPersonList.length,
//                     itemBuilder: (BuildContext context,index){
//                       final person = controller.assignPersonList[index];
//
//                       return GestureDetector(
//                         onTap: (){
//                           selectedAssign = person.id.toString();
//                           setState(() {
//
//                           });
//                         },
//                         child: Container(
//                           height: 38.h,
//                           //width: 95.w,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             border: Border.all(
//                               width: 1,
//                               color: selectedAssign == person.id.toString()
//                                   ? Colors.black        // <-- selected border
//                                   : Color(0xffcfdbd5),  // <-- normal border
//                             ),
//                           ),
//                           child: Center(
//                             child: Padding(
//                               padding: const EdgeInsets.only(left: 4.0,right: 4),
//                               child: Text(
//                                 person.name ?? 'N/A',
//                                 style: AppTextStyle.style(
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w400,
//                                   color: const Color(0xff121212),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//
//                     },
//                   ),
//                 ),),
//                 SizedBox(height: 12.h,),
//                 GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedAssign = "Anyone";
//                     });
//                   },
//                   child: Container(
//                     height: 38.h,
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(8),
//                         color: selectedAssign == "Anyone" ? Color(0xfff1f1f1) : Colors.transparent ,
//                         border: Border.all(width: 1, color: selectedAssign == "Anyone" ? Color(0xff121212) : Color(0xffcfdbd5))
//                     ),
//                     child: Center(
//                       child: Text(
//                         "Anyone",
//                         style: AppTextStyle.style(
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w400,
//                           color: const Color(0xff121212),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//
//
//                 SizedBox(height: 18.h),
//                 /// -------------- SCORE ----------------
//                 Row(
//                   children: [
//                     Text(
//                       "Cleanliness Contribution Score: ",
//                       style: AppTextStyle.style(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: const Color(0xff121212),
//                       ),
//                     ),
//                     Text(
//                       "$level/10",
//                       style: AppTextStyle.style(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w700,
//                         color: const Color(0xffBF816C),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 12.h),
//                 Builder(
//                   builder: (context) {
//                     const Color activeColor = Color(0xffBF816C);
//                     const Color inactiveColor = Colors.grey;
//
//                     return Column(
//                       children: [
//                         SizedBox(height: 13.h),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: List.generate(10, (index) {
//                             bool isSelected = index < level; // highlight up to level
//                             return Text(
//                               '${index + 1}',
//                               style: TextStyle(
//                                 fontSize: 14.sp,
//                                 fontWeight: FontWeight.w600,
//                                 color: isSelected ? activeColor : inactiveColor,
//                               ),
//                             );
//                           }),
//                         ),
//                         SizedBox(height: 8.h),
//                         LayoutBuilder(
//                           builder: (context, constraints) {
//                             double fullWidth = constraints.maxWidth;
//                             final sliderKey = GlobalKey();
//
//                             return GestureDetector(
//                               behavior: HitTestBehavior.translucent,
//                               onPanDown: (details) {
//                                 _updateLevel(details.globalPosition, sliderKey, fullWidth);
//                               },
//                               onPanUpdate: (details) {
//                                 _updateLevel(details.globalPosition, sliderKey, fullWidth);
//                               },
//                               child: SizedBox(
//                                 key: sliderKey,
//                                 height: 16.h,
//                                 child: Stack(
//                                   alignment: Alignment.centerLeft,
//                                   clipBehavior: Clip.none,
//                                   children: [
//                                     // Grey background bar
//                                     Positioned(
//                                       left: 0,
//                                       right: 0,
//                                       top: 5.h,
//                                       child: Container(
//                                         height: 6.h,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(3),
//                                           color: inactiveColor.withOpacity(0.3),
//                                         ),
//                                       ),
//                                     ),
//                                     // Active filled bar
//                                     Positioned(
//                                       left: 0,
//                                       top: 5.h,
//                                       child: Container(
//                                         height: 6.h,
//                                         width: ((level - 1) / 9) * fullWidth,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(3),
//                                           color: activeColor,
//                                         ),
//                                       ),
//                                     ),
//                                     // Knob
//                                     Positioned(
//                                       left: (level - 1) * (fullWidth / 9) - 8,
//                                       top: 0,
//                                       child: Container(
//                                         height: 16.h,
//                                         width: 16.h,
//                                         decoration: BoxDecoration(
//                                           shape: BoxShape.circle,
//                                           color: Colors.white,
//                                           border: Border.all(
//                                             color: Colors.black,
//                                             width: 1.5,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//
//
//                 SizedBox(height: 12.h),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       "Low Impact",
//                       style: AppTextStyle.style(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: const Color(0xff121212),
//                       ),
//                     ),
//                     Text(
//                       "High Impact",
//                       style: AppTextStyle.style(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: const Color(0xff121212),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 18.h),
//
//
//                 /// Add task for kitchen
//                 Obx(() => CustomElevatedButton(
//                   height: 36.h,
//                   backgroundColor: AppColors.btnColor,
//                   // textColor: AppColors.whiteColor,
//
//                   /// 🔒 Disable button while loading
//                   onPressed: controller.isLoadingUpdateTask.value
//                       ? null
//                       : () async {
//
//                     // -------- BASIC VALIDATION --------
//                     if (taskNameController.text.trim().isEmpty) {
//                       Get.snackbar("Error", "Task name is required");
//                       return;
//                     }
//
//                     if (lastCleanController.text.isEmpty) {
//                       Get.snackbar("Error", "Last cleaned date is required");
//                       return;
//                     }
//
//                     final success = await controller.updateChoreRoomTask(
//                       taskId: widget.task.id!,
//                       taskName: taskNameController.text.trim(),
//                       frequency: selectedFrequency,
//                       lastCleaned: lastCleanController.text,
//                       assignedBy: selectedAssign == "Anyone"
//                           ? null
//                           : int.tryParse(selectedAssign),
//                       score: level,
//                       impact: level >= 6,
//                       status: "active",
//                     );
//
//                     if (success == true) {
//                       Navigator.pop(context);
//                     }
//                   },
//
//                   /// 🔁 Button child switch
//                   child: controller.isLoadingUpdateTask.value
//                       ? SizedBox(
//                     height: 18.h,
//                     width: 18.h,
//                     child: const CircularProgressIndicator(
//                       strokeWidth: 2,
//                       valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
//                     ),
//                   )
//                       : Text(
//                     "Edit Task",
//                     style: AppTextStyle.body16(
//                           fontWeight: FontWeight.w600,
//                             color: AppColors.whiteColor
//                         ).copyWith(fontSize: 14),
//                   ),
//                 )),
//
//                 SizedBox(height: 30.h),
//
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _updateLevel(Offset globalPosition, GlobalKey key, double fullWidth) {
//     final box = key.currentContext?.findRenderObject() as RenderBox?;
//     if (box == null) return;
//     final local = box.globalToLocal(globalPosition);
//
//     double dx = local.dx.clamp(0, fullWidth);
//     double unitWidth = fullWidth / 10;
//
//     int newLevel = (dx / unitWidth).ceil().clamp(1, 10);
//
//     if (newLevel.toDouble() != level) {
//       setState(() {
//         level = newLevel.toDouble();
//       });
//       print("Selected level: $newLevel");
//     }
//   }
//
//
//
// }
