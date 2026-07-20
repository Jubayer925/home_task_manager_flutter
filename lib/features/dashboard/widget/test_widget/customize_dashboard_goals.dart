import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../util/text_style/app_text_style.dart';
import '../../data/model/goals_model.dart';
import 'package:get/get.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/home_scope_screen.dart';
import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:intl/intl.dart';

class CustomizeDashboardGoals extends StatelessWidget {
  final List<GoalsModel> goals;
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const CustomizeDashboardGoals({
    super.key,
    required this.goals,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!showAction) {
      // DASHBOARD VIEW
      return GestureDetector(
        onTap: () {
          if (goals.isNotEmpty) {
            Get.toNamed(HomeScopeScreen.routeName);
          }
        },
        child: Container(
          width: double.infinity,
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Goals",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff4A4A4A),
              ),
            ),
            SizedBox(height: 12.h),
            Column(
              children: goals.map((e) => _goalItem(e)).toList(),
            ),
          ],
        ),
      ));
    }

    // CUSTOMIZE VIEW
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xff6C8E3D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Goals",
                style: AppTextStyle.style(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (showAction)
                GestureDetector(
                  onTap: onAction,
                  child: Container(
                    height: 34.w,
                    width: 34.w,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xff6C8E3D),
                    ),
                    child: Icon(
                      isAdded ? Icons.remove : Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),

          if (showChip) ...[
            SizedBox(height: 6.h),

            /// CHIP
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: const Color(0xffEAEAEA),
                border: Border.all(color: const Color(0xffD0D0D0)),
              ),
              child: Text(
                "Home Scope",
                style: AppTextStyle.style(fontSize: 11.sp),
              ),
            ),
          ],

          SizedBox(height: 12.h),

          /// INNER CARD
          Container(
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              children: goals.map((e) => _goalItem(e)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _goalItem(GoalsModel goal) {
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

    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE + %
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  goal.title,
                  style: AppTextStyle.style(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                "${goal.percent}%",
                style: AppTextStyle.style(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          SizedBox(height: 8.h),

          /// PROGRESS BAR
          HomeProgressBar(
            completeValue: goal.percent.toInt(),
            mainValue: 100,
            progressColors: [goal.progressColor, goal.progressColor],
          ),

          SizedBox(height: 8.h),

          /// FOOTER
          Text(
            "Remaining: ${formatAmount(goal.remaining)} · Due ${goal.dueDate}",
            style: AppTextStyle.style(
              fontSize: 12.sp,
              color: const Color(0xff6F6F6F),
            ),
          ),
        ],
      ),
    );
  }
}
