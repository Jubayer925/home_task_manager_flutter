import 'package:alexavierhar_flutter/features/the_vault/data/model/budget_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../home_scope/widget/progress_bar.dart';
import 'package:intl/intl.dart';

class GoalProgressWidget extends StatelessWidget {
  final bool showOuterBox;
  final List<Budget> goals;
  const GoalProgressWidget({super.key, this.showOuterBox = true, required this.goals});

  @override
  Widget build(BuildContext context) {
    if (!showOuterBox) {
      return _buildContent();
    }
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: showOuterBox ? 20.w : 0,
        vertical: showOuterBox ? 20.h : 0,
      ),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: goals.length,
        itemBuilder: (context, index) {
          final goalItem = goals[index];
          final double currentSaving = double.tryParse(goalItem.savings?.toString() ?? '0') ?? 0;
          final double targetAmount = double.tryParse(goalItem.target?.toString() ?? '1') ?? 1;
          double percentage = (currentSaving / (targetAmount == 0 ? 1 : targetAmount)) * 100;
          if (percentage > 100) {
            percentage = 100;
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

          return Padding(
            padding: EdgeInsets.only(bottom:  index == goals.length - 1 ? 0 : 15.h),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xfff7f7f7),
                borderRadius: BorderRadius.all(
                  Radius.circular(12.r),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goalItem.goal ?? "No Title",
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212),
                      ),
                    ),
                    Text(
                      "Target: £${formatAmount(targetAmount)}",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Progress",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff121212),
                          ),
                        ),
                        Text(
                          "${percentage.toStringAsFixed(0)}%",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff121212),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 9.h),
                    HomeProgressBar(
                      completeValue: currentSaving.toInt(),
                      mainValue: targetAmount.toInt(),
                      backgroundColor: const Color(0xffe9e9e9),
                      progressColors: const [
                        Color(0xffBF816C),
                        Color(0xffBF816C),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


