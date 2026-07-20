import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';

class MonthsTarget extends StatelessWidget {

  final String status;
  final String nextTarget;
  final String statusColor;
  final String label;
  final VoidCallback onPenTap;
  const MonthsTarget({
    super.key, required this.status, required this.nextTarget, required this.statusColor, required this.label, required this.onPenTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: statusColor.toLowerCase() == 'red'
            ? [const Color(0xFFE53935), const Color(0xFFD32F2F)]
            : [const Color(0xFF1FBD54), const Color(0xFF12B175)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(padding: EdgeInsets.symmetric(horizontal: 15, vertical: 18), child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "$status",
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
              SvgPicture.asset(AppImages.badge, height: 32.h, width: 32.w,)
            ],
          ),
          SizedBox(height: 13.h,),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: statusColor.toLowerCase() == 'red'
                  ? [const Color(0xFFEF5350), const Color(0xFFE53935)]
                  : [const Color(0xFF47c874), const Color(0xFF3ec08c)],
              ),
              border: Border.all(width: 1, color: Colors.white10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12), child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),
                    ),
                    SizedBox(height: 5.h,),
                    Text(
                      "$nextTarget",
                      style: AppTextStyle.style(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: onPenTap,
                    child: SvgPicture.asset(AppImages.whitePen, height: 20.h, width: 20.w,))
              ],
            ),),
          )
        ],
      ),),
    );
  }
}

