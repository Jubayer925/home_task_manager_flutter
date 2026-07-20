import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../util/text_style/app_text_style.dart';
import '../widget/progress_bar.dart';



class BudgetTracker extends StatelessWidget {
  final dynamic goal;
  final dynamic spend;
  final dynamic remaining;
  const BudgetTracker({
    super.key,required this.goal,required this.spend,required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
          border: Border.all(width: 1,color: const Color(0xffe3dfdc))
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            width: double.infinity,
            decoration: const BoxDecoration(
                color: Color(0xffe9e5e2)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "£$goal",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(height: 6.h,),
                    Text(
                      "Budget Goal",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),

                  ],
                )),
                Container(height: 40.h, width: 1, color: const Color(0xffe3dfdc),),
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "£$spend",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(height: 6.h,),
                    Text(
                      "Current Spend",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),

                  ],
                )),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Remaining",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),
                    Text(
                      "£$remaining",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff121212),
                      ),
                    ),

                  ],
                ),
                SizedBox(height: 10.h,),

                HomeProgressBar(
                  completeValue: spend ?? 0,
                  mainValue: (spend ?? 0) + (remaining ?? 0),
                  backgroundColor: const Color(0xfff0f0f0),
                  progressColors: const [
                    Color(0xffBF816C),
                    Color(0xffBF816C),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}