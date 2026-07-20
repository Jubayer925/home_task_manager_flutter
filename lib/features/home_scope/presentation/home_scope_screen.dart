import 'package:alexavierhar_flutter/common/widgets/custom_info_widget.dart';
import 'package:alexavierhar_flutter/features/home_scope/controller/add_new_budget_controller.dart';
import 'package:alexavierhar_flutter/features/home_scope/controller/home_scope_create_new_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../common/widgets/cuatom_app_bar.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_constants/app_info_text.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../settings/controller/settings_controller.dart';
import '../widget/budget_projects_card.dart';
import '../widget/goals_progress_widget.dart';
import '../widget/new_budget_goal_dialogue.dart';
import 'create_new_project1.dart';
import 'home_scope_project_details.dart';

class HomeScopeScreen extends StatelessWidget {

  static const String routeName = '/home_scope_screen';
  HomeScopeScreen({super.key});

  final homeScopeController = Get.find<HomeScopeCreateNewController>();
  final budgetController = Get.find<AddNewBudgetController>();
  final settingsController = Get.find<SettingsController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyCustomDrawer(),
      backgroundColor: AppColors.backGroundColor,
      appBar: CustomAppBar(
        title: 'Home Scope',
        action: Obx(() {
          settingsController.currentUserAccess.value;
          return GestureDetector(
            onTap: () {
              if (settingsController.hasAddAccess("Home Scope")) {
                homeScopeController.clearAllData();
                showDialog(
                  context: context,
                  builder: (context) => CreateNewProject1(),
                );
              } else {
                settingsController.showAddDeniedMessage();
              }
            },
            child: SvgPicture.asset(AppImages.taskIcn));
        }),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.wait([
              homeScopeController.getAllProjectInfo(),
              budgetController.getAllBudgetAndGoals()
            ]);
          },
          child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "All Projects",
                    style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff121212)),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  
                  Obx(() {
                    if (homeScopeController.isLoadingAllProject.value) {
                      return Column(
                        children: List.generate(2, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 15),
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey.shade300,
                              highlightColor: Colors.grey.shade100,
                              child: Container(
                                height: 60.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    }
                    if (homeScopeController.allProjectList.isEmpty) {
                      return SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Transform.translate(
                                offset: const Offset(-8, 0),
                                child: Image.asset(
                                  AppImages.homeScopeAllProjectEmpty,
                                  height: 100.h,
                                  width: 100.w,
                                ),
                              ),
                              SizedBox(height: 14.h),
                              Text(
                                'No project yet',
                                style: AppTextStyle.title18(),
                              ),
                              SizedBox(height: 9.h),
                              Text(
                                "Tap '+' to create your first home improvement \n project and track budgets,goals and progress",
                                textAlign: TextAlign.center,
                                style: AppTextStyle.style(
                                  fontSize: 13.sp,
                                  color: const Color(0xff121212).withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: homeScopeController.allProjectList.length,
                      itemBuilder: (context, index) {
                        final project = homeScopeController.allProjectList[index];
                        print('=================project percentage: ${ project.title}');
                        print('=================project percentage: ${ project.completionPercentage}');
                        print('=================project status: ${ project.projectStatus}');


                        return Dismissible(
                          key: Key(project.id.toString()),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 15),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: const Color(0xffE8D7D7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          confirmDismiss: (direction) async {
                            if (!settingsController.hasEditAccess("Home Scope")) {
                              settingsController.showEditDeniedMessage();
                              return false;
                            }
                            final confirm = await showDialog(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: Text(
                                    "Delete Project",
                                    style: AppTextStyle.title18(),
                                  ),
                                  content: Text(
                                    "Are you sure you want to delete this project? All data will be erased.",
                                    style: AppTextStyle.style(fontSize: 14.sp),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, false),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                );
                              },
                            );
                            if (confirm == true) {
                              await homeScopeController.deleteHomeScopeInfoIdWise(id: project.id);
                              return true;
                            }
                            return false;
                          },
                          onDismissed: (direction) {
                            homeScopeController.deleteHomeScopeInfoIdWise(id: project.id);
                            // homeScopeController.deleteProject(project.id);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: BudgetProjectCard(
                              onTap: () {
                                Get.toNamed(
                                  HomeScopeProjectDetails.routeName,
                                  arguments: project.id,
                                );
                              },
                              projectTitle: project.title ?? 'N/A',
                              projectStatus: project.projectStatus ?? 'N/A',
                              totalSpent: project.totalSpent ?? 0,
                              totalBudget: project.budgetGoal ?? 0,
                              percentage: project.completionPercentage,
                            ),
                          ),
                        );
                      },
                    );
                  }),
                  

                  homeScopeController.allProjectList.isEmpty? SizedBox(
                    height: 40.h,
                  ):SizedBox(height: 30.h,),
                  Container(
                    height: 1.5.h,
                    width: double.infinity,
                    color: Color(0xffBFAEA6),
                  ),

                  SizedBox(
                    height: 30.h,
                  ),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Row(
                        children: [
                          Text(
                            "Budget Goals & Progress",
                            style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 8.w,),
                          CustomInfoWidget(text: InfoTextName.budgetGoalsProgress),

                        ],
                      ),

                      // info section

                      Obx(() {
                        settingsController.currentUserAccess.value;
                        return GestureDetector(
                          onTap: () {
                            if (settingsController.hasAddAccess("Home Scope")) {
                              showDialog(
                                context: context,
                                builder: (context) => AddNewBudgetGoalDialogue(),
                              );
                            } else {
                              settingsController.showAddDeniedMessage();
                            }
                          },
                          child: SvgPicture.asset(
                            AppImages.plusSvg,
                            height: 24.h,
                            width: 24.w,
                          ));
                      })
                    ],
                  ),
                  SizedBox(
                    height: 12.h,
                  ),
                  
                  
                  
                  // budget
                  Obx(() {
                    ///  Loading Shimmer
                    if (budgetController.isAllBudgetLoading.value) {
                      return Column(
                        children: List.generate(2, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey.shade300,
                              highlightColor: Colors.grey.shade100,
                              child: Container(
                                height: 150.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    }

                    ///
                    if (budgetController.allBudgetList.isEmpty) {
                      return SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                             SizedBox(height: 50.h,),

                              Transform.translate(
                                offset: const Offset(-8, 0),
                                child: Image.asset(
                                  AppImages.homeScopeBudgetEmpty,
                                  height: 120.h,
                                  width: 120.w,
                                ),
                              ),

                              SizedBox(height: 14.h),

                              Text(
                                'No budget goals set',
                                textAlign: TextAlign.center,
                                style: AppTextStyle.title18().copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              SizedBox(height: 12.h),

                              Text(
                                "Tap '+' to set savings targets for repairs, renovations, or improvements and track your progress.",
                                textAlign: TextAlign.center,
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  color: const Color(0xff121212).withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }


                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: budgetController.allBudgetList.length,
                      itemBuilder: (context, index) {

                        final budget = budgetController.allBudgetList[index];
                        return Dismissible(
                          key: Key(budget.id.toString()),
                          direction: DismissDirection.endToStart,

                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: const Color(0xffE8D7D7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          confirmDismiss: (direction) async {

                            if (!settingsController.hasEditAccess("Home Scope")) {
                              settingsController.showEditDeniedMessage();
                              return false;
                            }

                            final confirm = await showDialog(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: Text(
                                    "Delete Budget Goal",
                                    style: AppTextStyle.title18(),
                                  ),
                                  content: Text(
                                    "Are you sure you want to delete this budget goal?",
                                    style: AppTextStyle.style(fontSize: 14.sp),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, false),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                );
                              },
                            );

                            if (confirm == true) {
                              await budgetController.deleteBudgetGoal(id: budget.id);

                              return true;
                            }

                            return false;
                          },

                          child: GoalsAndProgressWidget(
                            budget: budget,
                          ),
                        );

                        // return Padding(
                        //   padding: const EdgeInsets.only(bottom: 0),
                        //   child: GoalsAndProgressWidget(budget: budget),
                        // );
                      }, separatorBuilder: (BuildContext context, int index) { return SizedBox(height: 10.h,); },
                    );
                  }),
                  
                  
                  
                  
                  /// --------------------Upcoming Goals ----------------------------
                  /// ---------------------------------------------------------------
                  
                  // Text(
                  //   "Upcoming Goals:%",
                  //   style: AppTextStyle.style(
                  //       fontSize: 12.sp,
                  //       fontWeight: FontWeight.w400,
                  //       color: Color(0xff121212)),
                  // ),
                  // SizedBox(
                  //   height: 10.h,
                  // ),
                  // ListView.builder(
                  //   shrinkWrap: true,
                  //   physics: NeverScrollableScrollPhysics(),
                  //   padding: EdgeInsets.zero,
                  //   itemCount: 3,
                  //   itemBuilder: (context, index) {
                  //     return Padding(
                  //       padding: const EdgeInsets.only(bottom: 15),
                  //       child: UpcomingGoalWidget(),
                  //     );
                  //   },
                  // ),
                              ],
                            ),
                ),
              ),
        ),
      ),
    );
  }


}
