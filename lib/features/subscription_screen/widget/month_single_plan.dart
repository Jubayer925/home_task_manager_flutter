import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import 'monthly.dart';

class MonthSinglePlan extends StatelessWidget {
  final VoidCallback onSingleMonthTap;
  final String price;
  final String trialPeriod;
  const MonthSinglePlan({
    super.key, 
    required this.onSingleMonthTap,
    required this.price,
    required this.trialPeriod,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSingleMonthTap,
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
                  child:  Image.asset(AppImages.subscriptionLogo2, height: 90.h, width: 90.w,),
                ),
                Expanded(
                    flex: 4, child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0Xff4A96FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          "MOST POPULAR",
                          style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.whiteColor
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h,),
                    Text(
                      "Single Plan",
                      style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 5.h,),
                    Text(
                      "Perfect for individuals and couples",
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
                          price,
                          style: AppTextStyle.style(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(width: 8.w,),
                        Text(
                          "/month",
                          style: AppTextStyle.style(
                              fontSize: 12 .sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),


                      ],
                    ),
                    if (trialPeriod.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 2.h),
                        child: Container(
                          decoration: BoxDecoration(
                              color: Color(0XffBF816C),
                              borderRadius: BorderRadius.all(Radius.circular(12.r))
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4.0,bottom: 4,left: 6,right: 6),
                            child: Text(trialPeriod,style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w300,
                                color: AppColors.whiteColor)),
                          ),
                        ),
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
            SizedBox(height: 14.h,),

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
                  "Get Started",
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