import 'package:alexavierhar_flutter/features/home_scope/presentation/create_new_project1.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../util/text_style/app_text_style.dart';
import '../../data/model/project_progress_model.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import '../../../home_scope/controller/home_scope_create_new_controller.dart';
import '../../../home_scope/data/model/home_scope_allproject_model.dart';
import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/home_scope_screen.dart';

class CustomizeDashboardProjectProgress extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;
  final List<ProjectProgressModel> projects;

  const CustomizeDashboardProjectProgress({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
    this.projects = const [],
  });

  //

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeScopeCreateNewController>();
    final settingsController = Get.find<SettingsController>();

    return Obx(() {
      final isLoading = controller.isLoadingAllProject.value;
      final apiProjects = controller.allProjectList;

      if (!isLoading && apiProjects.isEmpty) {
        if (showAction) {
          // CUSTOMIZE VIEW EMPTY STATE
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: const Color(0xffF4F4F4),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xff6C8E3D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Project Progress",
                      style: AppTextStyle.style(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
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
                    child: Text("Home Scope", style: AppTextStyle.style(fontSize: 10.sp)),
                  ),
                ],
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
            title: 'Start a project to see your progress',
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

      if (!showAction) {
        // DASHBOARD VIEW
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
                "Project Progress",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4A4A4A),
                ),
              ),
              SizedBox(height: 12.h),
              if (isLoading)
                _shimmerList()
              else
                ListView.separated(
                  itemCount: apiProjects.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (_, __) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    return _projectItem(apiProjects[index]);
                  },
                ),
            ],
          ),
        ),
      );
    }

    // CUSTOMIZE VIEW
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: const Color(0xffF4F4F4),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xff6C8E3D)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Project Progress",
                  style: AppTextStyle.style(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (showAction)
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

              /// CHIP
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

            /// INNER CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: const Color(0xffF7F7F7),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: isLoading
                  ? _shimmerList()
                  : ListView.separated(
                      itemCount: apiProjects.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, __) => SizedBox(height: 16.h),
                      itemBuilder: (context, index) {
                        return _projectItem(apiProjects[index]);
                      },
                    ),
            ),
          ],
        ),
      );
    });
  }

  Widget _shimmerList() {
    return ListView.separated(
      itemCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: 70.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        );
      },
    );
  }

  Widget _projectItem(AllProjectData project) {
    final status = project.projectStatus ?? "In Progress";
    final statusBg = _statusBg(status);
    final statusText = _statusText(status);
    final progressColor = _progressColor(status);
    final title = project.title ?? "N/A";
    final completionPct = (project.completionPercentage ?? 0).toDouble() / 100.0;
    
    int daysLeft = 0;
    if (project.endDate != null) {
      daysLeft = project.endDate!.difference(DateTime.now()).inDays;
      if (daysLeft < 0) daysLeft = 0;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// TITLE + STATUS
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyle.style(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 10.w),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: statusBg,
              ),
              child: Text(
                status,
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  color: statusText,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 8.h),

        HomeProgressBar(
          completeValue: (completionPct * 100).toInt(),
          mainValue: 100,
          progressColors: [progressColor, progressColor],
        ),

        SizedBox(height: 6.h),

        /// DAYS LEFT
        Text(
          "$daysLeft Days left until Completion",
          style: AppTextStyle.style(
            fontSize: 12.sp,
            color: const Color(0xff6B6B6B),
          ),
        ),
      ],
    );
  }

  /// ================= STATUS COLORS =================

  Color _progressColor(String status) {
    switch (status.toLowerCase()) {
      case "in progress":
        return const Color(0xff6C8E3D);
      case "planning":
        return const Color(0xffB07A59);
      case "completed":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _statusBg(String status) {
    switch (status.toLowerCase()) {
      case "in progress":
        return const Color(0xffDDE7FF);
      case "planning":
        return const Color(0xffF3E2D6);
      case "completed":
        return const Color(0xffE4ECD9);
      default:
        return Colors.grey.shade200;
    }
  }

  Color _statusText(String status) {
    switch (status.toLowerCase()) {
      case "in progress":
        return const Color(0xff2F6BFF);
      case "planning":
        return const Color(0xffE07A2F);
      case "completed":
        return const Color(0xff6C8E3D);
      default:
        return Colors.black;
    }
  }
}
