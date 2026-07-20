
import 'package:alexavierhar_flutter/features/subscription_screen/widget/month_single_plan.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/subscription_controller.dart';
import '../presentation/subscription_review_screen.dart';
import 'month_family_plan.dart';

class Monthly extends StatelessWidget {
  const Monthly({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptionController = Get.find<SubscriptionController>();

    return Obx(() => Column(
      children: [
        MonthSinglePlan(
          price: subscriptionController.getPlanPrice(r'$rc_monthly'),
          trialPeriod: subscriptionController.getPlanTrial(r'$rc_monthly'),
          onSingleMonthTap: () {
            subscriptionController.savePlanId("monthly_single_plan");
            Get.toNamed(SubscriptionReviewScreen.routeName);
          },
        ),
        SizedBox(height: 20.h,),
        MonthFamilyPlan(
          price: subscriptionController.getPlanPrice('rc_monthly_family_plan'), 
          trialPeriod: subscriptionController.getPlanTrial('rc_monthly_family_plan'),
          onFamilyMonthTap: () {
            subscriptionController.savePlanId("monthly_family_plan");
            Get.toNamed(SubscriptionReviewScreen.routeName);
          },
        )
      ],
    ));
  }
}



class SameLine extends StatelessWidget {
  final dynamic title;

  const SameLine({
    super.key,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Image.asset(AppImages.ck, height: 18.h, width: 18.w,),
          SizedBox(width: 8.w,),
          Text(
            title,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff121212)),
          ),

        ],
      ),
    );
  }
}
