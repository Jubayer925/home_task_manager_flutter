import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';



class ValueWidget extends StatelessWidget {

  final String homeValue;
  final String mortgageBalance;
  final String paidEquity;

  const ValueWidget({
    super.key, required this.homeValue, required this.mortgageBalance, required this.paidEquity,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Container(
                constraints: BoxConstraints(minHeight: 140.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: SingleChildScrollView(
                    physics: NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                      SvgPicture.asset(AppImages.equitySvg1, height: 40.h, width: 40.w,),
                      SizedBox(height: 16.h,),
                      Text(
                        homeValue,
                        style: AppTextStyle.style(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff121212)),
                      ),
                      Text(
                        "Home Value",
                        style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                ),
                ),
              )),
              SizedBox(width: 12.w,),
              Expanded(child: Container(
                constraints: BoxConstraints(minHeight: 140.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: SingleChildScrollView(
                    physics: NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                      SvgPicture.asset(AppImages.equitySvg2, height: 40.h, width: 40.w,),
                      SizedBox(height: 16.h,),
                      Text(
                        mortgageBalance,
                        style: AppTextStyle.style(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff121212)),
                      ),
                      Text(
                        "Mortgage Balance",
                        style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                ),
                ),
              ))
            ],
          ),
          SizedBox(height: 12.h,),
          Row(
            children: [
              Expanded(child: Container(
                constraints: BoxConstraints(minHeight: 140.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: SingleChildScrollView(
                    physics: NeverScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                      SvgPicture.asset(AppImages.equitySvg3, height: 40.h, width: 40.w,),
                      SizedBox(height: 16.h,),
                      Text(
                        paidEquity,
                        style: AppTextStyle.style(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff121212)),
                      ),
                      Text(
                        "Paid Equity",
                        style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                ),
                ),
              )),
              SizedBox(width: 12.w,),
              Expanded(child: SizedBox())
            ],
          ),

        ],
      ),
    );
  }
}

