import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../util/text_style/app_text_style.dart';
import '../controller/watt_save_controller.dart';



import 'dart:math';
import 'package:fl_chart/fl_chart.dart';

class _SparklineChart extends StatelessWidget {
  final List<double> values;
  final Color color;

  const _SparklineChart({required this.values, required this.color});

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) return SizedBox(width: 80.w, height: 60.h);

    double minY = values.reduce(min);
    double maxY = values.reduce(max);
    
    // Add dynamic padding (e.g. 20% of the range) to make the graph visually balanced
    double range = maxY - minY;
    if (range == 0) {
      range = 2.0; // Prevent 0 range
    }
    double yPadding = range * 0.2;
    
    minY -= yPadding;
    maxY += yPadding;

    final spots = List.generate(
      values.length,
      (index) => FlSpot(index.toDouble(), values[index]),
    );

    return SizedBox(
      width: 80.w,
      height: 60.h,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (values.length - 1).toDouble(),
          minY: minY,
          maxY: maxY,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              preventCurveOverShooting: true,
              curveSmoothness: 0.15, // Less aggressive curve for smoother peaks
              color: color,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    color.withValues(alpha: 0.3),
                    color.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          titlesData: const FlTitlesData(show: false),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          lineTouchData: const LineTouchData(enabled: false),
        ),
      ),
    );
  }
}

class UsageList extends StatefulWidget {
  const UsageList({super.key});

  @override
  State<UsageList> createState() => _UsageListState();
}

class _UsageListState extends State<UsageList> {
  final controller = Get.find<WattSaveController>();
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;
      if (maxScroll > 0) {
        final scrollPercent = (currentScroll / maxScroll).clamp(0.0, 1.0);
        controller.usageScrollProgress.value = 50.0 + (scrollPercent * 50.0);
      } else {
        controller.usageScrollProgress.value = 50.0;
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  ///  FIX 1: Currency Symbol Helper
  String getCurrencySymbol(String? unit) {
    switch (unit?.toUpperCase()) {
      case "GBP":
        return "£";
      case "USD":
        return "\$";
      case "EUR":
        return "€";
      default:
        return unit ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      width: double.infinity,
      child: Obx(() {

        /// ===== Loading Shimmer =====
        if (controller.isDashboardLoading.value) {
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(left: 20),
            itemCount: 2,
            itemBuilder: (_, __) => Padding(
              padding: EdgeInsets.only(right: 12),
              child: Container(
                width: 280.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: Colors.grey.shade300,
                ),
              ),
            ),
          );
        }

        ///  FIX 2: Correct Model Fields
        final dashboardModel = controller.wattSaveDashBordModel.value;
        final usageCard = dashboardModel?.data?.usageCard;
        final costCard = dashboardModel?.data?.costCard;

        return ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.only(left: 20),
          scrollDirection: Axis.horizontal,
          itemCount: 2,
          itemBuilder: (_, index) {

            final isUsage = index == 0;

            final title = isUsage
                ? "Last Month's Usage"
                : "Cost Impact";

            final value = isUsage
                ? (usageCard?.value ?? "N/A")
                : (costCard?.value ?? "N/A");

            final percent = isUsage
                ? (usageCard?.percentage ?? "N/A")
                : (costCard?.percentage ?? "N/A");

            final isUp = isUsage
                ? (usageCard?.isHigher ?? false)
                : (costCard?.isHigher ?? false);

            final comparisonMonth = isUsage 
                ? (usageCard?.comparisonMonth ?? "")
                : (costCard?.comparisonMonth ?? "");

            final trendValues = isUsage
                ? (usageCard?.sparklineTrend?.map((e) => double.tryParse(e.toString()) ?? 0.0).toList() ?? [])
                : (costCard?.sparklineTrend ?? []);


            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Container(
                height: 120.h,
                width: 280.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          /// Title
                          Text(
                            title,
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),

                          /// Value
                          Text(
                            value,
                            style: AppTextStyle.style(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xff121212),
                            ),
                          ),

                          /// Percent + Arrow
                          Row(
                            children: [
                              Icon(
                                isUp ? Icons.north_east : Icons.south_east,
                                size: 16.sp,
                                color: isUp ? Colors.red : Colors.green,
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: RichText(
                                    maxLines: 1,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "${isUp ? '+' : ''}$percent ${isUp ? 'higher' : 'lower'} ",
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: isUp ? Colors.red : Colors.green,
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'vs ',
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0Xff5F646D),
                                          ),
                                        ),
                                        TextSpan(
                                          text: comparisonMonth,
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0Xff5F646D),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      /// Graph
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _SparklineChart(
                            values: trendValues,
                            color: const Color(0xffBF816C), // A reddish brown color matching the screenshot
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}








