import 'package:alexavierhar_flutter/features/wattsave/controller/watt_save_controller.dart';
import 'package:alexavierhar_flutter/features/wattsave/widget/add_reading_dialogue.dart';
import 'package:alexavierhar_flutter/features/wattsave/widget/energy_forcast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../common/widgets/cuatom_app_bar.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/helper/watt_save_utils.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:alexavierhar_flutter/features/dashboard/data/model/chart_data.dart';
import '../../home_scope/widget/progress_bar.dart';
import '../../settings/controller/settings_controller.dart';
import 'package:intl/intl.dart';
import '../widget/bottom_tips_list.dart';
import '../widget/edit_energy_goal_bottom_sheet.dart';
import '../widget/energy_shimmer_widget.dart';
import '../widget/energy_usage_widget.dart';
import '../widget/month_target_shimmer_widget.dart';
import '../widget/months_target.dart';
import '../widget/tips_shimmer_widget.dart';
import '../widget/usage_list.dart';
import '../../dashboard/widget/test_widget/cleanliness_widget.dart';

class WattSaveScreen extends StatelessWidget {
  static const String routeName = '/watt_save_screen';
  WattSaveScreen({super.key});

  final controller = Get.find<WattSaveController>();
  final settingsController = Get.find<SettingsController>();
  final controller2 = Get.find<WattSaveController>();

  // top of file — outside any class
  List<ChartData> buildForecastChartData(
    List<String> labels,
    List<num> values,
  ) {
    final len = labels.length < values.length ? labels.length : values.length;

    return List.generate(len, (i) {
      return ChartData(
        labels[i],
        double.parse(values[i].toStringAsFixed(2)),
        0,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      drawer: MyCustomDrawer(),
      appBar: CustomAppBar(
        title: 'WattSave',
        action: Obx(() {
          settingsController.currentUserAccess.value;
          return GestureDetector(
            onTap: () {
              if (settingsController.hasAddAccess("WattSave")) {
                showDialog(
                  context: context,
                  builder: (context) => AddReadingDialogue(),
                );
              } else {
                settingsController.showAddDeniedMessage();
              }
            },
            child: SvgPicture.asset(AppImages.taskIcn,),
          );
        }),
      ),


      body: RefreshIndicator(
        onRefresh: () => controller.refreshAllData(),
        child: SingleChildScrollView(
          child: Column(
            children: [

              SizedBox(
                height: 20.h,
              ),

              UsageList(),

              SizedBox(
                height: 18.h,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() {
                  if (controller.isDashboardLoading.value) {
                    return SmallBarShimmer();
                  }

                  return HomeProgressBar(
                    height: 4.5,
                    width: double.infinity,
                    backgroundColor: const Color(0xffd6d3d0),
                    progressColors: const [Colors.black, Colors.black],
                    completeValue: controller.usageScrollProgress.value,
                    mainValue: 100,
                  );

                }),
              ),



              SizedBox(
                height: 20.h,
              ),

              Obx(() {
                final isLoading = controller.isLoadingGraphData.value;
                final graphData = controller.energyGraphResponseModel.value;

                if (isLoading || graphData == null) {
                  return EnergyUsageShimmerWidget();
                }

                if (graphData.data == null || graphData.data!.months == null || graphData.data!.months!.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: EmptyDashboardCard(
                      title: "Add your monthly energy readings",
                      buttonText: "Add Readings",
                      onTap: () {
                        if (settingsController.hasAddAccess("WattSave")) {
                          showDialog(
                            context: context,
                            builder: (context) => const AddReadingDialogue(),
                          );
                        } else {
                          settingsController.showAddDeniedMessage();
                        }
                      },
                    ),
                  );
                }

                final months = graphData.data!.months!;
                final series = graphData.data!.series!;

                final data1 = buildChartData(
                  months,
                  series.electricityConsumption?.values ?? [],
                );

                final data2 = buildChartData(
                  months,
                  series.gasConsumption!.values!,
                );

                final data3 = buildChartData(
                  months,
                  series.electricityCost!.values!,
                );

                final data4 = buildChartData(
                  months,
                  series.gasCost!.values!,
                );

                return EnergyUsageWidget(
                  data1: data1,
                  data2: data2,
                  data3: data3,
                  data4: data4,
                );
              }),

              SizedBox(
                height: 18.h,
              ),

              // Energy Target
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() {
                  if (controller.isDashboardLoading.value) {
                    return MonthsTargetShimmer();
                  }

                  final energyTargetCard = controller.wattSaveDashBordModel.value?.data?.energyTargetCard;
                  final message = energyTargetCard?.message ?? 'Target For next month';
                  final statusColor = energyTargetCard?.statusColor ?? "green";
                  final targetStr = energyTargetCard?.target ?? "0.0 kWh";
                  final targetCostStr = energyTargetCard?.targetCost ?? "£0.00";
                  final label = "Next month's target";

                  return MonthsTarget(
                    status: message,
                    //nextTarget: "$targetStr ($targetCostStr)",
                    nextTarget: "$targetStr",
                    statusColor: statusColor,
                    label: label,
                    onPenTap: () async {
                      DateTime now = DateTime.now();
                      DateTime nextMonth = DateTime(now.year, now.month + 1, 1);
                      String targetMonthFormat = DateFormat('yyyy-MM').format(nextMonth);

                      final targetKwhStr = energyTargetCard?.target?.replaceAll(RegExp(r'[^0-9.]'), '') ?? "320";
                      final systemEstStr = energyTargetCard?.systemEstimate?.replaceAll(RegExp(r'[^0-9.]'), '') ?? "320";
                      
                      final double targetKwh = double.tryParse(targetKwhStr) ?? 320.0;
                      final double systemEst = double.tryParse(systemEstStr) ?? 320.0;

                      showDialog(
                        context: context,
                        builder: (_) => EditEnergyGoalBottomSheet(
                          blackBoxUsage: targetKwh,
                          blackBoxTitle: "CURRENT GOAL",
                          blackBoxLabel: "Target For ${DateFormat('MMMM yyyy').format(now)}",
                          userSavedCustomGoal: targetKwh,
                          systemEstimation: systemEst,
                          targetMonthFormat: targetMonthFormat,
                        ),
                      );},

                  );
                }),
              ),

              SizedBox(
                height: 18.h,
              ),


              //Energy forecast
              Obx(() {
                if (controller.isLoadingEnergyForeCastData.value) {
                  return Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  );
                }

                final forecast = controller.energyForecastModel.value;
                if (forecast == null) return SizedBox();

                final predicted = buildForecastChartData(
                  forecast.labels ?? [],
                  forecast.predicted ?? [],
                );

                final actual = buildForecastChartData(
                  forecast.labels ?? [],
                  forecast.actual ?? [],
                );

                return EnergyForecast(
                  data1: predicted,
                  data2: actual,
                );
              }),



              SizedBox(
                height: 18.h,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Simple Tips to Lower Your\nEnergy Usage",
                      style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff121212)),
                    ),
                    _RefreshIconWidget(
                      onTap: () {
                        controller.fetchNextTips();
                      },
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),

              Obx(() {
                if (controller.isLoadingTipsData.value && controller.accumulatedTips.isEmpty) {
                  return TipsShimmer();
                }

                final tips = controller.accumulatedTips;

                if (tips.isEmpty) {
                  if (controller.isAllTipsShown.value) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 30.h),
                      child: Center(
                        child: Text(
                          "All tips have been shown.",
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    );
                  }
                  return const SizedBox();
                }

                return BottomTipsList(
                  tips: tips,
                  onTap: (id) async {
                    await controller.disMissTipsDataInfo(id: id);
                  },
                );
              }),
              SizedBox(
                height: 10.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SmallBarShimmer extends StatelessWidget {
  const SmallBarShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4.5,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

class _RefreshIconWidget extends StatefulWidget {
  final VoidCallback onTap;
  const _RefreshIconWidget({required this.onTap});

  @override
  State<_RefreshIconWidget> createState() => _RefreshIconWidgetState();
}

class _RefreshIconWidgetState extends State<_RefreshIconWidget> {
  double turns = 0.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => turns += 1.0);
        widget.onTap();
      },
      child: AnimatedRotation(
        turns: turns,
        duration: const Duration(milliseconds: 500),
        child: SvgPicture.asset(
          AppImages.refreshSvg,
          height: 24.h,
          width: 24.w,
        ),
      ),
    );
  }
}
