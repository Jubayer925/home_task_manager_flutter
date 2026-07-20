import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/chore_board_controller.dart';
import '../../data/models/chores_task_view_model.dart';
import 'task_edit_preview.dart';


/// A local model that represents a task added in this editing session
/// (not yet persisted to the server).
class PendingTask {
  final int localId;
  String taskName;
  String frequency;
  String lastCleaned;
  String assignedTo; // personId string or "Anyone"
  double score;

  PendingTask({
    required this.localId,
    required this.taskName,
    required this.frequency,
    required this.lastCleaned,
    required this.assignedTo,
    required this.score,
  });
}


/// TaskEditAlert2 – opened from the edit icon on RoomTaskScreen.
/// Shows the same UI as NewCleaningSchedule2 but:
///   - room is fixed (no dropdown) – shown as a read-only field
///   - existing tasks are pre-filled from the API
///   - user can delete existing tasks (via API on Continue)
///   - user can add new tasks (locally, submitted on Continue)
class TaskEditAlert2 extends StatefulWidget {
  /// The chore board id (== TaskData.id from getAllTaskViewInfo response)
  final int choreBoardId;
  final String roomName;
  final List<Task> existingTasks;

  const TaskEditAlert2({
    super.key,
    required this.choreBoardId,
    required this.roomName,
    required this.existingTasks,
  });

  @override
  State<TaskEditAlert2> createState() => _TaskEditAlert2State();
}

class _TaskEditAlert2State extends State<TaskEditAlert2> {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController lastCleanController = TextEditingController();
  final controller = Get.find<ChoreBoardController>();

  // ---- SELECTED VALUES for the "Add New Task" form ----
  var selectedFrequency = "Weekly";
  var selectedAssign = "";
  double level = 1;

  // ---- ERROR FLAGS ----
  bool taskNameError = false;
  bool frequencyError = false;
  bool lastCleanError = false;
  bool assignedError = false;
  bool scoreError = false;

  // ---- ERROR TEXTS ----
  String taskNameErrorText = "";
  String frequencyErrorText = "";
  String lastCleanErrorText = "";
  String assignedErrorText = "";
  String scoreErrorText = "";

  // ---- STATE ----
  /// Existing tasks that are still shown (not yet marked for removal)
  late List<Task> _remainingExisting;

  /// IDs of existing tasks the user wants to delete
  final Set<int> _tasksToDelete = {};

  /// Newly added tasks (not yet in API)
  final List<PendingTask> _pendingTasks = [];

  int _pendingIdCounter = 0;

  // ---- EDITING STATE ----
  Task? _editingExistingTask;
  PendingTask? _editingPendingTask;
  final Set<int> _modifiedTaskIds = {};

  @override
  void initState() {
    super.initState();
    _remainingExisting = List<Task>.from(widget.existingTasks);
  }

  void _selectTaskForEditing(Task task) {
    setState(() {
      _editingExistingTask = task;
      _editingPendingTask = null;

      taskNameController.text = task.title ?? "";
      selectedFrequency = _mapFrequencyToLabel(task.frequency);
      
      if (task.lastCleaned != null) {
        lastCleanController.text =
            "${task.lastCleaned!.year}-${task.lastCleaned!.month.toString().padLeft(2, '0')}-${task.lastCleaned!.day.toString().padLeft(2, '0')}";
      } else {
        lastCleanController.clear();
      }

      if (task.assignedUser != null) {
        if (task.assignedUser!.id != null) {
          selectedAssign = task.assignedUser!.id.toString();
        } else if (task.assignedUser!.name != null) {
          final person = controller.assignPersonList.firstWhereOrNull((p) => p.name == task.assignedUser!.name);
          selectedAssign = person != null ? person.id.toString() : "Anyone";
        } else {
          selectedAssign = "Anyone";
        }
      } else {
        selectedAssign = "Anyone";
      }
      double rawScore = 1.0;
      if (task.cleanlinessScore != null) {
        if (task.cleanlinessScore is num) {
          rawScore = (task.cleanlinessScore as num).toDouble();
        } else if (task.cleanlinessScore is String) {
          rawScore = double.tryParse(task.cleanlinessScore.toString()) ?? 10.0;
        }
      }
      level = (rawScore > 10 ? rawScore / 10 : rawScore).roundToDouble().clamp(1.0, 10.0);
      
      // Clear errors
      taskNameError = false;
      frequencyError = false;
      lastCleanError = false;
      assignedError = false;
      scoreError = false;
    });
  }

  void _selectPendingTaskForEditing(PendingTask task) {
    setState(() {
      _editingExistingTask = null;
      _editingPendingTask = task;

      taskNameController.text = task.taskName;
      selectedFrequency = task.frequency;
      lastCleanController.text = task.lastCleaned;
      selectedAssign = task.assignedTo;
      level = task.score;

      // Clear errors
      taskNameError = false;
      frequencyError = false;
      lastCleanError = false;
      assignedError = false;
      scoreError = false;
    });
  }

  @override
  void dispose() {
    taskNameController.dispose();
    lastCleanController.dispose();
    super.dispose();
  }

  // ---- HELPERS ----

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

  // ---- VALIDATE & ADD OR UPDATE TASK LOCALLY ----
  void _validateAndAddTask() {
    setState(() {
      taskNameError = taskNameController.text.trim().isEmpty;
      frequencyError = selectedFrequency.isEmpty;
      lastCleanError = lastCleanController.text.trim().isEmpty;
      assignedError = selectedAssign.isEmpty;
      scoreError = level == 0;

      taskNameErrorText = taskNameError ? "Task name is required" : "";
      frequencyErrorText = frequencyError ? "Please select frequency" : "";
      lastCleanErrorText = lastCleanError ? "Select last cleaned date" : "";
      assignedErrorText = assignedError ? "Please select a person" : "";
      scoreErrorText = scoreError ? "Please choose a score" : "";
    });

    if (taskNameError || frequencyError || lastCleanError || assignedError || scoreError) {
      return;
    }

    setState(() {
      if (_editingExistingTask != null) {
        // Update existing task in place
        _editingExistingTask!.title = taskNameController.text.trim();
        _editingExistingTask!.frequency = selectedFrequency == "Daily"
            ? 1
            : selectedFrequency == "Weekly"
                ? 2
                : 3;
        _editingExistingTask!.lastCleaned =
            DateTime.tryParse(lastCleanController.text.trim());
        _editingExistingTask!.cleanlinessScore = level.toInt();
        
        if (selectedAssign == "Anyone" || selectedAssign.isEmpty) {
          _editingExistingTask!.assignedUser = null;
        } else {
          final person = controller.assignPersonList.firstWhereOrNull(
            (p) => p.id.toString() == selectedAssign,
          );
          if (person != null) {
            _editingExistingTask!.assignedUser = AssignedUser(
              id: person.id,
              name: person.name,
              avatar: person.avatar,
            );
          }
        }
        
        if (_editingExistingTask!.id != null) {
          _modifiedTaskIds.add(_editingExistingTask!.id!);
        }
        _editingExistingTask = null;
      } else if (_editingPendingTask != null) {
        // Update pending task in place
        _editingPendingTask!.taskName = taskNameController.text.trim();
        _editingPendingTask!.frequency = selectedFrequency;
        _editingPendingTask!.lastCleaned = lastCleanController.text.trim();
        _editingPendingTask!.assignedTo = selectedAssign;
        _editingPendingTask!.score = level;
        _editingPendingTask = null;
      } else {
        // Add new pending task
        _pendingTasks.add(PendingTask(
          localId: _pendingIdCounter++,
          taskName: taskNameController.text.trim(),
          frequency: selectedFrequency,
          lastCleaned: lastCleanController.text.trim(),
          assignedTo: selectedAssign,
          score: level,
        ));
      }

      // Reset form
      taskNameController.clear();
      lastCleanController.clear();
      selectedAssign = "";
      level = 1;
      taskNameError = false;
      frequencyError = false;
      lastCleanError = false;
      assignedError = false;
      scoreError = false;
    });
  }

  // ---- REMOVE EXISTING TASK FROM LIST ----
  void _removeExistingTask(Task task) {
    setState(() {
      if (_editingExistingTask?.id == task.id) {
        _editingExistingTask = null;
        taskNameController.clear();
        lastCleanController.clear();
        selectedAssign = "";
        level = 1;
      }
      _remainingExisting.removeWhere((t) => t.id == task.id);
      if (task.id != null) {
        _tasksToDelete.add(task.id!);
        _modifiedTaskIds.remove(task.id!);
      }
    });
  }

  // ---- REMOVE PENDING TASK ----
  void _removePendingTask(PendingTask task) {
    setState(() {
      if (_editingPendingTask?.localId == task.localId) {
        _editingPendingTask = null;
        taskNameController.clear();
        lastCleanController.clear();
        selectedAssign = "";
        level = 1;
      }
      _pendingTasks.removeWhere((t) => t.localId == task.localId);
    });
  }

  // ---- CONTINUE TO REVIEW SCREEN ----
  Future<void> _onContinue() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => TaskEditPreview(
        choreBoardId: widget.choreBoardId,
        roomName: widget.roomName,
        remainingExisting: _remainingExisting,
        pendingTasks: _pendingTasks,
        tasksToDelete: _tasksToDelete,
        modifiedTaskIds: _modifiedTaskIds,
      ),
    );
  }

  // ---- SLIDER HELPER ----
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
    }
  }

  // ---- BUILD ----
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
                // ---- HEADER ----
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

                // ---- STEP INDICATOR (same as NewCleaningSchedule2) ----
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
                              color: const Color(0xffd9d9d9),
                            ),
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
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),

                // ---- SECTION TITLE ----
                Text(
                  "Edit Cleaning Tasks",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 10.h),

                // ---- ROOM NAME (read-only) ----
                Container(
                  height: 48.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xfff3f3f3),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.roomName,
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15.h),

                // ---- EXISTING TASKS LIST ----
                _buildExistingTasksSection(),

                // ---- PENDING (NEWLY ADDED) TASKS LIST ----
                _buildPendingTasksSection(),

                SizedBox(height: 20.h),

                // ---- ADD NEW TASK FORM ----
                Text(
                  "Add New Task",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 15.h),

                // Task Name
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
                if (taskNameError)
                  Text(taskNameErrorText,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 18.h),

                // Frequency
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
                    border: Border.all(width: 1, color: const Color(0xffcfdbd5)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedFrequency,
                      icon: const Icon(Icons.keyboard_arrow_down,
                          size: 16, color: Color(0xff121212)),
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
                        setState(() => selectedFrequency = val!);
                      },
                    ),
                  ),
                ),
                if (frequencyError)
                  Text(frequencyErrorText,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 12.h),

                // Last Cleaned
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
                  rightIcon: SvgPicture.asset(
                    AppImages.calendarIcon,
                    height: 20.h,
                    width: 20.w,
                  ),
                  onRightTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    final pickedDate = await showDatePicker(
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
                  borderColor: const Color(0xffebebeb),
                  height: 45.h,
                ),
                if (lastCleanError)
                  Text(lastCleanErrorText,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 18.h),

                // Assigned To
                Text(
                  "Assigned To",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                SizedBox(height: 12.h),
                Obx(() => SizedBox(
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
                    separatorBuilder: (_, __) => SizedBox(width: 10.w),
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.assignPersonList.length,
                    itemBuilder: (context, index) {
                      final person = controller.assignPersonList[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedAssign = person.id.toString();
                          });
                        },
                        child: Container(
                          height: 38.h,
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
                              padding:
                              const EdgeInsets.symmetric(horizontal: 4),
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
                )),
                SizedBox(height: 12.h),
                GestureDetector(
                  onTap: () {
                    setState(() => selectedAssign = "Anyone");
                  },
                  child: Container(
                    height: 38.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: selectedAssign == "Anyone"
                          ? const Color(0xfff1f1f1)
                          : Colors.transparent,
                      border: Border.all(
                        width: 1,
                        color: selectedAssign == "Anyone"
                            ? const Color(0xff121212)
                            : const Color(0xffcfdbd5),
                      ),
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
                if (assignedError)
                  Text(assignedErrorText,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                SizedBox(height: 18.h),

                // Score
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
                          "${level.toInt()}/10",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xffBF816C),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                _buildScoreSlider(),
                if (scoreError)
                  Text(scoreErrorText,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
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

                // Add / Update Task Button
                Row(
                  children: [
                    Expanded(
                      child: CustomElevatedButton(
                        height: 36.h,
                        backgroundColor: const Color(0xfff2e6e2),
                        textColor: const Color(0xff121212),
                        onPressed: _validateAndAddTask,
                        text: (_editingExistingTask != null || _editingPendingTask != null)
                            ? "Update Task"
                            : "Add Task",
                      ),
                    ),
                    if (_editingExistingTask != null || _editingPendingTask != null) ...[
                      SizedBox(width: 12.w),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _editingExistingTask = null;
                            _editingPendingTask = null;
                            taskNameController.clear();
                            lastCleanController.clear();
                            selectedFrequency = "Weekly";
                            selectedAssign = "";
                            level = 1;
                            taskNameError = false;
                            frequencyError = false;
                            lastCleanError = false;
                            assignedError = false;
                            scoreError = false;
                          });
                        },
                        child: Container(
                          height: 36.h,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(width: 1, color: const Color(0xffe2e2e2)),
                          ),
                          child: Center(
                            child: Text(
                              "Cancel",
                              style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: 30.h),

                // Continue / Go Back row
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        height: 36.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              width: 1, color: const Color(0xffe2e2e2)),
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
                      child: CustomElevatedButton(
                        onPressed: _onContinue,
                        text: "Continue",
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

  // ---- EXISTING TASKS SECTION ----
  Widget _buildExistingTasksSection() {
    final allTasks = _remainingExisting.map((t) {
      double rawScore = 0.0;
      if (t.cleanlinessScore != null) {
        if (t.cleanlinessScore is num) {
          rawScore = (t.cleanlinessScore as num).toDouble();
        } else if (t.cleanlinessScore is String) {
          rawScore = double.tryParse(t.cleanlinessScore.toString()) ?? 0.0;
        }
      }
      double finalScore = rawScore > 10 ? rawScore / 10 : rawScore;

      return _TaskItem(
        id: t.id,
        title: t.title ?? 'N/A',
        frequencyLabel: _mapFrequencyToLabel(t.frequency),
        score: finalScore.roundToDouble().clamp(0.0, 10.0),
        assignedTo: t.assignedUser?.name ?? 'Anyone',
        isExisting: true,
      );
    }).toList();

    if (allTasks.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Tasks for ${widget.roomName} (0)",
            style: AppTextStyle.style(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xff121212),
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(width: 1, color: const Color(0xffe8e8e8)),
              color: const Color(0xfff9f9f9),
            ),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.assignment_add,
                      color: Colors.grey.shade400, size: 32),
                  SizedBox(height: 8.h),
                  Text(
                    "No tasks yet",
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
          Container(height: 1.h, width: double.infinity,
              color: const Color(0xffe6e6e6)),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Tasks for ${widget.roomName} (${allTasks.length})",
          style: AppTextStyle.style(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: const Color(0xff121212),
          ),
        ),
        SizedBox(height: 12.h),

        ...allTasks.map((item) {
          final task = _remainingExisting.firstWhere(
            (t) => t.id == item.id,
            orElse: () => Task(),
          );
          final isEditing = _editingExistingTask?.id == item.id;
          
          return GestureDetector(
            onTap: () {
              if (task.id != null) {
                _selectTaskForEditing(task);
              }
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 10.h),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  width: 1,
                  color: isEditing ? const Color(0xffBF816C) : const Color(0xffe8e8e8),
                ),
                color: isEditing ? const Color(0xfffdf8f6) : Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (task.id != null) {
                              _removeExistingTask(task);
                            }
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
                          "Every ${item.frequencyLabel}",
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
                              color: const Color(0xff717171)),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          "Score: ${item.score.toInt()}/10",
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
                              color: const Color(0xff717171)),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            item.assignedTo,
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff717171),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),

        SizedBox(height: 20.h),
        Container(
            height: 1.h,
            width: double.infinity,
            color: const Color(0xffe6e6e6)),
      ],
    );
  }

  // ---- PENDING TASKS SECTION ----
  Widget _buildPendingTasksSection() {
    if (_pendingTasks.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        Text(
          "New Tasks to Add (${_pendingTasks.length})",
          style: AppTextStyle.style(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: const Color(0xff121212),
          ),
        ),
        SizedBox(height: 12.h),

        ..._pendingTasks.map((task) {
          final isEditing = _editingPendingTask?.localId == task.localId;
          
          return GestureDetector(
            onTap: () {
              _selectPendingTaskForEditing(task);
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 10.h),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  width: 1,
                  color: isEditing ? const Color(0xffBF816C) : const Color(0xffe8e8e8),
                ),
                color: isEditing ? const Color(0xfffdf8f6) : const Color(0xfff9fff9),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xff6F913D),
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: Text(
                                  task.taskName,
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _removePendingTask(task),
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
                              color: const Color(0xff717171)),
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
                              color: const Color(0xff717171)),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            task.assignedTo == "Anyone"
                                ? "Anyone"
                                : (controller.assignPersonList
                                .firstWhereOrNull(
                                    (p) => p.id.toString() == task.assignedTo)
                                ?.name ?? task.assignedTo),
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff717171),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  // ---- SCORE SLIDER ----
  Widget _buildScoreSlider() {
    const Color activeColor = Color(0xffBF816C);
    const Color inactiveColor = Colors.grey;

    return Column(
      children: [
        SizedBox(height: 13.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(10, (index) {
            bool isSelected = index < level;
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
                    Positioned(
                      left: (level - 1) * (fullWidth / 9) - 8,
                      top: 0,
                      child: Container(
                        height: 16.h,
                        width: 16.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 1.5),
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
  }
}


/// Simple DTO used inside the build method to unify existing and pending tasks
/// in the existing-tasks list section.
class _TaskItem {
  final int? id;
  final String title;
  final String frequencyLabel;
  final double score;
  final String assignedTo;
  final bool isExisting;

  _TaskItem({
    this.id,
    required this.title,
    required this.frequencyLabel,
    required this.score,
    required this.assignedTo,
    required this.isExisting,
  });
}
