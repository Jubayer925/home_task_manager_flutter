import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../util/text_style/app_text_style.dart';
import '../controller/subscription_controller.dart';
import '../widget/monthly.dart';
import '../widget/yearly.dart';

class SubscriptionScreen extends StatelessWidget {
  static const String routeName = '/subscription_screen';
  SubscriptionScreen({super.key});

  final SubscriptionController controller = Get.find<SubscriptionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffa0b188),
      body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25,vertical: 17.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 24.sp),
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              Obx(() {
                if (controller.isPremium.value) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 20.h),
                    padding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(15.r),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3), width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.stars_rounded,
                            color: Colors.white, size: 22.sp),
                        SizedBox(width: 10.w),
                        Flexible(
                          child: Text(
                            "Premium Active via ${controller.getStoreName()}",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
              Text(
                "Select Your Plan",
                style: AppTextStyle.style(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.whiteColor),
              ),
              SizedBox(
                height: 10.h,
              ),
              Text(
                "Get access to all our home management tools and start saving money today",
                textAlign: TextAlign.center,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.whiteColor),
              ),
              SizedBox(
                height: 10.h,
              ),
              Container(
                height: 30.h,
                width: 180.w,
                decoration: BoxDecoration(
                    color: Color(0xff96a580),
                    borderRadius: BorderRadius.circular(111)),
                child: Padding(
                    padding: EdgeInsets.all(3.0),
                    child: Obx(
                      () => Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                controller.selectedType('monthly');
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: controller.selected.value == 'monthly' ? Colors.white
                                            : Colors.transparent,
                                    borderRadius: BorderRadius.circular(111)),
                                child: Center(
                                  child: Text(
                                    "Monthly",
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: controller.selected.value ==
                                                'monthly'
                                            ? Color(0xff121212)
                                            : Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                controller.selectedType('annually');
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color:
                                        controller.selected.value == 'annually'
                                            ? Colors.white
                                            : Colors.transparent,
                                    borderRadius: BorderRadius.circular(111)),
                                child: Center(
                                  child: Text(
                                    "Annually",
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: controller.selected.value ==
                                                'annually'
                                            ? Color(0xff121212)
                                            : Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    )),
              ),
              SizedBox(
                height: 32.h,
              ),
              Obx(
                () => controller.selected.value == 'annually'
                    ? Yearly()
                    : Monthly(),
              ),

              SizedBox(height: 50.h,),
              
            ],
          ),
        ),
      )),
    );
  }
}
