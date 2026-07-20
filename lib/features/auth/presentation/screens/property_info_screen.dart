

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../features/falimy_flow_calender/presentation/widget/custom_dropdown_btn2.dart';
import 'package:alexavierhar_flutter/features/auth/controller/sign_up_controller.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/controller/subscription_controller.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import '../widgets/gradient_container.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/auth_info_screen.dart';

class PropertyInfoScreen extends StatelessWidget {
  static const String routeName = '/property_info';

  PropertyInfoScreen({super.key});
  final controller = Get.find<SignUpController>();
  final subscriptionController = Get.find<SubscriptionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            const GradientContainer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50.h),
                IconButton(
                  onPressed: () async {
                    await SharedPreferencesClass.deleteKey(AppConstants.token);
                    await SharedPreferencesClass.deleteKey(AppConstants.userId);
                    await SharedPreferencesClass.deleteKey(AppConstants.userRole);
                    await SharedPreferencesClass.deleteKey("subscription");
                    Get.offAllNamed(AuthInfoScreen.routeName);
                  },
                  icon: Icon(Icons.arrow_back_ios_new_rounded,
                      color: AppColors.whiteColor, size: 20.sp),
                ),
                Center(
                    child: Image.asset(AppImages.logo, height: 60.h, width: 150.w,)
                ),
                SizedBox(height: 50.h),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Property Info',
                              style: AppTextStyle.heading34()),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Tell us about your home',
                            style: AppTextStyle.body14(color: AppColors.ashGray),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30.h),

                          label("Home Information", big: true),
                          SizedBox(height: 20.h),
                          label("House Name"),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            hintText: "Enter house name",
                            controller: controller.houseNameController,
                            height: 52.h,
                          ),
                          SizedBox(height: 18.h),
                          label("Address"),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            hintText: "Enter your address",
                            controller: controller.addressController,
                            height: 52.h,
                            onChanged: (val) => controller.fetchAddressSuggestions(val),
                          ),
                          Obx(() => controller.addressSuggestions.isNotEmpty
                              ? Padding(
                                  padding: EdgeInsets.only(top: 4.h),
                                  child: Material(
                                    elevation: 8,
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: Colors.white,
                                    child: Container(
                                      constraints: BoxConstraints(maxHeight: 250.h),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10.r),
                                        border: Border.all(color: const Color(0xffCFDBD5)),
                                      ),
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: EdgeInsets.zero,
                                        itemCount: controller.addressSuggestions.length,
                                        itemBuilder: (context, index) {
                                          final suggestion = controller.addressSuggestions[index];
                                          return ListTile(
                                            contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                                            title: Text(
                                              suggestion['label'] ?? "",
                                              style: AppTextStyle.body14(),
                                            ),
                                            onTap: () {
                                              controller.selectAddress(suggestion);
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink()),
                          SizedBox(height: 18.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    label("Country"),
                                    SizedBox(height: 10.h),
                                    CustomTextField(
                                      hintText: "Country",
                                      controller: controller.countryController,
                                      height: 52.h,
                                      read: true,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    label("City"),
                                    SizedBox(height: 10.h),
                                    CustomTextField(
                                      hintText: "City",
                                      controller: controller.cityController,
                                      height: 52.h,
                                      read: true,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 18.h),
                          // label("Property Value"),
                          // SizedBox(height: 10.h),
                          // CustomTextField(
                          //   hintText: "Enter property value",
                          //   controller: controller.propertyValueController,
                          //   height: 52.h,
                          //   keyboardType: TextInputType.number,
                          // ),

                          // SizedBox(height: 38.h),
                          // label("Review Plan", big: true),
                          // Obx(() => _reviewRow("Selected Plan", controller.getSelectedPlanName())),
                          // _divider(),
                          // _reviewRow("Trial", "14-Day Free Trial"),
                          // _divider(),
                          // _reviewRow("Billing Starts", "October 16, 2025"),


                          SizedBox(height: 38.h),

                          // Checkbox 1
                          Obx(() => Row(
                            children: [
                              Checkbox(
                                value: controller.isAgreeChecked.value,
                                onChanged: (v) =>
                                controller.isAgreeChecked.value = v!,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2)),
                                side: const BorderSide(
                                    color: Color(0xffd9d9d9), width: 2),
                                checkColor: Colors.white,
                                activeColor: const Color(0xffBF816C),
                              ),
                              Expanded(
                                child: Text(
                                  "I agree to the Terms of Service and Privacy Policy",
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                              ),
                            ],
                          )),

                          // Checkbox 2
                          Obx(() => Row(
                            children: [
                              Checkbox(
                                value: controller.isTipsChecked.value,
                                onChanged: (v) =>
                                controller.isTipsChecked.value = v!,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2)),
                                side: const BorderSide(
                                    color: Color(0xffd9d9d9), width: 2),
                                checkColor: Colors.white,
                                activeColor: const Color(0xffBF816C),
                              ),
                              Expanded(
                                child: Text(
                                  "Send me product updates and tips",
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                              ),
                            ],
                          )),

                          SizedBox(height: 30.h),
                            Obx(() {
                              if (controller.isLoading.value || subscriptionController.isLoading.value) {
                                return const Center(child: CircularProgressIndicator());
                              }
                              return CustomElevatedButton(
                                  onPressed: () async {
                                    if (!controller.isAgreeChecked.value) {
                                      Fluttertoast.showToast(
                                          msg: "Please agree to the terms and privacy policy",
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                          timeInSecForIosWeb: 1,
                                          backgroundColor: Colors.redAccent,
                                          textColor: Colors.white,
                                          fontSize: 16.0
                                      );
                                    } else {
                                      await controller.savePropertyInfo();
                                    }
                                  },
                                  text: 'Continue');
                            }),


                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget label(String text, {bool big = false}) => Text(
    text,
    style: AppTextStyle.style(
      fontSize: big ? 18.sp : 12.sp,
      fontWeight: big ? FontWeight.w500 : FontWeight.w700,
      color: const Color(0xff121212),
    ),
  );

  Widget _reviewRow(String left, String right) => Padding(
    padding: EdgeInsets.symmetric(vertical: 8.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff979797))),
        Text(right,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff121212))),
      ],
    ),
  );

  Widget _divider() => Container(
    height: 1,
    width: double.infinity,
    color: const Color(0xffd9d9d9),
    margin: EdgeInsets.symmetric(vertical: 8.h),
  );
}
