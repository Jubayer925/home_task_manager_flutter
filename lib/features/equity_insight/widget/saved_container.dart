import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';


class SavedContainer extends StatelessWidget {
  final dynamic totalSavings;
  final dynamic time;
  final dynamic notification;
  const SavedContainer({
    super.key,required this.totalSavings,required this.time, required this.notification
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 18),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                notification,
                // "Impact of £100 overpayment over 25 years and 4 months",
                style: AppTextStyle.style(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff121212)),
              ),
            ),
            SizedBox(height: 20.h,),
            Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xfff4f0ed),

            ),
            Row(
              children: [
                Expanded(child: Column(
                  children: [
                    SvgPicture.asset(AppImages.interestSave, height: 40.h, width: 40.w,),
                    SizedBox(height: 16.h,),
                    Text(
                      "Interest Saved",
                      style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 12.h,),
                    Text(
                      "£ $totalSavings",
                      style: AppTextStyle.style(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          color: Color(0xff6F913D)),
                    ),
                    SizedBox(height: 5.h,),
                    Text(
                      "Total Savings",
                      style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                  ],
                )),
                Container(height: 171.h,width: 1,color: Color(0xfff4f0ed),),
                Expanded(child: Column(
                  children: [
                    SvgPicture.asset(AppImages.timeSaved, height: 40.h, width: 40.w,),
                    SizedBox(height: 16.h,),
                    Text(
                      "Time Saved",
                      style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 12.h,),
                    Text(
                      "$time ",
                      style: AppTextStyle.style(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          color: Color(0xff6F913D)),
                    ),
                    SizedBox(height: 5.h,),
                    Text(
                      "Early Payoff",
                      style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                  ],
                )),
              ],
            )
          ],
        ),
      ),
    );
  }
}
