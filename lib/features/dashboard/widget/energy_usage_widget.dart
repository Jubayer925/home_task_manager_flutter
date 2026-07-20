import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

class EnergyUsageWidget extends StatelessWidget {
  const EnergyUsageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112.h,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.all(Radius.circular(12.r))),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Energy Usage",
              style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff121212)),
            ),
            Text(
              "15% Reduction",
              style: AppTextStyle.style(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff121212)),
            ),
            Row(
              children: [
                Text(
                  "Current Usage:",
                  style: AppTextStyle.style(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff121212)),
                ),
                Text(
                  "300 kWh",
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff121212)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
