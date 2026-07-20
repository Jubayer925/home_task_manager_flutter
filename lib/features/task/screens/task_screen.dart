

import 'package:alexavierhar_flutter/common/widgets/cuatom_app_bar.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class TaskScreen  extends StatelessWidget {
  static const String routeName ='/task_screen';
  const TaskScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: AppColors.backGroundColor,
      appBar: CustomAppBar(
          title: 'Tasks',action: Image.asset(AppImages.taskIcn),
      ),
      
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Overview',style: AppTextStyle.title18(),),
            SizedBox(height: 16.h,),
            Container(
              height: 113.h,
              width: 140.w,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.all(Radius.circular(12.r))
              ),
              child: Column(
                children: [
                  CircularPercentIndicator(
                    radius: 45.0,
                    lineWidth: 4.0,
                    percent: 0.60,
                    center: Text("60%"),
                    progressColor: Colors.yellow,
                  ),

                ],
              ),
            )



          ],
        ),
      ),
      
      
      
    );
  }
}
