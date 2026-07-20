import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class OverviewWidget extends StatelessWidget {
  final String overviewName;
  final dynamic houseCleanlinessScore;
  final String label;
  final String leastCleanRoom;
  final double leastRoomPercent;

  const OverviewWidget({
    super.key,
    required this.overviewName,
    required this.houseCleanlinessScore,
    required this.label,
    required this.leastCleanRoom,
    required this.leastRoomPercent,
  });

  @override
  Widget build(BuildContext context) {
    final double score = double.tryParse(houseCleanlinessScore.toString()) ?? 0;
    final double percent = (score / 10).clamp(0.0, 1.0);
    final double leastScore = leastRoomPercent * 10;
    
    String formatScore(double val) {
      return val.truncateToDouble() == val ? val.toStringAsFixed(0) : val.toStringAsFixed(1);
    }


    Color getCircularProgressColor(dynamic score) {
      if (score <= 3) {
        return const Color(0xffD64545);
      } else if (score > 3 && score <= 7) {
        return const Color(0xffDB6E00);
      } else {
        return const Color(0xff6F913D);
      }
    }



    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            height: 197.h,
            decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.all(Radius.circular(12.r))),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    overviewName,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212)),
                  ),
                  CircularPercentIndicator(
                    radius: 35.0.r,
                    lineWidth: 10.w,
                    percent: percent,
                    center: Text(
                      formatScore(score),
                      style: TextStyle(
                          fontSize: 18.sp, fontWeight: FontWeight.bold),
                    ),

                    progressColor: getCircularProgressColor(score),
                    // linearGradient: const LinearGradient(
                    //   colors: [
                    //     Color(0xFFBF816C),
                    //     Color(0xFF9DBF6C),
                    //   ],
                    //   begin: Alignment.topLeft,
                    //   end: Alignment.bottomRight,
                    // ),
                    backgroundColor: Colors.grey.shade300,
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                  Text(
                    label.isNotEmpty
                        ? label[0].toUpperCase() + label.substring(1)
                        : "",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212)),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            height: 197.h,
            decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.all(Radius.circular(12.r))),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Least Clean\nRoom",
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212)),
                  ),
                  CircularPercentIndicator(
                    radius: 35.0.r,
                    lineWidth: 10.w,
                    percent: leastRoomPercent,
                    center: Text(
                      formatScore(leastScore),
                      style: TextStyle(
                          fontSize: 16.sp, fontWeight: FontWeight.bold),
                    ),

                    progressColor: getCircularProgressColor(leastScore),

                    // linearGradient: const LinearGradient(
                    //   colors: [
                    //     Color(0xFFBF816C),
                    //     Color(0xFF9DBF6C),
                    //   ],
                    //   begin: Alignment.topLeft,
                    //   end: Alignment.bottomRight,
                    // ),
                    backgroundColor: Colors.grey.shade300,
                    circularStrokeCap: CircularStrokeCap.round,
                  ),
                  Text(
                    leastCleanRoom,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}









// class OverviewWidget extends StatelessWidget {
//   final String overviewName;
//   final dynamic houseCleanlinessScore;
//   const OverviewWidget({
//     super.key, required this.overviewName, required this.houseCleanlinessScore
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: Container(
//             height: 197.h,
//             decoration: BoxDecoration(
//                 color: AppColors.whiteColor,
//                 borderRadius: BorderRadius.all(Radius.circular(12.r))
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Text(overviewName,
//                     textAlign: TextAlign.center,
//                     style: AppTextStyle.style(
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xff121212)
//                   ),),
//                   CircularPercentIndicator(
//                     radius: 40.0,
//                     lineWidth: 12,
//                     percent: 0.60,
//                     center: Text((houseCleanlinessScore),
//                       style: TextStyle( fontSize: 24,fontWeight: FontWeight.bold),
//                     ),
//                     linearGradient: const LinearGradient(
//                       colors: [
//                         Color(0xFFBF816C), // Yellow
//                         Color(0xFF9DBF6C), // Orange
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     backgroundColor: Colors.grey.shade300,
//                     circularStrokeCap: CircularStrokeCap.round,
//                   ),
//                   Text("Excellent!", style: AppTextStyle.style(
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xff121212)
//                   ),),
//
//                 ],
//               ),
//             ),
//           ),
//         ),
//         SizedBox(width: 12.w,),
//         Expanded(
//           child: Container(
//             height: 197.h,
//             decoration: BoxDecoration(
//                 color: AppColors.whiteColor,
//                 borderRadius: BorderRadius.all(Radius.circular(12.r))
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Text("Least Clean Room",
//                     textAlign: TextAlign.center,
//                     style: AppTextStyle.style(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xff121212)
//                     ),),
//                   CircularPercentIndicator(
//                     radius: 40.0,
//                     lineWidth: 12,
//                     percent: 0.10,
//                     center: Text(
//                       "1",
//                       style: TextStyle( fontSize: 24,fontWeight: FontWeight.bold),
//                     ),
//                     linearGradient: const LinearGradient(
//                       colors: [
//                         Color(0xFFBF816C), // Yellow
//                         Color(0xFF9DBF6C), // Orange
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     backgroundColor: Colors.grey.shade300,
//                     circularStrokeCap: CircularStrokeCap.round,
//                   ),
//                   Text("Kitchen", style: AppTextStyle.style(
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xff121212)
//                   ),),
//
//                 ],
//               ),
//             ),
//           ),
//         ),
//
//       ],
//     );
//   }
// }

