import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../wattsave/controller/watt_save_controller.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart'; // To get EmptyDashboardCard

class CustomizeDashboardMonthlyEnergyTarget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;
  final VoidCallback? onEdit;

  final String title;
  final String chip;

  // The following fields remain for backward compatibility but are dynamically overridden
  final String statusText;
  final String targetKwh;
  final String price;

  const CustomizeDashboardMonthlyEnergyTarget({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
    this.onEdit,
    required this.title,
    required this.chip,
    this.statusText = "",
    this.targetKwh = "",
    this.price = "",
  });

  @override
  Widget build(BuildContext context) {
    // Inject WattSaveController
    final wattSaveController = Get.find<WattSaveController>();

    return Obx(() {
      final isLoading = wattSaveController.isLoadingNextMonthGraphData.value;
      final target = wattSaveController.nextMonthEnergyTargetModel.value?.nextMonthTarget;
      final message = wattSaveController.nextMonthEnergyTargetModel.value?.message?.toString();

      final isEmptyStr = target == null;

      if (!isLoading && isEmptyStr) {
        if (showAction) {
          // CUSTOMIZE VIEW EMPTY STATE
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: const Color(0xffF4F4F4),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xff6C8E3D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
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
                if (showChip) ...[
                  SizedBox(height: 6.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: const Color(0xffEFEFEF),
                      border: Border.all(color: const Color(0xffD0D0D0)),
                    ),
                    child: Text(
                      chip,
                      style: AppTextStyle.style(fontSize: 10.sp),
                    ),
                  ),
                ],
                SizedBox(height: 12.h),
                EmptyDashboardCard(
                  title: 'Set a target to manage your energy usage',
                  buttonText: 'Set Target',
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
            title: 'Set a target to manage your energy usage',
            buttonText: 'Set Target',
            onTap: onAction,
            isWithinContainer: false,
          );
        }
      }

      // Prepare UI values (either Loaded or Loading placeholder)
      final dispStatusText = isLoading ? "Loading..." : (message ?? 'N/A');
      final dispTargetKwh = isLoading
          ? "..."
          : "${target?.usage?.toStringAsFixed(1) ?? '0.0'} ${target?.unit ?? 'kWh'}";
      final dispPrice = isLoading
          ? "..."
          : "(${target?.currency ?? '£'}${target?.cost?.toStringAsFixed(2) ?? '0.00'})";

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
                title,
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4A4A4A),
                ),
              ),
              SizedBox(height: 12.h),
              if (isLoading)
                _shimmerCard()
              else
                _greenCard(dispStatusText, dispTargetKwh, dispPrice),
            ],
          ),
        );
      }

      // CUSTOMIZE VIEW
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: const Color(0xffF4F4F4),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xff6C8E3D)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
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

            if (showChip) ...[
              SizedBox(height: 6.h),

              /// CHIP
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xffEFEFEF),
                  border: Border.all(color: const Color(0xffD0D0D0)),
                ),
                child: Text(
                  chip,
                  style: AppTextStyle.style(fontSize: 10.sp),
                ),
              ),
            ],

            SizedBox(height: 12.h),

            if (isLoading)
              _shimmerCard()
            else
              _greenCard(dispStatusText, dispTargetKwh, dispPrice),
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
        height: 120.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
        ),
      ),
    );
  }

  Widget _greenCard(String dynStatusText, String dynTargetKwh, String dynPrice) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1FBD54),
            Color(0xFF12B175),
          ],
        ),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// STATUS ROW
          Row(
            children: [
              SvgPicture.asset(
                AppImages.badge,
                height: 22.h,
                width: 22.w,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  dynStatusText,
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          /// NEXT TARGET
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF47C874),
                  Color(0xFF3EC08C),
                ],
              ),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Next Month's Target",
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "$dynTargetKwh ",
                            style: AppTextStyle.style(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          TextSpan(
                            text: dynPrice,
                            style: AppTextStyle.style(
                              fontSize: 13.sp,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: onEdit,
                      child: SvgPicture.asset(
                        AppImages.whitePen,
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
