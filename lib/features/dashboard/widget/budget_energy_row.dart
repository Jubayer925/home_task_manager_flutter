import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';

class BudgetEnergyRow extends StatelessWidget {
  const BudgetEnergyRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            height: 112.h,
            decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.all(Radius.circular(12.r))
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Budget Overview", style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff121212)
                  ),),
                  Text("67% Spent", style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff121212)
                  ),),
                  Row(
                    children: [
                      Text("Budget: : ", style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)
                      ),),
                      Text("£800 / £1,200", style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)
                      ),),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w,),
        Expanded(
          child: Container(
            height: 112.h,
            decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.all(Radius.circular(12.r))
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Energy Usage", style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff121212)
                  ),),
                  Text("15% Reduction", style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff121212)
                  ),),
                  Row(
                    children: [
                      Text("Current Usage:", style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)
                      ),),
                      Text("300 kWh", style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)
                      ),),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
