import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import '../../../equity_insight/controller/add_mortgage_controller.dart';
import 'package:intl/intl.dart';

class MortgageCustomizeDashboardWidget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  // The following fields remain for backward compatibility but are dynamically overridden
  final int paymentLeft;
  final String timeLeft;
  final int completed;
  final int remaining;
  final String paymentAmount;
  final String nextPayment;

  const MortgageCustomizeDashboardWidget({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.paymentLeft = 0,
    this.timeLeft = "",
    this.completed = 0,
    this.remaining = 0,
    this.paymentAmount = "",
    this.nextPayment = "",
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddMortgageController>();

    return Obx(() {
      final isLoading = controller.isLoadingData.value;
      var apiData = controller.mortgageDataModel?.data;
      var mc = apiData?.mortgageCountdown;

      final bool isEmptyStr = mc == null;

      if (!isLoading && isEmptyStr) {
        if (showAction) {
          // CUSTOMIZE VIEW EMPTY STATE
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: const Color(0xffF2EFED),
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
                      "Mortgage Countdown",
                      style: AppTextStyle.style(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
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
                if (showChip) ...[
                  SizedBox(height: 6.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: const Color(0xffEFEFEF),
                      border: Border.all(color: const Color(0xffD0D0D0)),
                    ),
                    child: Text("Dashboard", style: AppTextStyle.style(fontSize: 10.sp)),
                  ),
                ],
                SizedBox(height: 12.h),
                EmptyDashboardCard(
                  buttonText: 'Add Mortgage',
                  onTap: onAction,
                  showAction: true,
                  isCompact: false,
                  isWithinContainer: true,
                ),
              ],
            ),
          );
        } else {
          // DASHBOARD VIEW EMPTY STATE
          return EmptyDashboardCard(
            title: 'Add a mortgage to manage your equity',
            buttonText: 'Add Mortgage',
            onTap: onAction,
            isWithinContainer: false,
          );
        }
      }

      // Preparation for _innerWidget
      final double progressPercent = isLoading ? 0.0 : (mc?.progressPercentage?.toDouble() ?? 0.0);
      final double remainingPercent = isLoading ? 100.0 : (100.0 - progressPercent);
      
      final dispPaymentLeft = isLoading ? 0 : (mc?.paymentsLeft?.toInt() ?? 0);
      final dispTimeLeft = isLoading 
          ? "..." 
          : (mc?.timeRemainingLabel ?? "N/A");
          
      final NumberFormat numberFormatDecimal = NumberFormat('#,##0.00');
      String formatAmount(dynamic amount) {
        if (amount == null) return "0.00";
        try {
          return numberFormatDecimal.format(double.parse(amount.toString()));
        } catch (_) {
          return amount.toString();
        }
      }
      
      String formatDate(String? dateStr) {
        if (dateStr == null || dateStr.isEmpty) return "N/A";
        try {
          final DateTime date = DateTime.parse(dateStr);
          return DateFormat('MMM d, yyyy').format(date);
        } catch (_) {
          return dateStr;
        }
      }

      final dispPaymentAmount = isLoading ? "..." : formatAmount(mc?.monthlyPayment);
      final dispNextPayment = isLoading ? "..." : formatDate(mc?.nextDueDate);

      if (!showAction) {
        // DASHBOARD VIEW
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Mortgage Countdown",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4A4A4A),
                ),
              ),
              SizedBox(height: 10.h),
              if (isLoading)
                _shimmerCard()
              else
                _innerWidget(
                  dispPaymentLeft,
                  dispTimeLeft,
                  progressPercent.round(),
                  remainingPercent.round(),
                  dispPaymentAmount,
                  dispNextPayment,
                ),
            ],
          ),
        );
      }

      // CUSTOMIZE VIEW
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: const Color(0xffF2EFED),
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
                  "Mortgage Countdown",
                  style: AppTextStyle.style(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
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
            if (showChip) ...[
              SizedBox(height: 6.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xffEFEFEF),
                  border: Border.all(color: const Color(0xffD0D0D0)),
                ),
                child: Text("Dashboard", style: AppTextStyle.style(fontSize: 10.sp)),
              ),
            ],
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: isLoading
                  ? _shimmerCard()
                  : _innerWidget(
                      dispPaymentLeft,
                      dispTimeLeft,
                      progressPercent.round(),
                      remainingPercent.round(),
                      dispPaymentAmount,
                      dispNextPayment,
                    ),
            ),
          ],
        ),
      );
    });
  }

  Widget _shimmerCard() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        height: 160.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
    );
  }

  Widget _innerWidget(
    int dynPaymentLeft,
    String dynTimeLeft,
    int dynCompleted,
    int dynRemaining,
    String dynPaymentAmount,
    String dynNextPayment,
  ) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              height: 70.h,
              width: 70.w,
              child: SfCircularChart(
                margin: EdgeInsets.zero,
                series: [
                  PieSeries<_ChartData, String>(
                    dataSource: [
                      _ChartData('Remaining', dynRemaining.toDouble(), const Color(0xffD9D9D9)),
                      _ChartData('Completed', dynCompleted.toDouble(), const Color(0xff2E8B1A)),
                    ],
                    xValueMapper: (d, _) => d.label,
                    yValueMapper: (d, _) => d.value,
                    pointColorMapper: (d, _) => d.color,
                    radius: '100%',
                  ),
                ],
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$dynPaymentLeft Payments Left",
                    style: AppTextStyle.style(fontSize: 16.sp, fontWeight: FontWeight.w700),
                  ),
                  Text(
                          "Time Remaining: $dynTimeLeft",
                    style: AppTextStyle.style(fontSize: 12.sp, color: Colors.grey),
                  ),
                ],
              ),
            )
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            _legend(const Color(0xff2E8B1A), "Completed: $dynCompleted%"),
            SizedBox(width: 16.w),
            _legend(const Color(0xffD9D9D9), "Remaining: $dynRemaining%"),
          ],
        ),
        SizedBox(height: 12.h),
        const Divider(height: 1),
        SizedBox(height: 12.h),
        _infoRow("Payment Amount", "£$dynPaymentAmount"),
        SizedBox(height: 8.h),
        _infoRow("Next Payment Due", dynNextPayment),
      ],
    );
  }

  Widget _legend(Color color, String text) {
    return Row(
      children: [
        Container(
          height: 10.h,
          width: 18.w,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        SizedBox(width: 6.w),
        Text(text,
            style: AppTextStyle.style(
                fontSize: 13.sp, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _infoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: AppTextStyle.style(
                fontSize: 14.sp, fontWeight: FontWeight.w400)),
        Text(value,
            style: AppTextStyle.style(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff121212))),
      ],
    );
  }
}

class _ChartData {
  final String label;
  final double value;
  final Color color;

  _ChartData(this.label, this.value, this.color);
}
