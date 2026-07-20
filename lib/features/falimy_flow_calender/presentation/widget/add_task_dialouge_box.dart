

import 'dart:developer';
import 'package:alexavierhar_flutter/features/chore_board/controller/chore_board_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/controller/family_flow_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/model/event_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/helper/formate_time.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../settings/presentation/settings_screen.dart';
import 'custom_dropdown_btn2.dart';


import 'package:alexavierhar_flutter/features/falimy_flow_calender/data/model/family_flow_task_model.dart';

class AddTaskDialog extends StatefulWidget {
  final Function(CalendarEvent) onEventAdded;
  final Datum? taskToEdit;

  const AddTaskDialog({super.key, required this.onEventAdded, this.taskToEdit});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {

  /// All controller
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController selectedDateController = TextEditingController();
  final ChoreBoardController choreBoardController = Get.find<ChoreBoardController>();
  final FamilyFlowController  familyFlowController = Get.find<FamilyFlowController>();

  /// variables
  DateTime? startTIme;
  DateTime? endTime;
  DateTime? selectedDate;
  // Color ? selectedColor = Colors.blue;
  Color ? selectedColor;
  bool highPriority = false;
  String? selectedTaskType;
  String? selectedCategoryId;
  String? selectedPersonId;
  String? errorMessage;
  bool _isSubmitted = false;




  final List<Color> colors = [
    Colors.blue,
    Colors.green,
    Colors.red,
    Colors.orange,
    Colors.purple,
    Colors.pink
  ];

  // task type
  // final List<String> tasTypeList = ['in','out'];

  final List<String> tasTypeList = [
    'Task',
    'Reminder',
    'Event',
  ];

  @override
  void initState() {
    super.initState();
    // Ensure person list is loaded
    if (choreBoardController.assignPersonList.isEmpty) {
      choreBoardController.getAllPersonInfo();
    }

    if (widget.taskToEdit != null) {
      final task = widget.taskToEdit!;
      _titleController.text = task.title ?? '';
      
      if (task.date != null) {
        selectedDate = task.date;
        selectedDateController.text = DateFormat('dd/MM/yyyy').format(task.date!);
      }

      if (task.startTime != null && selectedDate != null) {
        final timeParts = task.startTime!.split(':');
        if (timeParts.length >= 2) {
          final hour = int.parse(timeParts[0]);
          final minute = int.parse(timeParts[1]);
          startTIme = DateTime(selectedDate!.year, selectedDate!.month, selectedDate!.day, hour, minute);
          startTimeController.text = formatTimeOfDay(TimeOfDay(hour: hour, minute: minute));
        }
      }

      if (task.endTime != null && selectedDate != null) {
        final timeParts = task.endTime!.split(':');
        if (timeParts.length >= 2) {
          final hour = int.parse(timeParts[0]);
          final minute = int.parse(timeParts[1]);
          endTime = DateTime(selectedDate!.year, selectedDate!.month, selectedDate!.day, hour, minute);
          endTimeController.text = formatTimeOfDay(TimeOfDay(hour: hour, minute: minute));
        }
      }

      selectedTaskType = _normalizeTaskType(task.type);
      selectedCategoryId = task.category;
      selectedPersonId = task.assignedBy?.id?.toString();
      
      if (task.colorCode != null) {
        selectedColor = parseColor(task.colorCode!);
        if (selectedColor != null) {
          final exists = colors.any((c) => c.toARGB32() == selectedColor!.toARGB32());
          if (!exists) {
            colors.add(selectedColor!);
          }
        }
      }
      highPriority = task.hightPriority == 1;
      if (highPriority) {
        selectedColor = Colors.red;
      }
    }
  }

  String? _normalizeTaskType(String? value) {
    if (value == null) return null;
    switch (value.toLowerCase()) {
      case 'task':
        return 'Task';
      case 'reminder':
        return 'Reminder';
      case 'event':
        return 'Event';
      default:
        return null;
    }
  }

  Color parseColor(String value) {
    try {
      if (value.startsWith('#')) {
        String hex = value.replaceAll('#', '');
        if (hex.length == 6) {
          hex = "FF$hex";
        }
        return Color(int.parse(hex, radix: 16));
      }
      return Color(int.parse(value));
    } catch (e) {
      return Colors.blue;
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    log('clicked  the function');
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        selectedDateController.text = DateFormat('dd/MM/yyyy').format(picked);
        errorMessage = null;
      });
    }

  }


  Future<void> _selectTime(BuildContext context, bool isStart) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        errorMessage = null;
        // ✅ CORRECTED: Use selected date instead of current date
        final baseDate = selectedDate ?? DateTime.now();
        final selectedDateTime = DateTime(
          baseDate.year,
          baseDate.month,
          baseDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        if (isStart) {
          startTIme = selectedDateTime;
          startTimeController.text = formatTimeOfDay(pickedTime);
        } else {
          endTime = selectedDateTime;
          endTimeController.text = formatTimeOfDay(pickedTime);
        }
      });
    }
  }


  void _createEvent() async {
    setState(() {
      _isSubmitted = true;
    });
    log("--------- EVENT DATA ---------");
    log("Task Type: $selectedTaskType");
    log("Title: ${_titleController.text}");
    log("Start Date: ${startTimeController.text}");
    log("End Date: ${endTimeController.text}");
    log("Assigned Person ID: $selectedPersonId");
    log("Category ID: $selectedCategoryId");
    log("Color Code: ${selectedColor?.toARGB32().toString()}");
    log("High Priority: ${highPriority ? 1 : 0}");
    log("--------------------------------");

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedColor == null) {
      setState(() {
        errorMessage = "The color code field is required.";
        _isSubmitted = false;
      });
      return;
    }

    String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate!);
    String formattedStartTime = DateFormat('HH:mm').format(startTIme!);
    String formattedEndTime = DateFormat('HH:mm').format(endTime!);

    // ✅ CORRECTED: Combine selected date with selected time
    DateTime combinedStartTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      startTIme!.hour,
      startTIme!.minute,
    );

    DateTime combinedEndTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      endTime!.hour,
      endTime!.minute,
    );

    // ✅ Ensure end time is after start time
    if (combinedEndTime.isBefore(combinedStartTime)) {
      combinedEndTime = combinedEndTime.add(const Duration(days: 1));
    }

    bool? isSuccess;
    if (widget.taskToEdit != null) {
      isSuccess = await familyFlowController.updateFamilyFlowTaskInfo(
        id: widget.taskToEdit!.id!,
        type: (selectedTaskType ?? "").toLowerCase(),
        title: _titleController.text,
        startTime: formattedStartTime,
        endTime: formattedEndTime,
        date: formattedDate,
        categoryId: 1,
        // categoryId: selectedCategoryId,
        assignedId: selectedPersonId,
        colorCode: selectedColor?.toARGB32().toString() ?? "",
        highPriority: highPriority ? 1 : 0,
        status: widget.taskToEdit!.status ?? "pending",
      );
    } else {
      isSuccess = await familyFlowController.adFamilyFlowTaskInfo(
        type: (selectedTaskType ?? "").toLowerCase(),
        title: _titleController.text,
        startTime: formattedStartTime,
        endTime: formattedEndTime,
        date: formattedDate,
        categoryId: 1,
        // categoryId: selectedCategoryId,
        assignedId: selectedPersonId,
        colorCode: selectedColor?.toARGB32().toString() ?? "",
        highPriority: highPriority ? 1 : 0,
      );
    }

    if (isSuccess == true) {
      Navigator.pop(context); // dialog close
    }
  }



  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              autovalidateMode: _isSubmitted ? AutovalidateMode.always : AutovalidateMode.disabled,
              child: Column(

               crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                      Text(
                        widget.taskToEdit != null
                            ? "Edit ${selectedTaskType ?? 'Task'}"
                            : "Add New ${selectedTaskType ?? 'Task'}",
                        style: AppTextStyle.title18(),
                      ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    )
                  ],
                ),
                const SizedBox(height: 12),

                /// Task type
                Text(
                  "Type",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 10.h),
                CustomDropdownField(
                  items: tasTypeList,
                  hintText: "Select Your Type",
                  value: selectedTaskType,
                  validator: (value) {
                    if (value == null) return "Please select task.";
                    return null;
                  },
                  onChanged: (value) {

                    setState(() {
                      selectedTaskType = value;
                      log("Selected: $value");
                      errorMessage = null;
                    });
                  },
                ),
                SizedBox(height: 4.h),

                if (selectedTaskType == "Task")
                  Padding(
                    padding: EdgeInsets.only(top: 8.h, left: 4.w),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check,
                          size: 14.sp,
                          color: const Color(0xff6B7280),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            "Tasks can be marked as completed on the calendar",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                if (selectedTaskType == "Reminder")
                  Padding(
                    padding: EdgeInsets.only(top: 8.h, left: 4.w),
                    child: Row(
                      children: [
                        Icon(
                          Icons.notifications,
                          size: 14.sp,
                          color: const Color(0xffB8860B),
                        ),
                        // Text(
                        //   "🔔",
                        //   style: TextStyle(fontSize: 13.sp),
                        // ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            "Reminders will notify users on the scheduled time",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                if (selectedTaskType == "Event")
                  Padding(
                    padding: EdgeInsets.only(top: 8.h, left: 4.w),
                    child: Row(
                      children: [
                        Icon(
                          Icons.event,
                          size: 14.sp,
                          color: const Color(0xff6B7280),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            "Events will appear on the calendar",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: 18.h),


                /// Task Title
                Text(
                  "Task Title", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: "What needs to be done",
                  controller: _titleController,
                  height: 48.h,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter a task title";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 18.h),


                /// Selected date
                Text(
                  "Date", style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff121212),
                ),),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: "Select Date",
                  controller: selectedDateController,
                  height: 48.h,
                  read: true,
                  onTap: () => _selectDate(context),
                  rightIcon: Icon(
                    Icons.access_time,
                    size: 22.sp,
                    color: AppColors.c979797,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a date";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 18.h),


                /// time
                Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Start Time",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 10.h),

                        CustomTextField(
                          hintText: "Select Start Time",
                          controller: startTimeController,
                          height: 48.h,
                          read: true,
                          onTap: () => _selectTime(context, true),
                          rightIcon: Icon(
                            Icons.access_time,
                            size: 22.sp,
                            color: AppColors.c979797,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select a start time";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "End Time",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 10.h),

                        CustomTextField(
                          hintText:"Select End Time",
                          controller:endTimeController,
                          height: 48.h,
                          read: true,
                          onTap: () => _selectTime(context, false),
                          rightIcon: Icon(
                            Icons.access_time,
                            size: 22.sp,
                            color: AppColors.c979797,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select an end time";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
                SizedBox(height: 18.h),


                /// Assigned to
                Text(
                  "Assigned To", style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff121212),
                ),),
                SizedBox(height: 10.h),


                Obx(() {
                  final List<String> dropdownItems = choreBoardController.assignPersonList.isEmpty
                      ? ["First please add the member"]
                      : choreBoardController.assignPersonList
                          .map((person) => (person.name != null && person.name!.isNotEmpty) ? person.name : person.email)
                          .whereType<String>()
                          .toList();

                  String? initialAssignValue;
                  if (selectedPersonId != null && choreBoardController.assignPersonList.isNotEmpty) {
                    final found = choreBoardController.assignPersonList
                        .firstWhereOrNull((e) => e.id.toString() == selectedPersonId);
                    if (found != null) {
                      initialAssignValue = (found.name != null && found.name!.isNotEmpty) ? found.name : found.email;
                    }
                  }

                  // Safely handle the case where the previously selected value is no longer in the updated items list
                  if (initialAssignValue != null && !dropdownItems.contains(initialAssignValue)) {
                    initialAssignValue = null;
                  }

                  return CustomDropdownField(
                    key: ValueKey(dropdownItems.join('-')), // Reset state when items change
                    items: dropdownItems,
                    hintText: "Assign to the person",
                    value: initialAssignValue,
                    validator: (value) {
                      if (value == null || value.isEmpty || value == "First please add the member") {
                        return "Please select a valid person.";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      if (value == "First please add the member" || choreBoardController.assignPersonList.isEmpty) {
                        selectedPersonId = null;
                        Get.toNamed(SettingsScreen.routeName);
                        return;
                      }
                      final selected = choreBoardController.assignPersonList
                          .firstWhere((e) {
                            final displayName = (e.name != null && e.name!.isNotEmpty) ? e.name : e.email;
                            return displayName == value;
                          });
                      selectedPersonId = selected.id.toString();
                      log("Selected id: $selectedPersonId");
                    },
                  );
                }),


                // SizedBox(height: 18.h),
                //
                //
                // /// Categories
                // Text(
                //   "Category", style: AppTextStyle.style(
                //   fontSize: 12.sp,
                //   fontWeight: FontWeight.w400,
                //   color: const Color(0xff121212),
                // ),),
                // SizedBox(height: 10.h),
                // // Category
                // Obx((){
                //   String? initialCatValue;
                //   if (selectedCategoryId != null && familyFlowController.categoryList.isNotEmpty) {
                //     final found = familyFlowController.categoryList
                //         .firstWhereOrNull((e) => e.id.toString() == selectedCategoryId.toString() || e.name == selectedCategoryId.toString());
                //     if (found != null) {
                //       initialCatValue = found.name;
                //     }
                //   }
                //   return CustomDropdownField(
                //     items: familyFlowController.categoryList.map((category)=>category.name).
                //     whereType<String>().toList(),
                //     hintText: "Select the category",
                //     value: initialCatValue,
                //     validator: (value) {
                //       if (value == null) return "Please select task.";
                //       return null;
                //     },
                //     onChanged: (value) {
                //       final selected = familyFlowController.categoryList
                //           .firstWhere((e) => e.name == value);
                //
                //       selectedCategoryId = selected.id.toString();
                //       log("Category ID: $selectedCategoryId");
                //
                //     },
                //   );
                // }),
                const SizedBox(height: 12),

                // Color Selection
                const Text("Color", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),


                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: colors.map((color) {
                      bool isSelected = selectedColor?.toARGB32() == color.toARGB32();

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedColor = color;
                            errorMessage = null;
                            if (color.toARGB32() == Colors.red.value) {
                              highPriority = true;
                            } else {
                              highPriority = false;
                            }
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: isSelected ? Colors.black : Colors.transparent,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: color,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),


                const SizedBox(height: 12),

                // High Priority
                Row(
                  children: [
                    Transform.scale(
                      scale: 1,
                      child: Checkbox(
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        value: highPriority,
                        activeColor: const Color(0xff7BA246),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2),

                        ),
                        onChanged: (val) {
                          setState(() {
                            highPriority = val ?? false;

                            if (highPriority) {
                              selectedColor = Colors.red;
                            } else{
                              selectedColor = null;

                            }
                          });
                        },
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "High Priority",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),



                // Row(
                //   children: [
                //     Checkbox(
                //       value: highPriority,
                //       onChanged: (val) => setState(() => highPriority = val ?? false),
                //     ),
                //     const Text("High Priority"),
                //   ],
                // ),
                if (errorMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    errorMessage!,
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                const SizedBox(height: 16),

                // Create Button
                Obx(() {
                  final isLoading = widget.taskToEdit != null
                      ? familyFlowController.isUpdateTaskLoading.value
                      : familyFlowController.isAddTaskLoading.value;

                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffBF816C),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: isLoading ? null : _createEvent,
                      child: isLoading
                          ? SizedBox(
                              height: 20.h,
                              width: 20.w,
                              child: const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              widget.taskToEdit != null
                                  ? "Save Changes"
                                  : "Create ${selectedTaskType ?? 'Task'}",
                              style: const TextStyle(fontSize: 16, color: Colors.white),
                            ),
                    ),
                  );
                }),
              ],
            ),
            ),
          ),
        ),
      ),
    );
  }
}