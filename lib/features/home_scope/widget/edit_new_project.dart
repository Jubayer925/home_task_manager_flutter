

import 'package:alexavierhar_flutter/features/home_scope/data/model/home_scope_project_details_model.dart' as model;
import 'package:alexavierhar_flutter/features/home_scope/data/model/milestone_model.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/model/key_task_model.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/model/materials_model.dart';
import 'package:flutter/material.dart' hide Material;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/home_scope_create_new_controller.dart';
import '../presentation/create_new_project1.dart';
import 'edit_new_project2.dart';


class EditNewProject extends StatefulWidget {
  final model.ProjectData project;

  const EditNewProject({super.key, required this.project});

  @override
  State<EditNewProject> createState() => _EditNewProjectState();
}

class _EditNewProjectState extends State<EditNewProject> {
  final HomeScopeCreateNewController homeScopeCreateNewController =
  Get.find<HomeScopeCreateNewController>();

  late String formatted;

  @override
  void initState() {
    super.initState();

    /// Prefill project name
    homeScopeCreateNewController.projectNameController.text =
        widget.project.title ?? '';

    /// Prefill budget
    final budgetValue =
        widget.project.budget?.budgetGoal?.toString() ?? '0';

    /// Format budget
    final withoutComma = budgetValue.replaceAll(',', '');
    final parts = withoutComma.split('.');
    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
    try {
      final double val = double.parse(integerPart);
      formatted = NumberFormat('#,###').format(val) + decimalPart;
    } catch (_) {
      formatted = withoutComma;
    }
    
    homeScopeCreateNewController.budgetController.text = formatted;

    /// Prefill milestones
    homeScopeCreateNewController.milesStones.assignAll(
      mapApiMilestones(widget.project.milestones ?? []),
    );

    /// Prefill tasks
    homeScopeCreateNewController.keyTaskList.assignAll(
      mapApiTasks(widget.project.tasks ?? []),
    );

    /// Prefill materials
    homeScopeCreateNewController.materialsList.assignAll(
      mapApiMaterials(widget.project.materials ?? []),
    );
  }


  List<MileStoneUIModel> mapApiMilestones(List<model.Milestone> apiList) {
    return apiList
        .where((m) => m.description != null && m.date != null)
        .map(
          (m) => MileStoneUIModel(
        id: m.id ?? 0,                    // ✅ API → UI
        milestoneDescription: m.description!,
        startDate: m.date!,
      ),
    )
        .toList();
  }

  List<KeyTaskModel> mapApiTasks(List<model.Task> apiList) {
    return apiList
        .where((t) => t.taskName != null && t.startDate != null && t.endDate != null)
        .map(
          (t) => KeyTaskModel(
        id: t.id ?? 0,
        taskTitle: t.taskName!,
        type: t.type ?? "Key Task",
        description: t.description ?? "",
        startDate: t.startDate!,
        endDate: t.endDate!,
        cost: t.cost ?? 0,
      ),
    )
        .toList();
  }

  List<MaterialsModel> mapApiMaterials(List<model.Material> apiList) {
    return apiList
        .where((m) => m.materialName != null)
        .map(
          (m) => MaterialsModel(
        id: m.id ?? 0,
        materialsName: m.materialName!,
        materialsDescription: m.description ?? "",
        materialsCost: (m.cost ?? 0).toDouble(),
      ),
    )
        .toList();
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
                /// ================= HEADER =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Edit Project",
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

                /// ================= PROGRESS BAR =================
                Row(
                  children: [
                    _progressItem("Details", true),
                    SizedBox(width: 10.w),
                    _progressItem("Key Tasks", false),
                    SizedBox(width: 10.w),
                    _progressItem("Materials", false),
                  ],
                ),
                SizedBox(height: 30.h),

                /// ================= PROJECT NAME =================
                Text("Project Name",
                    style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff121212))),
                SizedBox(height: 12.h),
                CustomTextField(
                  hintText: "e.g. Bathroom Refurbishment",
                  controller:
                  homeScopeCreateNewController.projectNameController,
                  height: 48.h,
                ),
                _errorText(
                    homeScopeCreateNewController.projectNameError.value),

                SizedBox(height: 20.h),

                /// ================= BUDGET =================
                Text("Budget",
                    style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff121212))),
                SizedBox(height: 12.h),
                CustomTextField(
                  hintText: "5,000",
                  controller:
                  homeScopeCreateNewController.budgetController,
                  height: 48.h,
                  leftIcon: Text("£",
                      style: TextStyle(
                          color: AppColors.c979797, fontSize: 14.sp)),
                  onChanged: (value) {
                    String text = value.replaceAll(',', '');
                    if (text.isEmpty) return;
                    final parts = text.split('.');
                    String integerPart = parts[0];
                    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
                    if (integerPart.isEmpty) return;

                    try {
                      final double val = double.parse(integerPart);
                      formatted = NumberFormat('#,###').format(val) + decimalPart;

                      homeScopeCreateNewController.budgetController
                        ..text = formatted
                        ..selection = TextSelection.collapsed(
                            offset: formatted.length);
                    } catch (e) {}
                  },
                ),
                _errorText(
                    homeScopeCreateNewController.budgetError.value),

                SizedBox(height: 20.h),
                Divider(color: Color(0xfff1f1f1)),
                SizedBox(height: 25.h),

                /// ================= MILESTONES =================
                Text("Milestone",
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff121212))),
                SizedBox(height: 12.h),

              Obx(() => ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: homeScopeCreateNewController.milesStones.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final item = homeScopeCreateNewController.milesStones[index];
                  final formattedDate = formatDate(item.startDate);

                  return MilestoneItemWidget(
                    title: item.milestoneDescription,
                    date: formattedDate,
                    onEdit: (){
                      homeScopeCreateNewController.setMilestoneForEdit(index);
                    },
                    onDelete: () {
                      homeScopeCreateNewController.removeMilestone(index);
                    },
                  );
                },
              )),


              SizedBox(height: 12.h),

                /// ================= ADD MILESTONE =================
                CustomTextField(
                  hintText: "Milestone description...",
                  controller:
                  homeScopeCreateNewController.descriptionController,
                  height: 40.h,
                ),
                SizedBox(height: 12.h),
                CustomTextField(
                  controller:
                  homeScopeCreateNewController.startCreateDateController,
                  read: true,
                  rightIcon: SvgPicture.asset(AppImages.calendarIcon),
                  hintText: "DD/MM/YYYY",
                  onRightTap: () =>
                      homeScopeCreateNewController.pickStartDate(context),
                  height: 45.h,
                ),
                SizedBox(height: 12.h),

                Row(
                  children: [
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Obx(
                            () => CustomElevatedButton(
                          height: 35.h,
                          text: homeScopeCreateNewController
                              .editingMilestoneIndex.value !=
                              -1
                              ? "Update Now"
                              : "Add Now",
                          onPressed: () {
                            if (homeScopeCreateNewController
                                .editingMilestoneIndex.value !=
                                -1) {
                              homeScopeCreateNewController.updateMilestone();
                            } else {
                              homeScopeCreateNewController.addMilestone();
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25.h),
                Divider(color: Color(0xfff1f1f1)),
                SizedBox(height: 25.h),

                /// ================= TOTAL BUDGET =================
                _budgetSummary(formatted),

                SizedBox(height: 25.h),

                /// ================= CONTINUE BUTTON =================
                CustomElevatedButton(
                  height: 36.h,
                  text: "Continue to Edit Tasks",
                  onPressed: () {
                    if (homeScopeCreateNewController.projectNameController.text.trim().isEmpty) {
                      homeScopeCreateNewController.projectNameError.value = "Project Name is required";
                      return;
                    }
                    if (homeScopeCreateNewController.budgetController.text.trim().isEmpty) {
                      homeScopeCreateNewController.budgetError.value = "Budget is required";
                      return;
                    }

                    showDialog(
                      context: context,
                      builder: (context) => EditNewProject2(projectId: widget.project.id!),
                    );
                  },
                ),
                SizedBox(height: 5.h),

              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ================= SMALL HELPERS =================
  Widget _progressItem(String text, bool active) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 4.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: active ? Color(0xff121212) : Color(0xffd9d9d9),
          ),
        ),
        SizedBox(height: 10.h),
        Text(text,
            style: AppTextStyle.style(
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
                color: active
                    ? Color(0xff121212)
                    : Color(0xff717171))),
      ],
    ),
  );

  Widget _errorText(String text) =>
      text.isEmpty ? SizedBox.shrink() : Padding(
        padding: EdgeInsets.only(top: 8.h),
        child: Text(text,
            style: TextStyle(color: Colors.red, fontSize: 11.sp)),
      );

  Widget _budgetSummary(String amount) => Container(
    height: 83.h,
    width: double.infinity,
    decoration: BoxDecoration(
        color: Color(0xfff6edea),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xffe9e1de))),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("£$amount",
            style: AppTextStyle.style(
                fontSize: 24.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 6.h),
        Text("Total Budget",
            style: AppTextStyle.style(
                fontSize: 12.sp, fontWeight: FontWeight.w400)),
      ],
    ),
  );
}


class MilestoneItemWidget extends StatelessWidget {
  final String title;
  final String date;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const MilestoneItemWidget({
    super.key,
    required this.title,
    required this.date,
    required this.onDelete,
    required this.onEdit
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onEdit,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xfff3f3f3),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xffe6e6e6),
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: 12.h,
            left: 12.w,
            right: 12.w,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// TEXT PART
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppImages.calendarIcon,
                              height: 16.h,
                              width: 16.w,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              date,
                              style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff6c6c6c),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// DELETE
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.editIcon,
                        height: 16.h,
                        width: 16.w,
                      ),
                      SizedBox(width: 8.w,),
                      GestureDetector(
                        onTap: onDelete,
                        child: SvgPicture.asset(
                          AppImages.crossDelete,
                          height: 20.h,
                          width: 20.w,
                        ),
                      ),
                    ],
                  )

                ],
              ),
              SizedBox(height: 10.h),
              Container(
                height: 1,
                width: double.infinity,
                color: const Color(0xfff1f1f1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}








