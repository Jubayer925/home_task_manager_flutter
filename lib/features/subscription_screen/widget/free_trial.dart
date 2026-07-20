import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import 'monthly.dart';

class FreeTrialCard extends StatelessWidget {
  final VoidCallback onFreeTrialTap;
  const FreeTrialCard({
    super.key, required this.onFreeTrialTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onFreeTrialTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20), child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child:  Image.asset(AppImages.subscriptionLogo1, height: 90.h, width: 90.w,),
                ),
                Expanded(
                  flex: 4, child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xff121212),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          "Free Trial",
                          style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.whiteColor),
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h,),
                    Text(
                      "Free 14 Day Trial",
                      style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 5.h,),
                    Text(
                      "Try all features risk-free for two weeks",
                      style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w300,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 16.h,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Free",
                          style: AppTextStyle.style(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(width: 8.w,),
                        Text(
                          "for 14 days",
                          style: AppTextStyle.style(
                              fontSize: 12 .sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                      ],
                    ),

                  ],

                ))
              ],
            ),

            SizedBox(height: 14.h,),
            Container(height: 1, width: double.infinity, color: Color(0xffebebeb),),
            SizedBox(height: 18.h,),

            Text(
              "WHAT'S INCLUDED",
              style: AppTextStyle.style(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w300,
                  color: Color(0xff121212)),
            ),

            SizedBox(height: 12.h,),

            SameLine(
              title: "One household account",
            ),
            SameLine(
              title: "Family Flow",
            ),
            SameLine(
              title: "ChoreBoard",
            ),
            SameLine(
              title: "HomeScope",
            ),
            SameLine(
              title: "WattSave",
            ),
            SameLine(
              title: "The Vault",
            ),

            SameLine(
              title: "Equity Insight",
            ),
            SizedBox(height: 6.h,),
            Container(
              height: 36.h,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(width: 1, color: Color(0xffbf816c))
              ),
              child: Center(
                child: Text(
                  "Start Free Trial",
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: Color(0xffBF816C)),
                ),
              ),
            ),




          ],
        ),),
      ),
    );
  }
}