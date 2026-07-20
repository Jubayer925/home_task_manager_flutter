import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class DashboardContainer extends StatelessWidget {
  final Widget child;
  final String title;
  final String chip;
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const DashboardContainer({
    super.key,
    required this.child,
    required this.title,
    required this.chip,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!showAction) {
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
            SizedBox(height: 10.h),
            Expanded(child: child),
          ],
        ),
      );
    }

    // CUSTOMIZE VIEW: Bordered container
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: const Color(0xff6C8E3D), width: 1),
      ),
      padding: EdgeInsets.all(10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (showChip) SizedBox(height: 4.h),
                    if (showChip)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xffEFEFEF),
                          border: Border.all(color: const Color(0xffD0D0D0)),
                        ),
                        child: Text(
                          chip,
                          style: AppTextStyle.style(fontSize: 10.sp),
                        ),
                      ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onAction,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xff6C8E3D),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    isAdded ? Icons.remove : Icons.add,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: child,
            ),
          )
        ],
      ),
    );
  }
}

class HouseCleanlinessContainer extends StatelessWidget {
  final num score;
  final String status;
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const HouseCleanlinessContainer({
    super.key,
    required this.score,
    required this.status,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {


    Color getCircularProgressColor(dynamic score) {
      if (score <= 3) {
        return const Color(0xffD64545);
      } else if (score > 3 && score <= 7) {
        return const Color(0xffDB6E00);
      } else {
        return const Color(0xff6F913D);
      }
    }
    
    
    double percent = score / 10;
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
              "Cleanliness Score",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff4A4A4A),
              ),
            ),
            const Spacer(),
            Center(
              child: CircularPercentIndicator(
                radius: 35.w,
                lineWidth: 10,
                percent: percent.clamp(0, 1),
                animation: true,
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: Colors.grey.shade200,
                progressColor: getCircularProgressColor(score),
                // linearGradient: const LinearGradient(
                //   colors: [Color(0xff8FA35A), Color(0xffB07B57)],
                // ),
                center: Text(
                  score.toString(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const Spacer(),
            Center(
              child: Text(
                status,
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // CUSTOMIZE VIEW
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: const Color(0xff6C8E3D), width: 1),
      ),
      padding: EdgeInsets.all(10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "House\nCleanliness",
                      style: AppTextStyle.style(
                          fontSize: 14.sp, fontWeight: FontWeight.w600),
                    ),
                    if (showChip) SizedBox(height: 4.h),
                    if (showChip)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xffEFEFEF),
                          border: Border.all(color: const Color(0xffD0D0D0)),
                        ),
                        child: Text("Chore Board",
                            style: AppTextStyle.style(fontSize: 10.sp)),
                      ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onAction,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xff6C8E3D),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    isAdded ? Icons.remove : Icons.add,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Cleanliness Score",
                    style: AppTextStyle.style(
                        fontSize: 12.sp, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8.h),
                  CircularPercentIndicator(
                    radius: 30.w,
                    lineWidth: 8,
                    percent: percent.clamp(0, 1),
                    circularStrokeCap: CircularStrokeCap.round,
                    backgroundColor: Colors.grey.shade200,
                    linearGradient: const LinearGradient(
                      colors: [Color(0xff8FA35A), Color(0xffB07B57)],
                    ),
                    center: Text(
                      score.toString(),
                      style: TextStyle(
                          fontSize: 16.sp, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    status,
                    style: AppTextStyle.style(
                        fontSize: 12.sp, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
