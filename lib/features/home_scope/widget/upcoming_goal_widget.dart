import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class UpcomingGoalWidget extends StatelessWidget {
  const UpcomingGoalWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xffeae7e4),
          borderRadius: BorderRadius.all(Radius.circular(12.r))
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("Save for Vacation Fund", style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff121212)
                ),),
              ],
            ),
            Text("Goal is to set aside £800 over the next 6 months", style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff121212)
            ),),
            SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Progress", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff121212)
                ),),
                Text("84%", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff121212)
                ),),

              ],
            ),
            SizedBox(height: 9 .h,),
            HomeProgressBar(completeValue: 1, mainValue: 10,
              backgroundColor: Color(0xffdad7d4),
              progressColors: [
                Color(0xffBF816C),
                Color(0xffBF816C),
              ],
            ),

          ],
        ),
      ),
    );
  }
}