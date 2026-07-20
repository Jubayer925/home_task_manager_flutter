import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/widgets/gradient_container.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../controller/sign_up_controller.dart';


class SignUpScreen extends StatelessWidget {
  static const String routeName = '/sign_up';
  SignUpScreen({super.key});

  final controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Stack(
                  children: [
                    const GradientContainer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 50.h),
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back_ios_new_rounded,
                              color: AppColors.whiteColor, size: 20.sp),
                        ),
                        Center(
                            child: Image.asset(AppImages.logo, height: 60.h, width: 150.w,)
                        ),
                        SizedBox(height: 50.h),
                        Expanded(
                          child: Container(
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
                                    Text('Create Account',
                                        style: AppTextStyle.heading34()),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Just a few details to get started.',
                                      style: AppTextStyle.body14(color: AppColors.ashGray),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 30.h),
                                    Text(
                                      "Personal Details",
                                      style: AppTextStyle.style(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xff121212),
                                      ),
                                    ),
                                    SizedBox(height: 20.h),
                                    label("Full Name"),
                                    SizedBox(height: 10.h),
                                    CustomTextField(
                                      hintText: "Enter Your Name",
                                      controller: controller.nameController,
                                      height: 52.h,
                                    ),
                                    SizedBox(height: 18.h),
                                    label("Email Address"),
                                    SizedBox(height: 10.h),
                                    CustomTextField(
                                      hintText: "Enter Your Email",
                                      controller: controller.emailController,
                                      height: 52.h,
                                    ),
                                    SizedBox(height: 18.h),
                                    Row(
                                      children: [
                                        label("Phone Number "),
                                        Text(
                                          "(Optional)",
                                          style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0xff7a7a7a),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),
                                    CustomTextField(
                                      keyboardType: TextInputType.number,
                                      hintText: "Enter Your Phone Number",
                                      controller: controller.phoneController,
                                      height: 52.h,
                                    ),
                                    SizedBox(height: 18.h),
                                    label("New Password"),
                                    SizedBox(height: 10.h),
                                    Obx(() => CustomTextField(
                                      hintText: "Enter new password",
                                      isPassword: true,
                                      obscureText: controller.showPassword.value,
                                      toggleVisibility: () {
                                        controller.showPassword.value =
                                        !controller.showPassword.value;
                                      },
                                      controller: controller.passwordController,
                                      height: 52.h,
                                    )),
                                    SizedBox(height: 18.h),
                                    label("Confirm New Password"),
                                    SizedBox(height: 10.h),
                                    Obx(() => CustomTextField(
                                      hintText: "Confirm new password",
                                      isPassword: true,
                                      obscureText:
                                      controller.showConfirmPassword.value,
                                      toggleVisibility: () {
                                        controller.showConfirmPassword.value =
                                        !controller.showConfirmPassword.value;
                                      },
                                      controller:
                                      controller.confirmPasswordController,
                                      height: 52.h,
                                    )),
                                    SizedBox(height: 38.h),
                          
                                    //=========== continue button=====================
                                    Obx(() => controller.isLoading.value
                                        ? const Center(child: CircularProgressIndicator())
                                        : CustomElevatedButton(
                                        onPressed: () {
                                          controller.register();
                                        },
                                        text: 'Continue')),
                          
                                    SizedBox(height: 30.h),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("Already have an account? ", style: AppTextStyle.body14(color: AppColors.ashGray)),
                                        GestureDetector(
                                          onTap: () => Get.back(),
                                          child: Text("Log In", style: AppTextStyle.body14(color: const Color(0xffBF816C), fontWeight: FontWeight.w700)),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 30.h),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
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


}



