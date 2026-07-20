import 'package:alexavierhar_flutter/features/subscription_screen/widget/yearly_family_plan.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/widget/yearly_single_plan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/subscription_controller.dart';
import '../presentation/subscription_review_screen.dart';

class Yearly extends StatelessWidget {
  const Yearly({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptionController = Get.find<SubscriptionController>();

    return Obx(() => Column(
      children: [
        YearSinglePlan(
          price: subscriptionController.getPlanPrice('rc_yearly_single_plan'),
          trialPeriod: subscriptionController.getPlanTrial('rc_yearly_single_plan'),
          onSingleYearTap: () {
            subscriptionController.savePlanId("yearly_single_plan");
            Get.toNamed(SubscriptionReviewScreen.routeName);
          },
        ),
        SizedBox(height: 20.h,),
        YearFamilyPlan(
          price: subscriptionController.getPlanPrice(r'$rc_annual'),
          trialPeriod: subscriptionController.getPlanTrial(r'$rc_annual'),
          onFamilyYearTap: () {
            subscriptionController.savePlanId("yearly_family_plan");
            Get.toNamed(SubscriptionReviewScreen.routeName);
          },
        )
      ],
    ));
  }
}
