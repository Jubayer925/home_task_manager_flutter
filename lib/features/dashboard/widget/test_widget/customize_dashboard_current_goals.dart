import 'package:alexavierhar_flutter/features/home_scope/controller/add_new_budget_controller.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/home_scope_screen.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../util/text_style/app_text_style.dart';
import '../../../home_scope/widget/new_budget_goal_dialogue.dart';
import 'cleanliness_widget.dart';
import 'goal_progress_widget.dart';

class CustomizeDashboardCurrentGoals extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const CustomizeDashboardCurrentGoals({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final budgetController = Get.find<AddNewBudgetController>();
    final settingsController = Get.find<SettingsController>();

    return Obx(() {
      final isLoading = budgetController.isAllBudgetLoading.value;
      final goals = budgetController.allBudgetList;

      if (isLoading) {
        return _shimmerLoading();
      }

      if (goals.isEmpty) {
        if (!showAction) {
          // DASHBOARD VIEW EMPTY
          return EmptyDashboardCard(
            title: 'Set a budget goal to track your savings',
            buttonText: 'Add Goal',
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
            isWithinContainer: false,
          );
        }

        // CUSTOMIZE VIEW EMPTY
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: const Color(0xffF4F4F4),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: const Color(0xff6C8E3D)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Current Goals",
                    style: AppTextStyle.style(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: onAction,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Color(0xff6C8E3D),
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(5.w),
                      child: Icon(
                        isAdded ? Icons.remove : Icons.add,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ],
              ),
              if (showChip) ...[
                SizedBox(height: 6.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: const Color(0xffEFEFEF),
                    border: Border.all(color: const Color(0xffD0D0D0)),
                  ),
                  child: Text(
                    "Home Scope",
                    style: AppTextStyle.style(fontSize: 10.sp),
                  ),
                ),
              ],
              SizedBox(height: 12.h),
              EmptyDashboardCard(
                title: 'Set a budget goal to track your savings',
                buttonText: 'Add Goal',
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
                showAction: true,
                isCompact: false,
                isWithinContainer: true,
              ),
            ],
          ),
        );
      }

      if (!showAction) {
        // DASHBOARD VIEW WITH DATA
        return GestureDetector(
          onTap: () {
            Get.toNamed(HomeScopeScreen.routeName);
          },

          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Current Goals",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff4A4A4A),
                  ),
                ),
                SizedBox(height: 10.h),
                GoalProgressWidget(showOuterBox: false, goals: goals),
              ],
            ),
          ),
        );
      }

      // CUSTOMIZE VIEW WITH DATA
      return GestureDetector(
        onTap: () {
          Get.toNamed(HomeScopeScreen.routeName);
        },

        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: const Color(0xffF4F4F4),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: const Color(0xff6C8E3D)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Current Goals",
                    style: AppTextStyle.style(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: onAction,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Color(0xff6C8E3D),
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(5.w),
                      child: Icon(
                        isAdded ? Icons.remove : Icons.add,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ],
              ),
              if (showChip) ...[
                SizedBox(height: 6.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: const Color(0xffEFEFEF),
                    border: Border.all(color: const Color(0xffD0D0D0)),
                  ),
                  child: Text(
                    "Home Scope",
                    style: AppTextStyle.style(fontSize: 10.sp),
                  ),
                ),
              ],
              SizedBox(height: 12.h),
              GoalProgressWidget(showOuterBox: true, goals: goals),
            ],
          ),
        ),
      );
    });
  }

  Widget _shimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        height: 200.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
        ),
      ),
    );
  }
}

