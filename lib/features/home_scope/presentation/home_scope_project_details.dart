import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart' hide Material;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../common/widgets/cuatom_app_bar.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/helper/formate_time.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/home_scope_create_new_controller.dart';
import '../data/model/home_scope_project_details_model.dart';
import '../widget/budget_tracker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widget/edit_material_dialogue.dart';
import '../widget/edit_new_project.dart';
import '../widget/edit_tasks_dialogue.dart';
import '../widget/materials_container.dart';
import '../widget/task_gant_chart_widget.dart';
import '../widget/tasks_container.dart';
import '../widget/time_line_card.dart';
import '../widget/time_line_card_shimmer_widget.dart';



class HomeScopeProjectDetails extends StatefulWidget {

  static const String routeName ='/home_scope_project_details';
   final int projectId;
   const HomeScopeProjectDetails({super.key,required this.projectId});

  @override
  State<HomeScopeProjectDetails> createState() => _HomeScopeProjectDetailsState();
}


class _HomeScopeProjectDetailsState extends State<HomeScopeProjectDetails> {

  final controller = Get.find<HomeScopeCreateNewController>();

  @override
  void initState() {
    // controller.getAllProjectDetailsInfo(id: widget.projectId);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getAllProjectDetailsInfo(id: widget.projectId);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      drawer: MyCustomDrawer(),
      backgroundColor: AppColors.backGroundColor,
      appBar: CustomAppBar(
        title: 'Home Scope',
      ),

      body: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: SingleChildScrollView(
        child: Obx(()=>Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(AppImages.backIcon, height: 16.h, width: 16.w,),
                      SizedBox(width: 8.w,),
                      Text(
                        "Back",
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    final project = controller.projectDetails.value;

                    if (project == null) return;

                    // Pre-fill edit controller is done inside EditNewProject.initState
                    final updatedProject = await showDialog<ProjectData>(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => EditNewProject(project: project),
                    );

                    // Always clear controller data after edit dialog closes,
                    // so the Add flow never shows stale edit data.
                    controller.clearAllData();

                    // If update was successful, data is already refreshed
                    // by updateProjectData() inside the controller.
                    if (updatedProject != null) {
                      // UI already updated via getAllProjectDetailsInfo()
                      // called inside updateProjectData()
                    }
                  },
                  child: SvgPicture.asset(
                    AppImages.bigPenIcon,
                    height: 32.h,
                    width: 32.w,
                  ),
                ),

              ],
            ),
            SizedBox(height: 7.h,),


            Text(
                controller.projectDetails.value?.title?? "N/A",
              style: AppTextStyle.style(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff121212),
              ),
            ),
            SizedBox(height: 10.h,),


            Obx(() {
              if (controller.isLoadingProjectDetails.value) {
                return const TimeLineCardShimmer();
              }

              return TimeLineCard(
                startDate: controller.projectDetails.value?.timeline?.startDate != null
                    ? formatCustomDate(
                    controller.projectDetails.value!.timeline!.startDate!)
                    : "",
                endDate: controller.projectDetails.value?.timeline?.endDate != null
                    ? formatCustomDate(
                    controller.projectDetails.value!.timeline!.endDate!)
                    : "",
                completedValue:
                controller.projectDetails.value?.timeline?.completionPercentage ?? 0,
                mainValue: 100,
              );
            }),

            SizedBox(height: 20.h,),
            Container(height: 1.h,width: double.infinity, color: Color(0xffbfaea6),),
            SizedBox(height: 20.h,),


            /// ============================ Gant Chart ========================
            OrientationBuilder(
              builder: (context, orientation) {
                final isLandscape = orientation == Orientation.landscape;
                return SizedBox(
                  height: isLandscape ? 300.h : 440.h,
                  width: double.infinity,
                  child: TaskGantChartWidget(
                    tasks: controller.projectDetails.value?.tasks ?? [],
                    milestones: controller.projectDetails.value?.milestones ?? [],
                    isLoading: controller.isLoadingProjectDetails.value,
                  ),
                );
              },
            ),



            SizedBox(height: 30.h,),



            /// ========================= Task =================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Tasks",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff121212),
                  ),
                ),
             InkWell(
                    onTap: () async {
                      final tasks = controller.projectDetails.value?.tasks ?? [];
                      if (tasks.isEmpty) return;

                      final updatedTask = await showDialog<Task>(
                        context: context,
                        builder: (_) => EditTaskDialogue(tasks: tasks, projectId: widget.projectId,),
                      );

                      if (updatedTask != null) {
                        controller.updateTaskLocally(updatedTask);
                      }
                    },

                    child: SvgPicture.asset(AppImages.smallPen, height: 18.h, width: 18.w,))
              ],
            ),
            SizedBox(height: 10.h,),
            TasksContainer(
              tasks: controller.projectDetails.value?.tasks ?? [],
             controller: controller,
            ),
            SizedBox(height: 30.h,),


            /// ====================== Material  ===============================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Materials",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff121212),
                  ),
                ),


                InkWell(
                    onTap: () async {
                      final materials = controller.projectDetails.value?.materials ?? [];
                      if (materials.isEmpty) return;

                      final updatedMaterial = await showDialog<Material>(
                        context: context,
                        builder: (_) => EditMaterialDialogue(materials: materials, projectId: widget.projectId,),
                      );

                      if (updatedMaterial != null) {
                        controller.updateMaterialLocally(updatedMaterial);
                      }
                    },

                    child: SvgPicture.asset(AppImages.smallPen, height: 18.h, width: 18.w,))
              ],
            ),
            SizedBox(height: 10.h,),

            MaterialsContainer(
              materials: controller.projectDetails.value?.materials ?? [],
              controller: controller,
            ),
            SizedBox(height: 30.h,),




            Text(
              "Budget Tracker",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xff121212),
              ),
            ),
            SizedBox(height: 10.h,),



            /// ====================== Budget Tracker  =========================
            BudgetTracker(
              goal: controller.projectDetails.value?.budget?.budgetGoal,
              remaining: controller.projectDetails.value?.budget?.remaining,
              spend: controller.projectDetails.value?.budget?.spent,
            ),
            SizedBox(height: 30.h,),


          ],
        )),
      ),),

    );
  }
}


