import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../wattsave/controller/watt_save_controller.dart';
import '../../../wattsave/screen/wattsave_screen.dart';
import 'cleanliness_widget.dart';
import 'dashboard_container.dart';
import '../../../wattsave/widget/add_reading_dialogue.dart';




class CustomizeDashboardHomeEnergyUsage extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const CustomizeDashboardHomeEnergyUsage({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WattSaveController>();
    return Obx(() {
      final isLoading = controller.isLoadingGraphData.value;
      final graph = controller.energyGraphResponseModel.value;

      /// -------- LOADING --------
      if (isLoading || graph == null) {
        return const CleanlinessShimmer();
      }
      /// -------- EMPTY STATE --------
      if (graph.data == null ||
          graph.data!.months == null ||
          graph.data!.months!.isEmpty) {

        if (showAction) {
          return SizedBox(
            height: 240.h,
            child: DashboardContainer(
              title: "Home Energy Usage",
              chip: "WattSave",
              onAction: onAction,
              isAdded: isAdded,
              showAction: true,
              showChip: showChip,
              child: EmptyDashboardCard(
                buttonText: 'Add Readings',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddReadingDialogue(),
                  );
                },
                showAction: true,
                isCompact: false,
                isWithinContainer: true,
              ),
            ),
          );
        } else {
          return EmptyDashboardCard(
            title: "Add your monthly energy readings",
            buttonText: "Add Readings",
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => const AddReadingDialogue(),
              );
            },
          );
        }
      }

      final months = graph.data!.months!;

      final electricityValues = graph.data!.series?.electricityConsumption?.values ?? [];

      final gasValues = graph.data!.series?.gasConsumption?.values ?? [];

      final electricityCost = graph.data!.series?.electricityCost?.values ?? [];

      final gasCost = graph.data!.series?.gasCost?.values ?? [];

      List<ChartData> electricityConsumption =
      _buildChartData(months, electricityValues);

      List<ChartData> gasConsumption =
      _buildChartData(months, gasValues);

      List<ChartData> electricityCostData =
      _buildChartData(months, electricityCost);

      List<ChartData> gasCostData =
      _buildChartData(months, gasCost);

      if (!showAction) {
        return GestureDetector(
          onTap: () {
            Get.toNamed(WattSaveScreen.routeName);
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Home Energy Usage",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff4A4A4A),
                  ),
                ),
                SizedBox(height: 10.h),
                _innerCard(
                  electricityConsumption,
                  gasConsumption,
                  electricityCostData,
                  gasCostData,
                ),
              ],
            ),
          ),
        );
      }

      /// -------- CUSTOMIZE VIEW --------
      return GestureDetector(
        onTap: () {
          Get.toNamed(WattSaveScreen.routeName);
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
                    "Home Energy Usage",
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
                    "WattSave",
                    style: AppTextStyle.style(fontSize: 10.sp),
                  ),
                ),
              SizedBox(height: 12.h),
              _innerCard(
                electricityConsumption,
                gasConsumption,
                electricityCostData,
                gasCostData,
              ),
            ],
          ),
        ),
      );
    });
  }

  /// -------- BUILD CHART DATA --------

  List<ChartData> _buildChartData(
      List<String> months,
      List<double> values,
      ) {
    return List.generate(
      months.length,
          (index) => ChartData(
        months[index],
        index < values.length ? values[index] : 0,
      ),
    );
  }

  /// -------- MAX VALUE --------

  double _getMax(List<ChartData> a, List<ChartData> b) {
    final all = [...a, ...b].map((e) => e.kWh).toList();
    if (all.isEmpty) return 10;
    final m = all.reduce((x, y) => x > y ? x : y);
    return m <= 0 ? 10 : m;
  }

  double _getAxisInterval(double max) {
    final i = max / 4;
    return i <= 0 ? 1 : i;
  }

  /// -------- CHART --------

  Widget _innerCard(
      List<ChartData> electricity,
      List<ChartData> gas,
      List<ChartData> electricityCost,
      List<ChartData> gasCost,
      ) {
    final maxConsumption = _getMax(electricity, gas);
    final maxCost = _getMax(electricityCost, gasCost);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 10.h, bottom: 6.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: SizedBox(
        height: 170.h,
        child: SfCartesianChart(
          plotAreaBorderWidth: 0,
          primaryXAxis: CategoryAxis(
            majorGridLines: const MajorGridLines(width: 0),
            interval: 1,
            plotOffsetStart: 0,
            plotOffsetEnd: 0,
            edgeLabelPlacement: EdgeLabelPlacement.shift,
            labelPlacement: LabelPlacement.onTicks,

          ),

          /// LEFT AXIS
          primaryYAxis: NumericAxis(
            minimum: 0,
            maximum: maxConsumption,
            interval: _getAxisInterval(maxConsumption),
            labelFormat: '{value}kWh',
            axisLine: const AxisLine(width: 0),
            majorGridLines: const MajorGridLines(
              dashArray: [5, 5],
              width: 1,
              color: Color(0xffD9CECA),
            ),
          ),

          /// RIGHT AXIS
          axes: [
            NumericAxis(
              name: 'secondaryYAxis',
              opposedPosition: true,
              minimum: 0,
              maximum: maxCost,
              interval: _getAxisInterval(maxCost),
              numberFormat: NumberFormat('#,##0.##'),
              labelFormat: '£{value}',
              axisLine: const AxisLine(width: 0),
              majorGridLines: const MajorGridLines(width: 0),
            )
          ],

            series: [

              /// Electricity Consumption
              AreaSeries<ChartData, String>(
                dataSource: electricity,
                xValueMapper: (d, _) => d.month,
                yValueMapper: (d, _) => d.kWh,
                borderColor: const Color(0xffDB6E00),
                borderWidth: 2,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xffDB6E00).withValues(alpha: .25),
                    Colors.transparent
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),

              /// Gas Consumption
              AreaSeries<ChartData, String>(
                dataSource: gas,
                xValueMapper: (d, _) => d.month,
                yValueMapper: (d, _) => d.kWh,
                borderColor: const Color(0xff45C6BC),
                borderWidth: 2,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xff45C6BC).withValues(alpha: .25),
                    Colors.transparent
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),

              /// Electricity Cost
              AreaSeries<ChartData, String>(
                yAxisName: 'secondaryYAxis',
                dataSource: electricityCost,
                xValueMapper: (d, _) => d.month,
                yValueMapper: (d, _) => d.kWh,
                borderColor: const Color(0xff6F913D),
                borderWidth: 2,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xff6F913D).withValues(alpha: .25),
                    Colors.transparent
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),

              /// Gas Cost
              AreaSeries<ChartData, String>(
                yAxisName: 'secondaryYAxis',
                dataSource: gasCost,
                xValueMapper: (d, _) => d.month,
                yValueMapper: (d, _) => d.kWh,
                borderColor: const Color(0xff0959FB),
                borderWidth: 2,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xff0959FB).withValues(alpha: .25),
                    Colors.transparent
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ]
        ),
      ),
    );
  }
}

class ChartData {
  final String month;
  final double kWh;

  ChartData(this.month, this.kWh);
}




