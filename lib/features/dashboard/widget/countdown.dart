import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CountDownWidget extends StatelessWidget {
  final dynamic paymentLeft;
  final dynamic timeLeft;
  final dynamic completed;
  final dynamic remaining;
  final dynamic paymentAmount;
  final dynamic nextPayment;

  const CountDownWidget({
    super.key,
    required this.paymentLeft,
    required this.timeLeft,
    required this.completed,
    required this.remaining,
    required this.paymentAmount,
    required this.nextPayment,
  });

  @override
  Widget build(BuildContext context) {
    final int compInt = (double.tryParse(completed.toString()) ?? 0).round();
    final int remInt = (double.tryParse(remaining.toString()) ?? 0).round();

    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15, left: 15, right: 15),
              child: Text(
                'Mortgage Countdown',
                style: AppTextStyle.title18().copyWith(fontSize: 17.sp),
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xffBFAEA6),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1.h, color: Color(0xffe0e0e0)),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 70.h,
                            width: 70.w,
                            child: SfCircularChart(
                              margin: EdgeInsets.zero,
                              series: <CircularSeries>[
                                PieSeries<_ChartData, String>(
                                  dataSource: [
                                    _ChartData(
                                        '$remInt%',
                                        double.tryParse(remaining.toString()) ??
                                            0,
                                        Color(0xffE3E3E4)),
                                    _ChartData(
                                        '$compInt%',
                                        double.tryParse(completed.toString()) ??
                                            0,
                                        Color(0xff008A15)),
                                  ],
                                  xValueMapper: (_ChartData data, _) =>
                                      data.label,
                                  yValueMapper: (_ChartData data, _) =>
                                      data.value,
                                  pointColorMapper: (_ChartData data, _) =>
                                      data.color,
                                  dataLabelMapper: (_ChartData data, _) => '${data.value}%',
                                  dataLabelSettings: const DataLabelSettings(isVisible: false),
                                  radius: '100%',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Text(
                            "$paymentLeft Payments Left",
                            style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            "Time Remaining: $timeLeft",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          Row(
                            children: [
                              Container(
                                height: 8.h,
                                width: 15.w,
                                decoration: BoxDecoration(
                                    color: Color(0xff008a15),
                                    borderRadius: BorderRadius.circular(16.r)),
                              ),
                              SizedBox(
                                width: 6.w,
                              ),
                              Flexible(
                                child: Text(
                                  "Completed: $compInt%",
                                  style: AppTextStyle.style(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff121212)),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(
                                width: 20.w,
                              ),
                              Container(
                                height: 8.h,
                                width: 15.w,
                                decoration: BoxDecoration(
                                    color: Color(0xffE3E3E4),
                                    borderRadius: BorderRadius.circular(16.r)),
                              ),
                              SizedBox(
                                width: 6.w,
                              ),
                              Flexible(
                                child: Text(
                                  "Remaining: $remInt%",
                                  style: AppTextStyle.style(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff121212)),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 14.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Payment Amount",
                        style: AppTextStyle.style(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                      Text(
                        "£$paymentAmount",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Next Payment Due",
                        style: AppTextStyle.style(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                      Text(
                        "$nextPayment",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ));
  }
}

class _ChartData {
  final String label;
  final double value;
  final Color color;

  _ChartData(this.label, this.value, this.color);
}
