import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:alexavierhar_flutter/features/home_scope/controller/add_new_budget_controller.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/create_new_project1.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/home_scope_screen.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'dashboard_container.dart';

class BudgetWidget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const BudgetWidget({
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
      if (budgetController.isBudgetOverviewLoading.value) {
        return CleanlinessShimmer(height: showAction == false ? 126.h : 190.h);
      }

      final data = budgetController.budgetOverviewModel.value?.data;
      final bool isEmpty = data == null || (double.tryParse(data.totalBudget) ?? 0) == 0;

      if (isEmpty) {
        if (showAction) {
          return SizedBox(
            height: 190.h,
            child: DashboardContainer(
              title: "Budget Overview",
              chip: "Home Scope",
              onAction: onAction,
              isAdded: isAdded,
              showAction: true,
              showChip: showChip,
              child: EmptyDashboardCard(
                buttonText: 'Add Budget Project',
                onTap: () {
                  if (settingsController.hasAddAccess("Home Scope")) {
                    showDialog(
                      context: context,
                      builder: (context) => const CreateNewProject1(),
                    ).then((_) => budgetController.getBudgetOverView());
                  } else {
                    settingsController.showAddDeniedMessage();
                  }
                },
                showAction: true,
                isCompact: true,
                isWithinContainer: true,
              ),
            ),
          );
        } else {
          return SizedBox(
            height: 126.h,
            child: EmptyDashboardCard(
              title: 'Set up a budget track your spending',
              buttonText: 'Add Budget',
              isCompact: true,
              isWithinContainer: true,
              onTap: () {
                if (settingsController.hasAddAccess("Home Scope")) {
                  showDialog(
                    context: context,
                    builder: (context) => const CreateNewProject1(),
                  ).then((_) => budgetController.getBudgetOverView());
                } else {
                  settingsController.showAddDeniedMessage();
                }
              },
            ),
          );
        }
      }

      final int percentage = data.budgetUsagePercentage;
      final String totalSpent = "£${data.totalSpent}";
      final String totalBudget = "£${data.totalBudget}";

      return GestureDetector(
        onTap: () {
          if (!isEmpty) {
            Get.toNamed(HomeScopeScreen.routeName);
          }
        },
        child: SizedBox(
          height: showAction == false ? 126.h : 190.h,
          child: DashboardContainer(
            title: "Budget Overview",
            chip: "Home Scope",
            onAction: onAction,
            isAdded: isAdded,
            showAction: showAction,
            showChip: showChip,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$percentage% Spent",
                      style: AppTextStyle.style(
                          fontSize: 20.sp, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Budget: $totalSpent / $totalBudget",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.style(
                          fontSize: 11.sp, color: const Color(0xff8A8A8A)),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: percentage / 100,
                    minHeight: 10.h,
                    backgroundColor: const Color(0xffF0F0F0),
                    valueColor: const AlwaysStoppedAnimation(Color(0xffB07A59)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

