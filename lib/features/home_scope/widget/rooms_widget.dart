import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../util/app_images/app_images.dart';

class RoomsWidget extends StatelessWidget {
  final String roomName;
  final String taskCondition;
  final dynamic taskLength;
  final dynamic taskPercentage;
  final dynamic progressBarValue;
  final VoidCallback editButtonTap;

const RoomsWidget({
  super.key,required this.roomName,
  required this.taskCondition, required this.taskLength,
  required this.taskPercentage,required this.progressBarValue,
  required this.editButtonTap
});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.all(Radius.circular(12.r))
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(roomName, style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff121212)
                ),),


                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(111),
                        color: statusBgColor(taskCondition),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        child: Text(
                          taskCondition,
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: statusTextColor(taskCondition),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5.w,),
                    GestureDetector(
                        onTap: editButtonTap,
                        child: SvgPicture.asset(AppImages.bigPenIcon, height: 24.h, width: 24.w,)
                    ),

                  ],
                )



              ],
            ),
            Text("$taskLength Tasks", style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff121212)
            ),),
            SizedBox(height: 15.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Room Cleanliness:", style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff121212)
                ),),

                // Text(taskPercentage, style: AppTextStyle.style(
                //     fontSize: 12.sp,
                //     fontWeight: FontWeight.w400,
                //     color: Color(0xff121212)
                // ),),
              ],
            ),
            SizedBox(height: 9 .h,),
            HomeProgressBar(completeValue: progressBarValue, mainValue: 100)

          ],
        ),
      ),
    );
  }
}



Color statusBgColor(String status) {
  switch (normalizeStatus(status)) {
    case 'needs work':
      return const Color(0xffF1574C).withValues(alpha: 0.10);

    case 'spotless':
      return const Color(0xff6F913D).withValues(alpha: 0.10);


    default:
      return const Color(0xffDB6E00).withValues(alpha: 0.10);
  }
}

Color statusTextColor(String status) {
  switch (normalizeStatus(status)) {
    case 'needs work':
    return const Color(0xffF1574C);

    case 'spotless':
      return const Color(0xff6F913D);

    default:
      return const Color(0xffDB6E00);
  }
}
String normalizeStatus(String status) {
  return status.trim().toLowerCase();
}
