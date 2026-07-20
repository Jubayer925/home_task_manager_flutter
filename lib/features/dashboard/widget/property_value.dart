import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../util/app_colors/app_colors.dart';

class PropertyValue extends StatelessWidget {

  final dynamic value;
  final dynamic equilty;
  final dynamic compare;

  const PropertyValue({
    super.key,required this.value,required this.equilty,required this.compare,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.all(Radius.circular(16.r))
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Property Value", style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff121212)
            ),),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Text("$value", style: AppTextStyle.style(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff121212)
                ),),
                Text(" Est. Value", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff121212)
                ),),
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Text("Equity:", style: AppTextStyle.style(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff121212)
                ),),
                Text("$equilty", style: AppTextStyle.style(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff121212)
                ),),
              ],
            ),
            SizedBox(height: 10.h,),
            Row(
              children: [
                SvgPicture.asset(AppImages.greenArrow, height: 14.h, width: 14.w),
                SizedBox(width: 4.w,),
                Text("$compare", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff5F646D)
                ),),
              ],
            ),
          ],
        ),
      ),
    );
  }
}