import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'package:alexavierhar_flutter/features/dashboard/data/model/chart_data.dart';
import '../controller/watt_save_controller.dart';
import 'edit_reading_dialogue.dart';

class EnergyUsageWidget extends StatelessWidget {
  EnergyUsageWidget({
    super.key,
    required this.data1,
    required this.data2,
    required this.data3,
    required this.data4,
  });

  final List<ChartData> data1; // electricity consumption
  final List<ChartData> data2; // gas consumption
  final List<ChartData> data3; // electricity cost
  final List<ChartData> data4; // gas cost

  final controller = Get.find<WattSaveController>();

  // ---------- helpers ----------

  double _getMaxValue(List<ChartData> a, List<ChartData> b) {
    final all = [...a, ...b].map((e) => (e.kWh).toDouble()).toList();
    if (all.isEmpty) return 10;
    return all.reduce((x, y) => x > y ? x : y);
  }

  /// round axis max upward so top point never clips

  double _roundAxisMax(double max) {
    if (max <= 0) return 10;
    return max;
  }


  double _axisInterval(double max) {
    final i = (max / 4);
    return i <= 0 ? 1 : i;
  }

  @override
  Widget build(BuildContext context) {
    final rawConsumptionMax = _getMaxValue(data1, data2);
    final rawCostMax = _getMaxValue(data3, data4);

    print("API Max Consumption = $rawConsumptionMax");
    print("API Max Cost = $rawCostMax");

    final maxConsumption = _roundAxisMax(rawConsumptionMax);
    final maxCost = _roundAxisMax(rawCostMax);

    final consumptionInterval = _axisInterval(maxConsumption);
    final costInterval = _axisInterval(maxCost);

    final TrackballBehavior _trackball = TrackballBehavior(
      enable: true,
      activationMode: ActivationMode.singleTap,
      tooltipSettings: InteractiveTooltip(
        enable: true,
        format: 'point.x : point.y',
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            /// ---------- HEADER ----------
            Padding(
              padding: const EdgeInsets.only(top: 15, left: 15, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Energy Usage Over Time',
                    style: AppTextStyle.title18().copyWith(fontSize: 17.sp),
                  ),
                  GestureDetector(
                    onTap: () async {
                      await controller.getLastMonthEnergyTarget();
                      showDialog(
                        context: context,
                        builder: (_) => EditReadingDialogue(),
                      );
                    },
                    child: Container(
                      height: 30.h,
                      width: 32.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0XFFBFAEA6)),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: SvgPicture.asset(
                          AppImages.penLine,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 12.h),
            Container(height: 1, color: Color(0xffBFAEA6)),

            /// ---------- CHART ----------
            SizedBox(
              height: 220.h,
              child: SfCartesianChart(
                margin: EdgeInsets.fromLTRB(14, 0, 14, 14),
                plotAreaBorderWidth: 0,
                primaryXAxis: CategoryAxis(
                  interval: 1,
                  majorGridLines: MajorGridLines(width: 0),
                  labelStyle: TextStyle(fontSize: 12),
                  labelPlacement: LabelPlacement.onTicks,
                  edgeLabelPlacement: EdgeLabelPlacement.shift,
                ),
                trackballBehavior: _trackball,

                /// LEFT AXIS — kWh
                primaryYAxis: NumericAxis(
                  minimum: 0,
                  maximum: maxConsumption == 0 ? 10 : maxConsumption,
                  interval: consumptionInterval,
                  plotOffsetEnd: 60,
                  labelFormat: '{value}kWh',
                  axisLine: AxisLine(width: 0),
                  majorGridLines: MajorGridLines(
                    dashArray: [5, 5],
                    width: 1,
                    color: Color(0xffd9ceca),
                  ),
                ),

                /// RIGHT AXIS — COST
                axes: <ChartAxis>[
                  NumericAxis(
                    name: 'secondaryYAxis',
                    opposedPosition: true,
                    minimum: 0,
                    maximum: maxCost == 0 ? 10 : maxCost,
                    interval: costInterval,
                    plotOffsetEnd: 60,
                    numberFormat: NumberFormat('#,##0.##'),
                    labelFormat: '£{value}',
                    axisLine: AxisLine(width: 0),
                    majorGridLines: MajorGridLines(width: 0),
                    labelStyle: TextStyle(
                      color: Color(0xff6F913D),
                      fontSize: 12,
                    ),
                  )
                ],

                /// ---------- SERIES ----------
                series: [
                  /// Electricity Consumption
                  AreaSeries<ChartData, String>(
                    dataSource: data1,
                    xValueMapper: (d, _) => d.month,
                    yValueMapper: (d, _) => d.kWh,
                    borderColor: Color(0xffDB6E00),
                    borderWidth: 2,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xffDB6E00).withValues(alpha: .25),
                        Colors.transparent
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),

                  /// Gas Consumption
                  AreaSeries<ChartData, String>(
                    dataSource: data2,
                    xValueMapper: (d, _) => d.month,
                    yValueMapper: (d, _) => d.kWh,
                    borderColor: Color(0xff45C6BC),
                    borderWidth: 2,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff45C6BC).withValues(alpha: .25),
                        Colors.transparent
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),

                  /// Electricity Cost (SECONDARY AXIS)
                  AreaSeries<ChartData, String>(
                    yAxisName: 'secondaryYAxis',
                    dataSource: data3,
                    xValueMapper: (d, _) => d.month,
                    yValueMapper: (d, _) => d.kWh,
                    borderColor: Color(0xff6F913D),
                    borderWidth: 2,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff6F913D).withValues(alpha: .25),
                        Colors.transparent
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),

                  /// Gas Cost (SECONDARY AXIS)
                  AreaSeries<ChartData, String>(
                    yAxisName: 'secondaryYAxis',
                    dataSource: data4,
                    xValueMapper: (d, _) => d.month,
                    yValueMapper: (d, _) => d.kWh,
                    borderColor: Color(0xff0959FB),
                    borderWidth: 2,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff0959FB).withValues(alpha: .25),
                        Colors.transparent
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Column(
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Container(
                              color: Color(0xffDB6E00),
                              height: 10.h,
                              width: 10.w,
                            ),
                          ),
                          SizedBox(
                            width: 8.w,
                          ),
                          Expanded(
                            child: Text(
                              "Electricity Consumption",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      Row(
                        children: [
                          ClipOval(
                            child: Container(
                              color: Color(0xff6F913D),
                              height: 10.h,
                              width: 10.w,
                            ),
                          ),
                          SizedBox(
                            width: 8.w,
                          ),
                          Text(
                            "Electricity Cost",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                        ],
                      ),
                    ],
                  )),
                  Expanded(
                      child: Column(
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Container(
                              color: Color(0xff45C6BC),
                              height: 10.h,
                              width: 10.w,
                            ),
                          ),
                          SizedBox(
                            width: 8.w,
                          ),
                          Text(
                            "Gas Consumption",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      Row(
                        children: [
                          ClipOval(
                            child: Container(
                              color: Color(0xff0959FB),
                              height: 10.h,
                              width: 10.w,
                            ),
                          ),
                          SizedBox(
                            width: 8.w,
                          ),
                          Text(
                            "Gas Cost",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                        ],
                      ),
                    ],
                  )),
                ],
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
          ],
        ),
      ),
    );
  }
}


