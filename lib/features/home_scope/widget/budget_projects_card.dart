import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';


class BudgetProjectCard extends StatelessWidget {

  final VoidCallback onTap;
  final String projectTitle;
  final String projectStatus;
  final dynamic totalSpent;
  final dynamic totalBudget;
  final dynamic percentage;

  const BudgetProjectCard({
    super.key, required this.onTap,
    required this.projectTitle,required this.projectStatus,required this.totalSpent,
    required this.totalBudget,required this.percentage});

  @override
  Widget build(BuildContext context) {


    final formattedSpent = NumberFormat('#,###').format(totalSpent);
    final formattedBudget = NumberFormat('#,###').format(totalBudget);
    final double progressValue = (percentage is String)
        ? (double.tryParse(percentage.replaceAll('%', '')) ?? 0) / 100
        : (percentage / 100);

    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                  Text(projectTitle, style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff121212)
                  ),),

                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(111),
                        color: Color(0xfffeefee)
                    ),
                    child: Padding(padding: EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5
                    ), child: Text(projectStatus == "completed" ? "Completed": projectStatus == "in_progress" ? "In Progress":"Planning", style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xffF1574C)
                    ),),),


                  )
                ],
              ),
              SizedBox(height: 15.h,),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Budget", style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)
                        ),),
                        SizedBox(height: 6.h,),
                        Text("£${formattedSpent}/ £${formattedBudget}", style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff121212)
                        ),),
                      ],
                    ),
                  ),
                  SizedBox(width: 15.w,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Progress", style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)
                        ),),
                        SizedBox(height: 6.h,),
                        Text("${percentage.toString()}%", style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff121212)
                        )),

                      ],
                    ),
                  ),

                ],
              ),
              SizedBox(height: 9 .h,),

              HomeProgressBar(
                completeValue: progressValue,
                mainValue: 1,
                backgroundColor: Color(0xfff0f0f0),
                progressColors: [
                  Color(0xffBF816C),
                  Color(0xffBF816C),
                ],
              )


            ],
          ),
        ),
      ),
    );
  }
}