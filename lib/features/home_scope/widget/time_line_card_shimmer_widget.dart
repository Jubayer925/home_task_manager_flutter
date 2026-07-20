

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class TimeLineCardShimmer extends StatelessWidget {
  const TimeLineCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: const EdgeInsets.all(14),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 14.h,
              width: 80.w,
              color: Colors.white,
            ),
            SizedBox(height: 15.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 12.h,
                  width: 120.w,
                  color: Colors.white,
                ),
                Container(
                  height: 12.h,
                  width: 120.w,
                  color: Colors.white,
                ),
              ],
            ),

            SizedBox(height: 15.h),

            Container(
              height: 10.h,
              width: double.infinity,
              color: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}