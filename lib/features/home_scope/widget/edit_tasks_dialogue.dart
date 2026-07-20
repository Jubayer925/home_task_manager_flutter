import 'dart:developer';

import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';
import '../controller/home_scope_create_new_controller.dart';
import '../data/model/home_scope_project_details_model.dart';

class EditTaskDialogue extends StatefulWidget {
  final List<Task> tasks;

  /// projectId is required to call addHomeScopeTaskData
  final int projectId;

  const EditTaskDialogue({
    super.key,
    required this.tasks,
    required this.projectId,
  });

  @override
  State<EditTaskDialogue> createState() => _EditTaskDialogueState();
}

class _EditTaskDialogueState extends State<EditTaskDialogue> {
  final HomeScopeCreateNewController _controller =
      Get.find<HomeScopeCreateNewController>();

  // ── edit state ──────────────────────────────────────────────────────────────
  var addCost = 'yes';
  var selected = 'Pending';
  int? expandedIndex;

  late TextEditingController titleController;
  late TextEditingController descController;
  late TextEditingController startDateController;
  late TextEditingController endDateController;
  late TextEditingController projectCostController;

  DateTime? _startDate;
  DateTime? _endDate;

  // ── add-new-task state ───────────────────────────────────────────────────────
  bool _showAddForm = false;

  bool editTitleError = false;
  bool editDescError = false;
  bool editStartError = false;
  bool editEndError = false;
  bool editCostError = false;

  bool newTitleError = false;
  bool newDescError = false;
  bool newStartError = false;
  bool newEndError = false;
  bool newCostError = false;

  final TextEditingController _newTitleController = TextEditingController();
  final TextEditingController _newDescController = TextEditingController();
  final TextEditingController _newStartController = TextEditingController();
  final TextEditingController _newEndController = TextEditingController();
  final TextEditingController _newCostController = TextEditingController();

  var _newAddCost = 'no';
  DateTime? _newStartDate;
  DateTime? _newEndDate;

  // ── helpers ──────────────────────────────────────────────────────────────────
  String _fmt(DateTime date) => DateFormat('d MMM yyyy').format(date);
  String _fmt2(DateTime date) => DateFormat('dd/MM/yyyy').format(date);
  String _apiDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  @override
  void initState() {
    super.initState();
    log("========================. Project id : ${widget.projectId}");
    titleController = TextEditingController();
    descController = TextEditingController();
    startDateController = TextEditingController();
    endDateController = TextEditingController();
    projectCostController = TextEditingController();
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    projectCostController.dispose();
    _newTitleController.dispose();
    _newDescController.dispose();
    _newStartController.dispose();
    _newEndController.dispose();
    _newCostController.dispose();
    super.dispose();
  }

  Future<bool?> _showDeleteConfirmDialog(
      BuildContext context, String taskName) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Text('Delete Task',
            style: AppTextStyle.style(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xff121212))),
        content: Text('Are you sure you want to delete "$taskName"?',
            style: AppTextStyle.style(
                fontSize: 14.sp, color: Colors.grey.shade700)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel',
                style: AppTextStyle.style(fontSize: 14.sp, color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete',
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    color: Colors.red,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  // ── bind existing task into edit form ─────────────────────────────────────
  void _bindTask(Task task) {
    titleController.text = task.taskName ?? '';
    descController.text = task.description ?? '';

    _startDate = task.startDate;
    _endDate = task.endDate;

    startDateController.text =
        task.startDate != null ? _fmt2(task.startDate!) : '';
    endDateController.text = task.endDate != null ? _fmt2(task.endDate!) : '';
    projectCostController.text = task.cost?.toString() ?? '';

    selected = task.status == 'completed' ? 'Completed' : 'Pending';
    addCost = task.cost != null ? 'yes' : 'no';

    editTitleError = false;
    editDescError = false;
    editStartError = false;
    editEndError = false;
    editCostError = false;
  }

  // ── date pickers (edit) ───────────────────────────────────────────────────
  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        startDateController.text = _fmt2(picked);
        if (editStartError) editStartError = false;
      });
    }
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? (_startDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
        endDateController.text = _fmt2(picked);
        if (editEndError) editEndError = false;
      });
    }
  }

  // ── date pickers (add new) ────────────────────────────────────────────────
  Future<void> _pickNewStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _newStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _newStartDate = picked;
        _newStartController.text = _fmt2(picked);
        if (newStartError) newStartError = false;
      });
    }
  }

  Future<void> _pickNewEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _newEndDate ?? (_newStartDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _newEndDate = picked;
        _newEndController.text = _fmt2(picked);
        if (newEndError) newEndError = false;
      });
    }
  }

  // ── submit: update existing task ──────────────────────────────────────────
  Future<void> _handleUpdate() async {
    if (expandedIndex == null) return;

    bool hasError = false;
    if (titleController.text.trim().isEmpty) {
      editTitleError = true;
      hasError = true;
    }
    if (descController.text.trim().isEmpty) {
      editDescError = true;
      hasError = true;
    }
    if (_startDate == null) {
      editStartError = true;
      hasError = true;
    }
    if (_endDate == null) {
      editEndError = true;
      hasError = true;
    }
    if (addCost == 'yes' && projectCostController.text.trim().isEmpty) {
      editCostError = true;
      hasError = true;
    }

    if (hasError) {
      setState(() {});
      return;
    }

    final task = widget.tasks[expandedIndex!];

    final success = await _controller.editHomeScopeTaskData(
      taskId: task.id,
      homeId: widget.projectId,
      taskName: titleController.text.trim(),
      taskDescription: descController.text.trim(),
      startDate: _apiDate(_startDate!),
      endDate: _apiDate(_endDate!),
      cost: addCost == 'yes'
          ? int.tryParse(projectCostController.text.trim())
          : null,
      status: selected.toLowerCase(),
    );

    if (success == true) {
      final updatedTask = task.copyWith(
        taskName: titleController.text.trim(),
        description: descController.text.trim(),
        startDate: _startDate,
        endDate: _endDate,
        cost: addCost == 'yes'
            ? int.tryParse(projectCostController.text.trim())
            : null,
        status: selected.toLowerCase(),
      );
      Navigator.pop(context, updatedTask);
    }
  }

  // ── submit: add new task ──────────────────────────────────────────────────
  Future<void> _handleAddTask() async {
    final title = _newTitleController.text.trim();
    final desc = _newDescController.text.trim();

    bool hasError = false;
    if (title.isEmpty) {
      newTitleError = true;
      hasError = true;
    }
    if (desc.isEmpty) {
      newDescError = true;
      hasError = true;
    }
    if (_newStartDate == null) {
      newStartError = true;
      hasError = true;
    }
    if (_newEndDate == null) {
      newEndError = true;
      hasError = true;
    }
    if (_newAddCost == 'yes' && _newCostController.text.trim().isEmpty) {
      newCostError = true;
      hasError = true;
    }

    if (hasError) {
      setState(() {});
      return;
    }

    final success = await _controller.addHomeScopeTaskData(
      projectId: widget.projectId,
      taskName: title,
      taskDescription: desc,
      startDate: _apiDate(_newStartDate!),
      endDate: _apiDate(_newEndDate!),
      cost: _newAddCost == 'yes'
          ? int.tryParse(_newCostController.text.trim())
          : null,
    );

    if (success == true) {
      // Reset add form
      setState(() {
        _showAddForm = false;
        _newStartDate = null;
        _newEndDate = null;
        _newAddCost = 'no';
      });
      _newTitleController.clear();
      _newDescController.clear();
      _newStartController.clear();
      _newEndController.clear();
      _newCostController.clear();

      // Dismiss dialog so the screen refreshes
      Navigator.pop(context);
    }
  }

  // ── build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── HEADER ──────────────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Edit Tasks",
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

                // ── ADD NEW TASK BUTTON ─────────────────────────────────
                CustomContainerButton(
                  onTap: () {
                    setState(() {
                      _showAddForm = !_showAddForm;
                      // collapse any edit form when toggling add
                      if (_showAddForm) expandedIndex = null;
                    });
                  },
                  text: _showAddForm ? 'Cancel Add Task' : 'Add New Task',
                  height: 40.h,
                  // isBorder: true,
                  borderColor: AppColors.btnColor,
                  textColor: _showAddForm ? Colors.red : AppColors.btnColor,
                ),
                SizedBox(height: 12.h),

                // ── INLINE ADD FORM ─────────────────────────────────────
                if (_showAddForm) _buildAddForm(),
                SizedBox(height: 13.h),

                // ── TASK LIST ───────────────────────────────────────────
                if (widget.tasks.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Text(
                      'No tasks yet. Add one above.',
                      style: AppTextStyle.style(
                        fontSize: 13.sp,
                        color: Colors.grey,
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.tasks.length,
                    itemBuilder: (context, index) {
                      final task = widget.tasks[index];
                      final isExpanded = expandedIndex == index;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isExpanded
                                ? const Color(0xfff3f3f3)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xffe0e0e0)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // STATUS + EDIT
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffF3F3F3),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        (task.status ?? 'pending')
                                            .toUpperCase(),
                                        style: AppTextStyle.style(
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (isExpanded) {
                                                expandedIndex = null;
                                              } else {
                                                expandedIndex = index;
                                                _showAddForm = false;
                                                _bindTask(task);
                                              }
                                            });
                                          },
                                          child: SvgPicture.asset(
                                            AppImages.penLine,
                                            height: 18.h,
                                            width: 18.w,
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        GestureDetector(
                                          onTap: () async {
                                            final confirm =
                                                await _showDeleteConfirmDialog(
                                              context,
                                              task.taskName ?? 'this task',
                                            );
                                            if (confirm == true) {
                                              final success = await _controller
                                                  .deleteHomeScopeTask(
                                                taskId: task.id,
                                                projectId: widget.projectId,
                                              );
                                              if (success) {
                                                Navigator.pop(context);
                                              }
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
                                  ],
                                ),

                                SizedBox(height: 12.h),

                                // TITLE
                                Text(
                                  '${task.taskName ?? 'Task'}'
                                  '${task.cost != null ? ' - £${task.cost}' : ''}',
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                                SizedBox(height: 4.h),

                                // DESCRIPTION
                                Text(
                                  task.description ?? '',
                                  style: AppTextStyle.style(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                                SizedBox(height: 10.h),

                                // DATES
                                if (task.startDate != null &&
                                    task.endDate != null)
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.calendarIcon,
                                        height: 16.h,
                                        width: 16.w,
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        '${_fmt(task.startDate!)} - ${_fmt(task.endDate!)}',
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ],
                                  ),

                                // ── EDIT FORM (inline) ──────────────────
                                if (isExpanded) ...[
                                  SizedBox(height: 20.h),
                                  Divider(color: const Color(0xffcfcfcf)),
                                  SizedBox(height: 20.h),

                                  CustomTextField(
                                    controller: titleController,
                                    hintText: 'Task title',
                                    onChanged: (val) {
                                      if (editTitleError) setState(() => editTitleError = false);
                                    },
                                    height: 48.h,
                                  ),
                                  if (editTitleError) ...[
                                    SizedBox(height: 4.h),
                                    Text('Task title is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                  ],
                                  SizedBox(height: 12.h),

                                  // STATUS
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => setState(
                                              () => selected = 'Pending'),
                                          child: _statusBox('Pending'),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => setState(
                                              () => selected = 'Completed'),
                                          child: _statusBox('Completed'),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12.h),

                                  CustomTextField(
                                    controller: descController,
                                    hintText: 'Task description',
                                    onChanged: (val) {
                                      if (editDescError) setState(() => editDescError = false);
                                    },
                                    height: 70.h,
                                  ),
                                  if (editDescError) ...[
                                    SizedBox(height: 4.h),
                                    Text('Task description is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                  ],
                                  SizedBox(height: 12.h),

                                  _dateField(
                                    label: 'Start Date',
                                    controller: startDateController,
                                    onTap: _pickStartDate,
                                  ),
                                  if (editStartError) ...[
                                    SizedBox(height: 4.h),
                                    Text('Start date is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                  ],
                                  SizedBox(height: 10.h),

                                  _dateField(
                                    label: 'End Date',
                                    controller: endDateController,
                                    onTap: _pickEndDate,
                                  ),
                                  if (editEndError) ...[
                                    SizedBox(height: 4.h),
                                    Text('End date is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                  ],
                                  SizedBox(height: 12.h),

                                  // COST
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          addCost =
                                              addCost == 'yes' ? 'no' : 'yes';
                                        }),
                                        child: Image.asset(
                                          addCost == 'yes'
                                              ? AppImages.ck
                                              : AppImages.unck,
                                          height: 18.h,
                                          width: 18.w,
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text('Add cost'),
                                      SizedBox(width: 20.w),
                                      if (addCost == 'yes')
                                        Expanded(
                                          child: Row(
                                            children: [
                                              const Text('£'),
                                              SizedBox(width: 8.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    CustomTextField(
                                                      controller:
                                                          projectCostController,
                                                      hintText: 'Amount',
                                                      onChanged: (val) {
                                                        if (editCostError) setState(() => editCostError = false);
                                                      },
                                                      inputType: TextInputType.number,
                                                      height: 32.h,
                                                    ),
                                                    if (editCostError) ...[
                                                      SizedBox(height: 4.h),
                                                      Text('Cost is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                                    ],
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 14.h),

                                  // BUTTONS
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => setState(
                                              () => expandedIndex = null),
                                          child: Container(
                                            height: 35.h,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: Colors.grey.shade400,
                                              ),
                                            ),
                                            child: Text(
                                              'Discard',
                                              style: AppTextStyle.body16(
                                                fontWeight: FontWeight.w400,
                                              ).copyWith(fontSize: 14),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        child: Obx(
                                          () => CustomElevatedButton(
                                            height: 35.h,
                                            backgroundColor:
                                                const Color(0xff121212),
                                            text: _controller
                                                    .isLoadingEditTask.value
                                                ? 'Updating...'
                                                : 'Update',
                                            onPressed: _controller
                                                    .isLoadingEditTask.value
                                                ? null
                                                : _handleUpdate,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Add New Task form widget ──────────────────────────────────────────────
  Widget _buildAddForm() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xfff8f8f8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xffe0e0e0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'New Task',
            style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xff121212),
            ),
          ),
          SizedBox(height: 12.h),

          CustomTextField(
            controller: _newTitleController,
            hintText: 'Task title',
            onChanged: (val) {
              if (newTitleError) setState(() => newTitleError = false);
            },
            height: 48.h,
          ),
          if (newTitleError) ...[
            SizedBox(height: 4.h),
            Text('Task title is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
          ],
          SizedBox(height: 10.h),

          CustomTextField(
            controller: _newDescController,
            hintText: 'Task description',
            onChanged: (val) {
              if (newDescError) setState(() => newDescError = false);
            },
            height: 70.h,
          ),
          if (newDescError) ...[
            SizedBox(height: 4.h),
            Text('Task description is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
          ],
          SizedBox(height: 10.h),

          _dateField(
            label: 'Start Date',
            controller: _newStartController,
            onTap: _pickNewStartDate,
          ),
          if (newStartError) ...[
            SizedBox(height: 4.h),
            Text('Start date is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
          ],
          SizedBox(height: 10.h),

          _dateField(
            label: 'End Date',
            controller: _newEndController,
            onTap: _pickNewEndDate,
          ),
          if (newEndError) ...[
            SizedBox(height: 4.h),
            Text('End date is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
          ],
          SizedBox(height: 10.h),

          // COST
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  _newAddCost = _newAddCost == 'yes' ? 'no' : 'yes';
                }),
                child: Image.asset(
                  _newAddCost == 'yes' ? AppImages.ck : AppImages.unck,
                  height: 18.h,
                  width: 18.w,
                ),
              ),
              SizedBox(width: 8.w),
              const Text('Add cost'),
              SizedBox(width: 20.w),
              if (_newAddCost == 'yes')
                Expanded(
                  child: Row(
                    children: [
                      const Text('£'),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              controller: _newCostController,
                              hintText: 'Amount',
                              onChanged: (val) {
                                if (newCostError) setState(() => newCostError = false);
                              },
                              inputType: TextInputType.number,
                              height: 32.h,
                            ),
                            if (newCostError) ...[
                              SizedBox(height: 4.h),
                              Text('Cost is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: 14.h),

          // SAVE BUTTON
          Obx(
            () => CustomElevatedButton(
              height: 40.h,
              backgroundColor: const Color(0xff121212),
              text: _controller.isLoadingAddTask.value
                  ? 'Saving...'
                  : 'Save Task',
              onPressed:
                  _controller.isLoadingAddTask.value ? null : _handleAddTask,
            ),
          ),
        ],
      ),
    );
  }

  // ── Reusable widgets ──────────────────────────────────────────────────────
  Widget _statusBox(String value) {
    final isActive = selected == value;
    return Container(
      height: 38.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xfff1f1f1) : Colors.transparent,
        border: Border.all(
          color: isActive ? const Color(0xff121212) : const Color(0xffCFDBD5),
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(value),
    );
  }

  Widget _dateField({
    required String label,
    required TextEditingController controller,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.style(
            fontSize: 12.sp,
            color: const Color(0xff121212),
          ),
        ),
        SizedBox(height: 5.h),
        CustomTextField(
          controller: controller,
          read: true,
          onTap: onTap,
          rightIcon: SvgPicture.asset(AppImages.calendarIcon),
          height: 45.h,
        ),
      ],
    );
  }
}
