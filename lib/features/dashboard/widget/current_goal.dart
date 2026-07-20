import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../home_scope/widget/progress_bar.dart';

class CurrentGoal extends StatelessWidget {

  const CurrentGoal({super.key,});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 443.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15, left: 15, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Current Goals',style: AppTextStyle.title18().copyWith(fontSize: 17.sp),),
                  SvgPicture.asset(AppImages.filterIcon, height: 32.h, width: 95.w,)
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Container(height: 1.h, width: double.infinity, color: Color(0xffBFAEA6),),
            SizedBox(height: 25.h),
            Expanded(
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 3,
                  itemBuilder: (context, index) {

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Color(0xfff7f7f7),
                            borderRadius: BorderRadius.all(Radius.circular(12.r))
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Bathroom Refurbishment", style: AppTextStyle.style(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff121212)
                              ),),
                              Text("New tiling and utilities", style: AppTextStyle.style(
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
                                  Text("50%", style: AppTextStyle.style(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff121212)
                                  ),),

                                ],
                              ),
                              SizedBox(height: 9 .h,),
                              HomeProgressBar(completeValue: 5, mainValue: 10,
                                backgroundColor: Color(0xffe9e9e9),
                                progressColors: [
                                  Color(0xffBF816C),
                                  Color(0xffBF816C),
                                ],
                              ),

                            ],
                          ),
                        ),
                      ),
                    );
                  } ,
                ),
              ),
            ),
          ],
        )
    );
  }
}
