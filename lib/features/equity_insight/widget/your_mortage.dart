import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/widgets/custom_info_widget.dart';
import '../../../util/app_constants/app_info_text.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MortgageChartData {
  final double year;
  final double amount;
  MortgageChartData(this.year, this.amount);
}

class YourMortageWidget extends StatelessWidget {
  const YourMortageWidget({
    super.key,
    required this.data1,
    this.data2 = const [],
    this.data3 = const [],
    this.data4 = const [],
    this.data5 = const [],
    required this.maxYAxis,
    required this.yInterval,
    required this.maxXAxis,
    required this.xInterval,
    required this.onTap,
    required this.rotedOnTap,
    this.isFullScreen = false,
  });

  final List<MortgageChartData> data1;
  final List<MortgageChartData> data2;
  final List<MortgageChartData> data3;
  final List<MortgageChartData> data4;
  final List<MortgageChartData> data5;
  final double maxYAxis;
  final double yInterval;
  final double maxXAxis;
  final double xInterval;
  final VoidCallback onTap;
  final VoidCallback rotedOnTap;
  final bool isFullScreen;

  @override
  Widget build(BuildContext context) {
    Widget chartWidget = SfCartesianChart(
      margin: EdgeInsets.only(top: 15, left: 14, right: 14, bottom: 14),
      plotAreaBorderWidth: 0,
      legend: Legend(
        isVisible: true,
        position: LegendPosition.bottom,
        alignment: ChartAlignment.center,
        itemPadding: 15,
        padding: 10,
        iconHeight: 12,
        iconWidth: 12,
        textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xff121212)),
        overflowMode: LegendItemOverflowMode.scroll,
      ),
      primaryXAxis: NumericAxis(
        minimum: 0,
        maximum: maxXAxis,
        interval: xInterval,
        majorGridLines: const MajorGridLines(width: 0),
        axisLine: const AxisLine(width: 0),
        majorTickLines: const MajorTickLines(size: 0),
        axisLabelFormatter: (AxisLabelRenderDetails args) {
          if (args.value % 1 == 0) {
            return ChartAxisLabel('${args.value.toInt()}Y', args.textStyle);
          }
          return ChartAxisLabel('${args.value.toStringAsFixed(1)}Y', args.textStyle);
        },
        labelStyle: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: Color(0xff121212)),
      ),
      primaryYAxis: NumericAxis(
        minimum: 0,
        maximum: maxYAxis,
        interval: yInterval,
        plotOffsetEnd: 0,
        majorTickLines: const MajorTickLines(size: 0),
        axisLabelFormatter: (AxisLabelRenderDetails args) {
          if (args.value == 0) {
            return ChartAxisLabel('£0', args.textStyle);
          }
          return ChartAxisLabel('£${args.value.toInt()}k', args.textStyle);
        },
        labelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 10,
            color: Color(0xff121212)),
        majorGridLines: const MajorGridLines(
            dashArray: [5, 5], width: 1, color: Color(0xffd9ceca)),
        axisLine: const AxisLine(width: 0),
      ),
      series: <CartesianSeries<MortgageChartData, num>>[
        if (data1.isNotEmpty)
          SplineSeries<MortgageChartData, num>(
            name: 'Balance',
            dataSource: data1,
            xValueMapper: (MortgageChartData data, _) => data.year,
            yValueMapper: (MortgageChartData data, _) => data.amount,
            color: Color(0xFF235A81), // Solid Blue
            width: 2,
          ),
        if (data3.isNotEmpty)
          SplineSeries<MortgageChartData, num>(
            name: 'Equity',
            dataSource: data3,
            xValueMapper: (MortgageChartData data, _) => data.year,
            yValueMapper: (MortgageChartData data, _) => data.amount,
            color: Color(0xFFED7D31), // Solid Orange
            width: 2,
          ),
        if (data2.isNotEmpty)
          SplineSeries<MortgageChartData, num>(
            name: 'Balance (Overpayment)',
            dataSource: data2,
            xValueMapper: (MortgageChartData data, _) => data.year,
            yValueMapper: (MortgageChartData data, _) => data.amount,
            color: Color(0xFF328236), // Green
            width: 2,
            dashArray: <double>[5, 5],
          ),
        if (data4.isNotEmpty)
          SplineSeries<MortgageChartData, num>(
            name: 'Equity (Overpayment)',
            dataSource: data4,
            xValueMapper: (MortgageChartData data, _) => data.year,
            yValueMapper: (MortgageChartData data, _) => data.amount,
            color: Color(0xFF45A5E5), // Light Blue
            width: 2,
            dashArray: <double>[5, 5],
          ),
        if (data5.isNotEmpty)
          LineSeries<MortgageChartData, num>(
            name: 'Current Year',
            dataSource: data5,
            xValueMapper: (MortgageChartData data, _) => data.year,
            yValueMapper: (MortgageChartData data, _) => data.amount,
            color: Colors.red,
            width: 2,
            dashArray: <double>[5, 5],
          ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        isFullScreen ? 'Your Mortgage Debt Over Time' : 'Your Mortgage Debt\nOver Time',
                        style: AppTextStyle.title18().copyWith(
                            fontSize: isFullScreen ? 16 : 17.sp, 
                            height: 1.2),
                      ),
                    ),

                    Row(
                      children: [
                        // Icon(Icons.info_outline, size: 20.sp, color: Color(0xff6F7C8E)),
                        CustomInfoWidget(text: InfoTextName.mortgageDebtOverTime,offset: Offset(20, 20),),
                        SizedBox(width: 12.w),
                        GestureDetector(
                            onTap: rotedOnTap,
                            child: Icon(isFullScreen ? Icons.close_fullscreen : Icons.open_in_full, size: isFullScreen ? 24 : 20.sp, color: Color(0xff121212))),
                        SizedBox(width: 12.w),
                        // Container(
                        //   padding: EdgeInsets.all(4.r),
                        //   decoration: BoxDecoration(
                        //     border: Border.all(color: Color(0xffE6EAF0)),
                        //     borderRadius: BorderRadius.circular(8.r),
                        //   ),
                        //   child: Icon(Icons.filter_list, size: 20.sp, color: Color(0xff121212)),
                        // )
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                height: 1.h,
                width: double.infinity,
                color: Color(0xffBFAEA6),
              ),
              isFullScreen
                  ? Expanded(child: chartWidget)
                  : SizedBox(
                      height: 300.h,
                      child: chartWidget,
                    ),
              SizedBox(
                height: 4.h,
              ),
              if (!isFullScreen) ...[
                Container(
                  height: 1.h,
                  width: double.infinity,
                  color: Color(0xffBFAEA6),
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: CustomElevatedButton(
                    onPressed: onTap,
                    text: "Simulate Overpayment",
                    backgroundColor: Colors.black,
                    height: 36.h,
                  ),
                ),
                SizedBox(height: 15.h),
              ],
            ],
          )),
    );
  }
}
