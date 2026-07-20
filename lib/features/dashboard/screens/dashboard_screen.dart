import 'dart:ui';
import 'package:alexavierhar_flutter/features/dashboard/controller/dashboard_controller.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/controller/subscription_controller.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/presentation/subscription_screen.dart';
import 'package:alexavierhar_flutter/features/equity_insight/controller/add_mortgage_controller.dart';
import 'package:alexavierhar_flutter/features/equity_insight/screen/equity_insight_screen.dart';
import 'package:alexavierhar_flutter/features/equity_insight/widget/add_mortagage_details.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../common/widgets/cuatom_app_bar.dart';
import '../../../util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/features/settings/presentation/settings_screen.dart';
import 'package:alexavierhar_flutter/features/settings/widget/shimmer_circle_widget.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/budget_widget.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_current_goals.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_home_energy_usage.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_property.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_refurbishment_timeline.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/energy_widget.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/mortage_customize_dashboard_widget.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/today_task_widget.dart';
import 'package:alexavierhar_flutter/features/wattsave/controller/watt_save_controller.dart';
import 'package:alexavierhar_flutter/features/wattsave/screen/wattsave_screen.dart';
import 'package:alexavierhar_flutter/features/wattsave/widget/edit_energy_goal_bottom_sheet.dart';
import 'package:intl/intl.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_goals.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_month_energy_target.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_project_progress.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/room_cleanliness_customize_dashboard_widget.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/customize_dashboard_upcoming_task.dart';
import 'test_customize_dashboard.dart';
import '../../../common/widgets/custom_drawer.dart';

class DashboardScreen extends StatelessWidget {
  static const String routeName = '/dashboard_screen';
  DashboardScreen({super.key});

  final controller = Get.find<DashboardController>();

  /// ADD THIS FUNCTION (same logic as customize screen)
  Widget _buildHalfWidthGrid(List<DashboardItem> items) {
    List<Widget> rows = [];

    for (int i = 0; i < items.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _mapIdToWidget(items[i].id)),
              SizedBox(width: 12.w),
              if (i + 1 < items.length)
                Expanded(child: _mapIdToWidget(items[i + 1].id))
              else
                const Expanded(child: SizedBox()),
            ],
          ),
        ),
      );

      if (i + 2 < items.length) {
        rows.add(SizedBox(height: 12.h));
      }
    }

    return Column(children: rows);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      drawer: MyCustomDrawer(),
      appBar: CustomAppBar(
        title: 'Dashboard',
        action: GestureDetector(
          onTap: () {
            Get.toNamed(SettingsScreen.routeName);
          },
          child: Obx(() {
            final url = Get.find<SettingsController>().avatarUrl.value;
            return Container(
              height: 38.h,
              width: 38.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300, width: 1),
              ),
              child: ClipOval(
                child: url.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: AppConstants.baseUrl + url,
                        height: 38.h,
                        width: 38.w,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            ShimmerCircle(size: 38.h),
                        errorWidget: (context, url, error) => Image.asset(
                          AppImages.profilePic,
                          height: 38.h,
                          width: 38.w,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Image.asset(
                        AppImages.profilePic,
                        height: 38.h,
                        width: 38.w,
                        fit: BoxFit.cover,
                      ),
              ),
            );
          }),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),

              ///  KEEP
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Overview', style: AppTextStyle.title18()),
                  Obx(() {
                    final subscriptionController =
                        Get.find<SubscriptionController>();
                    final isPremium = subscriptionController.isPremium.value;

                    return GestureDetector(
                      onTap: () {
                        if (isPremium) {
                          controller.prepareCustomization();
                          Get.to(() => TestCustomizeDashboardScreen());
                        } else {
                          showSubscriptionDialog(context);
                        }
                      },
                      child: Text(
                        "Customise Dashboard",
                        style: AppTextStyle.style(
                          fontSize: 13.sp,
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.w500,
                          color: isPremium
                              ? const Color(0xff121212)
                              : const Color(0xff6F7C8E),
                        ),
                      ),
                    );
                  }),
                ],
              ),

              SizedBox(height: 16.h),

              ///  CHANGE START HERE
              Obx(() {
                /// split widgets
                final halfItems = controller.activeItems
                    .where(
                        (e) => !e.isFullWidth && controller.isItemVisible(e.id))
                    .toList();

                final fullItems = controller.activeItems
                    .where(
                        (e) => e.isFullWidth && controller.isItemVisible(e.id))
                    .toList();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// HALF WIDTH GRID
                    if (halfItems.isNotEmpty) _buildHalfWidthGrid(halfItems),

                    /// FULL WIDTH WIDGETS
                    if (fullItems.isNotEmpty)
                      Column(
                        children: [
                          if (halfItems.isNotEmpty) SizedBox(height: 20.h),
                          ...fullItems.map((item) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: _mapIdToWidget(item.id),
                            );
                          }).toList(),
                        ],
                      ),
                  ],
                );
              }),

              ///  CHANGE END HERE

              SizedBox(height: 33.h),
            ],
          ),
        ),
      ),
    );
  }

  ///  KEEP (NO CHANGE)
  Widget _mapIdToWidget(String id) {
    Widget child;
    switch (id) {
      case "cleanliness":
        child = CleanlinessWidget(
          showAction: false,
          showChip: false,
        );
        break;

      case "tasks":
        child = const TodayTasksWidget(
          showAction: false,
          showChip: false,
        );
        break;

      case "budget":
        child = const BudgetWidget(
          showAction: false,
          showChip: false,
        );
        break;

      case "energy":
        child = const EnergyWidget(
          showAction: false,
          showChip: false,
        );
        break;

      case "property":
        child = const CustomizeDashBoardProperty(
          value: '£0',
          equity: '£0',
          compare: '+8.73% Value compared to last year',
          showAction: false,
          showChip: false,
        );
        break;

      case "energyUsage":
        child = const CustomizeDashboardHomeEnergyUsage(
          showAction: false,
          showChip: false,
        );
        break;

      case "refurbishmentTimeline":
        child = const CustomizeDashboardRefurbishmentTimeline(
          showAction: false,
          showChip: false,
        );
        break;

      case "currentGoals":
        child = const CustomizeDashboardCurrentGoals(
          showAction: false,
          showChip: false,
        );
        break;

      case "mortgage":
        child = Obx(() {
          final addMortgageController = Get.find<AddMortgageController>();

          // Read an observable to satisfy GetX Obx requirements
          final isLoading = addMortgageController.isLoadingData.value;

          final mc =
              addMortgageController.mortgageDataModel?.data?.mortgageCountdown;
          final isEmpty = mc == null;

          final NumberFormat numberFormat = NumberFormat('#,###');
          String formatAmount(dynamic amount) {
            if (amount == null) return "2,000";
            try {
              return numberFormat.format(double.parse(amount.toString()));
            } catch (_) {
              return amount.toString();
            }
          }

          return GestureDetector(
            onTap: () {
              if (isEmpty) {
                showDialog(
                  context: Get.context!,
                  builder: (context) => AddMortgageDialogue(),
                );
              } else {
                Get.toNamed(EquityInsightScreen.routeName);
              }
            },
            child: MortgageCustomizeDashboardWidget(
              paymentLeft: 120,
              timeLeft: "10Y, 10M, 10D",
              completed: 30,
              remaining: 70,
              paymentAmount: "${formatAmount(mc?.monthlyPayment)}/Month",
              nextPayment: "Dec 1, 2024",
              showAction: false,
              showChip: false,
              onAction: () {
                if (isEmpty) {
                  showDialog(
                    context: Get.context!,
                    builder: (context) => AddMortgageDialogue(),
                  );
                } else {
                  Get.toNamed(EquityInsightScreen.routeName);
                }
              },
            ),
          );
        });
        break;

      case "roomCleanliness":
        child = const RoomCleanlinessBreakdownCustomizeDashboardWidget(
          showAction: false,
          showChip: false,
        );
        break;

      case "monthlyTarget":
        child = Obx(() {
          final wattSaveController = Get.find<WattSaveController>();

          // Read observable to prevent GetX improper use error
          final isLoading =
              wattSaveController.isLoadingNextMonthGraphData.value;

          final target = wattSaveController
              .nextMonthEnergyTargetModel.value?.nextMonthTarget;
          final blackBox = wattSaveController
              .nextMonthEnergyTargetModel.value?.currentMonthBlackBox;
          final editModal = wattSaveController
              .nextMonthEnergyTargetModel.value?.editGoalModal;
          final message = wattSaveController
              .nextMonthEnergyTargetModel.value?.message
              ?.toString();
          final isEmpty = target == null;

          void openEditDialog() {
            DateTime now = DateTime.now();
            DateTime nextMonth = DateTime(now.year, now.month + 1, 1);
            String targetMonthFormat = DateFormat('yyyy-MM').format(nextMonth);

            showDialog(
              context: Get.context!,
              builder: (_) => EditEnergyGoalBottomSheet(
                blackBoxUsage: blackBox?.usage ?? 320,
                blackBoxTitle: blackBox?.title ?? "CURRENT GOAL",
                blackBoxLabel: blackBox?.label ??
                    "Target For ${DateFormat('MMMM yyyy').format(now)}",
                userSavedCustomGoal:
                    editModal?.userSavedCustomGoal ?? target?.usage ?? 320,
                systemEstimation: editModal?.systemEstimation ?? 320,
                targetMonthFormat: targetMonthFormat,
              ),
            );
          }

          return GestureDetector(
            onTap: () {
              if (isEmpty) {
                openEditDialog();
              } else {
                Get.toNamed(WattSaveScreen.routeName);
              }
            },
            child: CustomizeDashboardMonthlyEnergyTarget(
              title: "Monthly Energy Target",
              chip: "WattSave",
              statusText: "Target Hit! Congratulations",
              targetKwh: "0.0",
              price: "0.0",
              onAction: () {
                if (isEmpty) {
                  openEditDialog();
                } else {
                  Get.toNamed(WattSaveScreen.routeName);
                }
              },
              onEdit: openEditDialog,
              showAction: false,
              showChip: false,
            ),
          );
        });
        break;

      case "projectProgress":
        child = CustomizeDashboardProjectProgress(
          projects: controller.projectList,
          showAction: false,
          showChip: false,
        );
        break;

      case "upcomingTasks":
        child = const CustomizeDashboardUpcomingTasks(
          showAction: false,
          showChip: false,
        );
        break;

      case "goals":
        child = CustomizeDashboardGoals(
          goals: controller.goalsList,
          showAction: false,
          showChip: false,
        );
        break;

      default:
        child = const SizedBox();
    }

    return _wrapWithSubscriptionLock(child: child, id: id);
  }

  Widget _wrapWithSubscriptionLock(
      {required Widget child, required String id}) {
    // List of IDs that are ALWAYS free (Family Related)
    final freeIds = [
      "tasks",
      "cleanliness",
      "roomCleanliness",
      "upcomingTasks",
      "goals"
    ];

    if (freeIds.contains(id)) return child;

    final subscriptionController = Get.find<SubscriptionController>();

    return Obx(() {
      bool isPremium = subscriptionController.isPremium.value;
      if (isPremium) return child;

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Get.toNamed(SubscriptionScreen.routeName),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Using ClipRRect to keep blur within container bounds
            ClipRRect(
              borderRadius: BorderRadius.circular(15.r),
              child: IgnorePointer(
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: child,
                ),
              ),
            ),
            // Semi-transparent overlay to darken the background
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(15.r),
              ),
            ),
            // Lock UI
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline,
                      color: const Color(0xffC58B77), size: 18.sp),
                  SizedBox(width: 8.w),
                  Text(
                    "Unlock Premium",
                    style: AppTextStyle.style(
                      color: const Color(0xff121212),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
