
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';


class TestOverviewWidget extends StatelessWidget {
  final String overviewName;
  final dynamic houseCleanlinessScore;
  final String label;
  final String leastCleanRoom;
  final double leastRoomPercent;
  final VoidCallback? onRemove;

  const TestOverviewWidget({
    super.key,
    required this.overviewName,
    required this.houseCleanlinessScore,
    required this.label,
    required this.leastCleanRoom,
    required this.leastRoomPercent,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final double score = double.tryParse(houseCleanlinessScore.toString()) ?? 0;
    final double percent = (score / 10).clamp(0.0, 1.0);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: const Color(0xff6C8E3D), width: 1.5),
      ),
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// ================= HEADER =================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "House\nCleanliness",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),

                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 14.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Text(
                      "Chore Board",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ),
                ],
              ),

              /// MINUS BUTTON
              GestureDetector(
                onTap: onRemove,
                child: Container(
                  height: 44.w,
                  width: 44.w,
                  decoration: const BoxDecoration(
                    color: Color(0xff6C8E3D),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.remove,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          /// ================= INNER CARD =================
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 18.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              children: [

                Text(
                  overviewName,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 14.h),

                CircularPercentIndicator(
                  radius: 45.0,
                  lineWidth: 12,
                  percent: percent,
                  center: Text(
                    score.toStringAsFixed(0),
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  linearGradient: const LinearGradient(
                    colors: [
                      Color(0xFFBF816C),
                      Color(0xFF9DBF6C),
                    ],
                  ),
                  backgroundColor: Colors.grey.shade300,
                  circularStrokeCap: CircularStrokeCap.round,
                ),

                SizedBox(height: 14.h),

                Text(
                  label[0].toUpperCase() + label.substring(1),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}