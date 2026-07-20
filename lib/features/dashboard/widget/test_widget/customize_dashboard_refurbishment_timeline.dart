import 'package:alexavierhar_flutter/features/dashboard/widget/kitchen_timeline_widget.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:alexavierhar_flutter/features/home_scope/controller/home_scope_create_new_controller.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/create_new_project1.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../util/text_style/app_text_style.dart';

class CustomizeDashboardRefurbishmentTimeline extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const CustomizeDashboardRefurbishmentTimeline({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    // Inject or find the home scope controller to fetch tasks API data
    final homeScopeController = Get.find<HomeScopeCreateNewController>();
    final settingsController = Get.find<SettingsController>();

    return Obx(() {
      final isLoading = homeScopeController.isLoadingAllProject.value;
      final hasProjects = homeScopeController.allProjectList.isNotEmpty;
      final firstProject = hasProjects ? homeScopeController.allProjectList.first : null;
      final validTasks = firstProject?.tasks?.where((t) => t.startDate != null && t.endDate != null).toList() ?? [];

      final bool isEmptyStr = !hasProjects || validTasks.isEmpty;

      if (!isLoading && isEmptyStr) {
        if (showAction) {
          // CUSTOMIZE VIEW EMPTY STATE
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
                      "Refurbishment Timeline",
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
                if (showChip) SizedBox(height: 6.h),
                if (showChip)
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
                SizedBox(height: 12.h),
                EmptyDashboardCard(
                  buttonText: 'Start a project',
                  onTap: () {
                    if (settingsController.hasAddAccess("Home Scope")) {
                      showDialog(
                        context: context,
                        builder: (context) => CreateNewProject1(),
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
        } else {
          // DASHBOARD VIEW EMPTY STATE
          return EmptyDashboardCard(
            title: 'Start a project to see your timeline',
            buttonText: 'Start a project',
            onTap: () {
              if (settingsController.hasAddAccess("Home Scope")) {
                showDialog(
                  context: context,
                  builder: (context) => CreateNewProject1(),
                );
              } else {
                settingsController.showAddDeniedMessage();
              }
            },
            isWithinContainer: false,
          );
        }
      }

      // LOADING OR NOT EMPTY
      if (!showAction) {
        // DASHBOARD VIEW
        return Container(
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
              KitchenTimelineWidget(
                showOuterBox: false,
                isLoading: isLoading,
                tasks: firstProject?.tasks ?? [],
                milestones: firstProject?.milestones ?? [],
              ),
            ],
          ),
        );
      }

      // CUSTOMIZE VIEW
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
                  "Refurbishment Timeline",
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
            if (showChip) SizedBox(height: 6.h),
            if (showChip)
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
            SizedBox(height: 12.h),
            KitchenTimelineWidget(
              showOuterBox: true,
              isLoading: isLoading,
              tasks: firstProject?.tasks ?? [],
              milestones: firstProject?.milestones ?? [],
            ),
          ],
        ),
      );
    });
  }
}
