import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class TimeLineCard extends StatelessWidget {
  final dynamic startDate;
  final dynamic endDate;
  final dynamic completedValue;
  final dynamic mainValue;

  const TimeLineCard({
    super.key,required this.startDate,required this.endDate,required this.completedValue,required this.mainValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.all(Radius.circular(12.r))
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Timeline", style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff121212)
            ),),
            SizedBox(height: 15.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Start: $startDate", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff121212)
                ),),
                Text("End: $endDate", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff121212)
                ),),
              ],
            ),
            SizedBox(height: 10 .h,),
            HomeProgressBar(
              completeValue: completedValue,
              mainValue: mainValue,
              backgroundColor: Color(0xfff0f0f0),
              progressColors: [
                Color(0xffBF816C),
                Color(0xffBF816C),
              ],
            )

          ],
        ),
      ),
    );
  }
}