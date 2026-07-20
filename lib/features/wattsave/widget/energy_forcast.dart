import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../common/widgets/custom_info_widget.dart';
import '../../../util/app_constants/app_info_text.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:get/get.dart';
import '../controller/watt_save_controller.dart';

import 'package:alexavierhar_flutter/features/dashboard/data/model/chart_data.dart';

class EnergyForecast extends StatelessWidget {
  const EnergyForecast({
    super.key,
    required this.data1,
    required this.data2,
  });

  final List<ChartData> data1; // predicted
  final List<ChartData> data2; // actual

  int _getMaxIntValue(List<ChartData> a, List<ChartData> b) {
    final all = [...a, ...b].map((e) => (e.kWh)).toList();
    if (all.isEmpty) return 10;
    final max = all.reduce((x, y) => x > y ? x : y);
    return max.ceil(); // force integer
  }

  int _roundAxisMaxInt(int max) {
    if (max <= 10) return 10;
    if (max <= 50) return ((max / 10).ceil()) * 10; // 47 → 50
    if (max <= 100) return ((max / 20).ceil()) * 20; // 83 → 100
    if (max <= 500) return ((max / 100).ceil()) * 100; // 378 → 400
    return ((max / 200).ceil()) * 200;
  }

  int _axisIntervalInt(int max) {
    final i = (max / 4).ceil();
    return i <= 0 ? 1 : i;
  }

  @override
  Widget build(BuildContext context) {
    final rawMax = _getMaxIntValue(data1, data2);
    final axisMax = _roundAxisMaxInt(rawMax);
    final axisInterval = _axisIntervalInt(axisMax);

    print("API highest = $rawMax");
    print("Axis max = $axisMax");

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15, left: 15, right: 15),
              child: Row(
                children: [
                  Text(
                    'Energy Forecast and Target',
                    style: AppTextStyle.title18().copyWith(fontSize: 17.sp),
                  ),
                  SizedBox(width: 5.w,),
                  CustomInfoWidget(text: InfoTextName.energyForecastTarget,offset: Offset(-173, 20),)

                ],
              ),
            ),
            SizedBox(height: 12.h),
            Container(height: 1, color: Color(0xffBFAEA6)),
            SizedBox(
              height: 210.h,
              child: SfCartesianChart(
                margin: EdgeInsets.fromLTRB(14, 0, 14, 14),
                plotAreaBorderWidth: 0,
                primaryXAxis: CategoryAxis(
                  interval: 1,
                  majorGridLines: MajorGridLines(width: 0),
                  labelPlacement: LabelPlacement.onTicks,
                  axisLabelFormatter: (AxisLabelRenderDetails args) {
                    final int index = args.value.toInt();
                    final int lastIndex = data1.isNotEmpty ? data1.length - 1 : (data2.isNotEmpty ? data2.length - 1 : 11);

                    if (index == 0 || index == 3 || index == 6 || index == 9 || index == lastIndex) {
                      String labelText = args.text;
                      
                      // Fallback in case args.text is empty
                      if (labelText.isEmpty) {
                        if (data1.isNotEmpty && index < data1.length) {
                          labelText = data1[index].month;
                        } else if (data2.isNotEmpty && index < data2.length) {
                          labelText = data2[index].month;
                        }
                      }
                      
                      return ChartAxisLabel(labelText, args.textStyle);
                    }
                    return ChartAxisLabel('', args.textStyle);
                  },
                ),
                primaryYAxis: NumericAxis(
                  minimum: 0,
                  maximum: axisMax.toDouble(),
                  interval: axisInterval.toDouble(),
                  plotOffsetEnd: 60,
                  labelFormat: '{value}kWh',
                  axisLine: AxisLine(width: 0),
                  majorGridLines: MajorGridLines(
                    dashArray: [5, 5],
                    width: 1,
                    color: Color(0xffd9ceca),
                  ),
                ),
                series: [
                  /// Predicted
                  AreaSeries<ChartData, String>(
                    name: "Predicted",
                    dataSource: data1,
                    xValueMapper: (d, _) => d.month,
                    yValueMapper: (d, _) => d.kWh,
                    borderColor: Color(0xffbf816c),
                    borderWidth: 2,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xffbf816c).withValues(alpha: .2),
                        Colors.transparent
                      ],
                    ),
                  ),

                  /// Actual
                  AreaSeries<ChartData, String>(
                    name: "Actual",
                    dataSource: data2,
                    xValueMapper: (d, _) => d.month,
                    yValueMapper: (d, _) => d.kWh,
                    borderColor: Color(0xff6f913d),
                    borderWidth: 2,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff6f913d).withValues(alpha: .2),
                        Colors.transparent
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ClipOval(
                        child: Container(
                          color: Color(0xffbf816c),
                          height: 10.h,
                          width: 10.w,
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      Expanded(
                        child: Text(
                          "Predicted Energy Usage",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                    ],
                  )),
                  Expanded(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ClipOval(
                        child: Container(
                          color: Color(0xff6f913d),
                          height: 10.h,
                          width: 10.w,
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      Text(
                        "Actual Reported Usage",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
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









