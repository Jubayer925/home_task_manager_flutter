

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnergyUsageShimmerWidget extends StatelessWidget {
  const EnergyUsageShimmerWidget({super.key});

  Widget _box({double h = 12, double w = double.infinity}) {
    return Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.grey.shade300,
            Colors.grey.shade400,
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.grey.shade300,
              Colors.grey.shade400,
            ],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [

            /// header
            Padding(
              padding: const EdgeInsets.only(
                  top: 15, left: 15, right: 15),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  _box(h: 16, w: 160),
                  _box(h: 32, w: 34),
                ],
              ),
            ),

            SizedBox(height: 12.h),
            Container(height: 1, color: Color(0xffE5E5E5)),

            /// chart area shimmer (same visual height)
            SizedBox(height: 150.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: _box(h: 100.h),
            ),


          ],
        ),
      ),
    );
  }
}
