import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../the_vault/data/model/budget_response_model.dart';
import 'new_budget_goal_dialogue.dart';


class GoalsAndProgressWidget extends StatelessWidget {
  final Budget budget;

  const GoalsAndProgressWidget({
    super.key,
    required this.budget,
  });

  @override
  Widget build(BuildContext context) {

    final savings = budget.savings ?? 0;
    final target = budget.target ?? 0;

    final remaining = target - savings;
    double percent = target == 0 ? 0 : ((savings / target) * 100);
    if (percent > 100) {
      percent = 100;
    }

    String formatAmount(dynamic amount) {
      try {
        final double val = double.parse(amount.toString());
        if (val == val.toInt()) {
          return NumberFormat('#,###').format(val);
        } else {
          return NumberFormat('#,##0.00').format(val);
        }
      } catch (_) {
        return amount.toString();
      }
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffeae7e4),
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Goal
            // Text(
            //   "Save £${(budget.target ?? 0).toStringAsFixed(0)} for ${budget.goal ?? 'your goal'}",
            //   style: AppTextStyle.style(
            //     fontSize: 16.sp,
            //     fontWeight: FontWeight.w500,
            //     color: Color(0xff121212),
            //   ),
            // ),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Save £${formatAmount(budget.target ?? 0)} for ${budget.goal ?? 'your goal'}",
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff121212),
                    ),
                  ),
                ),

                /// ✏️ Edit Button
                GestureDetector(
                  onTap: () {
                    Get.dialog(
                      AddNewBudgetGoalDialogue(
                        isEdit: true,
                        budget: budget,
                      ),
                    );
                  },
                  child: Icon(
                    Icons.edit,
                    size: 20,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),

            /// Remaining
            Text(
              remaining < 0
                  ? "Goal Achieved (+£${formatAmount(remaining.abs())} extra saved)"
                  : remaining == 0
                      ? "Goal Achieved"
                      : "Remaining balance: £${formatAmount(remaining)}",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff121212),
              ),
            ),

            SizedBox(height: 20.h),

            /// Progress Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Progress"),
                Text("${percent.toStringAsFixed(0)}%"),
              ],
            ),

            SizedBox(height: 9.h),

            /// Progress Bar
            HomeProgressBar(
              completeValue: savings,
              mainValue: target,
              backgroundColor: Color(0xffdad7d4),
              progressColors: [
                Color(0xffBF816C),
                Color(0xffBF816C),
              ],
            ),

            SizedBox(height: 20.h),

            /// Date
            if (budget.targetDate != null)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xffd9d6d3),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                  child: Text(
                    "${budget.targetDate!.day} "
                        "${_getMonthName(budget.targetDate!.month)} "
                        "${budget.targetDate!.year}",
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];
    return months[month - 1];
  }
}



// class GoalsAndProgressWidget extends StatelessWidget {
//   const GoalsAndProgressWidget({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//           color: Color(0xffeae7e4),
//           borderRadius: BorderRadius.all(Radius.circular(12.r))
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(14),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Text("Save £500 for upcoming repairs.", style: AppTextStyle.style(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xff121212)
//                 ),),
//               ],
//             ),
//             Text("Remaining balance: £120.", style: AppTextStyle.style(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w400,
//                 color: Color(0xff121212)
//             ),),
//             SizedBox(height: 20.h,),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Progress", style: AppTextStyle.style(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: Color(0xff121212)
//                 ),),
//                 Text("84%", style: AppTextStyle.style(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: Color(0xff121212)
//                 ),),
//
//               ],
//             ),
//             SizedBox(height: 9 .h,),
//             HomeProgressBar(completeValue: 1, mainValue: 10,
//               backgroundColor: Color(0xffdad7d4),
//               progressColors: [
//                 Color(0xffBF816C),
//                 Color(0xffBF816C),
//               ],
//             ),
//             SizedBox(height: 30.h,),
//             Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 color: Color(0xffd9d6d3)
//               ),
//               child: Padding(padding: EdgeInsets.symmetric(horizontal: 15, vertical: 4), child:Text("04 Oct 2022%", style: AppTextStyle.style(
//                   fontSize: 12.sp,
//                   fontWeight: FontWeight.w400,
//                   color: Color(0xff121212)
//               ),), ),
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
// }