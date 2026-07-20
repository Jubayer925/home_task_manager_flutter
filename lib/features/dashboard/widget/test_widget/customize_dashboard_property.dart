import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:alexavierhar_flutter/features/equity_insight/controller/add_mortgage_controller.dart';
import 'package:alexavierhar_flutter/features/equity_insight/screen/equity_insight_screen.dart';
import 'package:shimmer/shimmer.dart';
class CustomizeDashBoardProperty extends StatelessWidget {
  final dynamic value;
  final dynamic equity;
  final dynamic compare;
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const CustomizeDashBoardProperty({
    super.key,
    required this.value,
    required this.equity,
    required this.compare,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final AddMortgageController controller =
        Get.isRegistered<AddMortgageController>()
            ? Get.find<AddMortgageController>()
            : Get.put(AddMortgageController(
                dioClient: Get.find(), equityInsideRepo: Get.find()));

    return Obx(() {
      final isLoading = controller.isLoadingData.value;
      final apiData = controller.mortgageDataModel?.data;
      
      final NumberFormat numberFormat = NumberFormat('#,###');
      String formatAmount(dynamic amount, String defaultVal) {
        if (amount == null) return defaultVal;
        try {
          final double val = double.parse(amount.toString());
          return numberFormat.format(val);
        } catch (_) {
          return amount.toString();
        }
      }

      final String formattedValue = '£${formatAmount(apiData?.propertyValue, '0')}';
      final String formattedEquity = '£${formatAmount(apiData?.homeEquity, '0')}';
      final bool hasBalance = apiData?.mortgageBalance != null && apiData!.mortgageBalance.toString().isNotEmpty;

      Widget content;

      if (!showAction) {
        // DASHBOARD VIEW
        content = Container(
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
                "Property Value",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4A4A4A),
                ),
              ),
              SizedBox(height: 10.h),
              _innerCard(formattedValue, formattedEquity, isLoading),
            ],
          ),
        );
      } else {
        // CUSTOMIZE VIEW
        content = Container(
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
                    "Property Value",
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
                    "Dashboard",
                    style: AppTextStyle.style(fontSize: 10.sp),
                  ),
                ),
              SizedBox(height: 12.h),
              _innerCard(formattedValue, formattedEquity, isLoading),
            ],
          ),
        );
      }

      if (!showAction && hasBalance) {
        return GestureDetector(
          onTap: () {
            Get.toNamed(EquityInsightScreen.routeName);
          },
          child: content,
        );
      }
      return content;
    });
  }

  Widget _innerCard(String displayValue, String displayEquity, bool isLoading) {
    if (isLoading) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          width: double.infinity,
          height: 80.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
      );
    }
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: !showAction ? Border.all(color: const Color(0xffF0F0F0)) : null,
        boxShadow: showAction
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "$displayValue ",
                  style: AppTextStyle.style(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff121212),
                  ),
                ),
                TextSpan(
                  text: "Est. Value",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff121212),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4.h),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Equity: ",
                  style: AppTextStyle.style(
                    fontSize: 11.sp,
                    color: const Color(0xff5F646D),
                  ),
                ),
                TextSpan(
                  text: "$displayEquity",
                  style: AppTextStyle.style(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Icon(Icons.arrow_upward,
                  size: 14.sp, color: const Color(0xff6C8E3D)),
              SizedBox(width: 4.w),
              Text(
                compare,
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff6C8E3D),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
