import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/features/dashboard/controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../widget/test_widget/budget_widget.dart';
import '../widget/test_widget/cleanliness_widget.dart';
import '../widget/test_widget/customize_dashboard_current_goals.dart';
import '../widget/test_widget/customize_dashboard_goals.dart';
import '../widget/test_widget/customize_dashboard_home_energy_usage.dart';
import '../widget/test_widget/customize_dashboard_month_energy_target.dart';
import '../widget/test_widget/customize_dashboard_project_progress.dart';
import '../widget/test_widget/customize_dashboard_property.dart';
import '../widget/test_widget/customize_dashboard_refurbishment_timeline.dart';
import '../widget/test_widget/customize_dashboard_upcoming_task.dart';
import '../widget/test_widget/energy_widget.dart';
import '../widget/test_widget/mortage_customize_dashboard_widget.dart';
import '../widget/test_widget/room_cleanliness_customize_dashboard_widget.dart';
import '../widget/test_widget/today_task_widget.dart';

class TestCustomizeDashboardScreen extends StatelessWidget {
  TestCustomizeDashboardScreen({super.key});

  final DashboardController controller = Get.find<DashboardController>();

  /// ================= WIDGET BUILDER =================

  Widget buildWidget(DashboardItem item, {bool isAdded = true}) {
    switch (item.id) {
      case "cleanliness":
        return CleanlinessWidget(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "tasks":
        return TodayTasksWidget(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "budget":
        return BudgetWidget(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "energy":
        return EnergyWidget(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "property":
        return CustomizeDashBoardProperty(
          value: "£252,900",
          equity: "£72,900",
          compare: "+8.73% vs last year",
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "energyUsage":
        return CustomizeDashboardHomeEnergyUsage(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "refurbishmentTimeline":
        return CustomizeDashboardRefurbishmentTimeline(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "currentGoals":
        return CustomizeDashboardCurrentGoals(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "mortgage":
        return MortgageCustomizeDashboardWidget(
          paymentLeft: 120,
          timeLeft: "10Y, 0M",
          completed: 40,
          remaining: 60,
          paymentAmount: "2,000/Month",
          nextPayment: "Dec 1, 2024",
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "roomCleanliness":
        return RoomCleanlinessBreakdownCustomizeDashboardWidget(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "monthlyTarget":
        return CustomizeDashboardMonthlyEnergyTarget(
          title: "Monthly Energy Target",
          chip: "WattSave",
          statusText: "Target Hit! Congratulations",
          targetKwh: "323 kWh",
          price: "£68.20",
          onEdit: () {},
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "projectProgress":
        return CustomizeDashboardProjectProgress(
          projects: controller.projectList,
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "upcomingTasks":
        return CustomizeDashboardUpcomingTasks(
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      case "goals":
        return CustomizeDashboardGoals(
          goals: controller.goalsList,
          onAction: () =>
              isAdded ? controller.removeItem(item) : controller.addItem(item),
          isAdded: isAdded,
        );

      default:
        return const SizedBox();
    }
  }

  Widget _buildHalfWidthGrid(List<DashboardItem> items, {bool isAdded = true}) {
    List<Widget> rows = [];
    for (int i = 0; i < items.length; i += 2) {
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: buildWidget(items[i], isAdded: isAdded)),
            SizedBox(width: 16.w),
            if (i + 1 < items.length)
              Expanded(child: buildWidget(items[i + 1], isAdded: isAdded))
            else
              const Expanded(child: SizedBox()),
          ],
        ),
      );
      if (i + 2 < items.length) {
        rows.add(SizedBox(height: 16.h));
      }
    }
    return Column(children: rows);
  }

  /// ================= TITLE HELPER =================

  String getTitle(String id) {
    switch (id) {
      case "roomCleanliness":
        return "Room Cleanliness Breakdown";
      case "mortgage":
        return "Mortgage Countdown";
      case "currentGoals":
        return "Current Goals";
      default:
        return id;
    }
  }

  /// ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() {
          final activeHalfItems = controller.tempActiveItems
              .where((e) => !e.isFullWidth && controller.isItemVisible(e.id))
              .toList();

          final activeFullItems = controller.tempActiveItems
              .where((e) => e.isFullWidth && controller.isItemVisible(e.id))
              .toList();

          final inactiveHalfItems = controller.tempInactiveItems
              .where((e) => !e.isFullWidth && controller.isItemVisible(e.id))
              .toList();

          final inactiveFullItems = controller.tempInactiveItems
              .where((e) => e.isFullWidth && controller.isItemVisible(e.id))
              .toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ================= CUSTOM HEADER =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Customise Dashboard",
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "Tap to add or remove widgets",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, size: 28),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),
                const Divider(thickness: 1, color: Color(0xffEEEEEE)),
                SizedBox(height: 24.h),

                /// ================= ON YOUR DASHBOARD BADGE =================
                Row(
                  children: [
                    Text(
                      "ON YOUR DASHBOARD",
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "${controller.tempActiveItems.length}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                if (activeHalfItems.isNotEmpty)
                  _buildHalfWidthGrid(activeHalfItems),

                if (activeFullItems.isNotEmpty)
                  Column(
                    children: [
                      if (activeHalfItems.isNotEmpty)
                        const SizedBox(height: 20),
                      ...activeFullItems.map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: buildWidget(item),
                        );
                      }),
                    ],
                  ),

                const SizedBox(height: 40),

                /// ================= MORE WIDGETS =================
                if (controller.tempInactiveItems.isNotEmpty) ...[
                  const Text(
                    "More Widgets",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  if (inactiveHalfItems.isNotEmpty)
                    _buildHalfWidthGrid(inactiveHalfItems, isAdded: false),
                  if (inactiveFullItems.isNotEmpty)
                    Column(
                      children: [
                        if (inactiveHalfItems.isNotEmpty)
                          SizedBox(height: 16.h),
                        ...inactiveFullItems.map((item) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: buildWidget(item, isAdded: false),
                          );
                        }),
                      ],
                    ),
                ],

                const SizedBox(height: 30),
                CustomElevatedButton(
                  onPressed: () {
                    controller.saveConfig();
                    Get.back();
                  },
                  text: 'Save Dashboard',
                ),
                SizedBox(height: 30.h),
              ],
            ),
          );
        }),
      ),
    );
  }
}
