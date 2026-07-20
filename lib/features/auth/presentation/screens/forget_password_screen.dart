import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/common/widgets/text_form_filed.dart';
import 'package:alexavierhar_flutter/features/auth/controller/sign_in_controller.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/widgets/gradient_container.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../util/app_images/app_images.dart';
import 'forget_password_otp_screen.dart';

class ForgetPasswordScreen extends StatelessWidget {
  static const String routeName = '/forget_password';
  ForgetPasswordScreen({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final SignInController controller = Get.find<SignInController>();

    return Scaffold(
      body: Stack(
        children: [
          GradientContainer(),
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 40.h),
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.whiteColor, size: 20.sp),
                        ),
                        Center(
                          child: Image.asset(AppImages.logo, height: 60.h, width: 150.w),
                        ),
                        SizedBox(height: 40.h),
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
                                Text('Forget Password', style: AppTextStyle.heading34()),
                                SizedBox(height: 10.h),
                                Text(
                                  'Enter your email address to receive a verification code',
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.body14(color: AppColors.ashGray),
                                ),
                                SizedBox(height: 30.h),
                                Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Email', style: AppTextStyle.body14(fontWeight: FontWeight.w700)),
                                      SizedBox(height: 10.h),
                                      CustomTextFormField(
                                        controller: controller.forgetEmailController,
                                        hintText: 'Enter your email',
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) return 'Email is required';
                                          if (!GetUtils.isEmail(value.trim())) return 'Enter a valid email';
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 40.h),
                          
                                      Obx(() => CustomElevatedButton(
                                        onPressed: controller.isForgetLoading.value
                                            ? () {}
                                            : () async {
                                          if (_formKey.currentState!.validate()) {
                                            bool success = await controller.forgetPassword();
                                            if (success) {
                                              Get.toNamed(ForgetPasswordOtpScreen.routeName);
                                            }
                                          }
                                        },
                                        child: controller.isForgetLoading.value
                                            ? SizedBox(
                                          height: 20.h,
                                          width: 20.w,
                                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                        )
                                            : Text(
                                          'Send Code',
                                          style: AppTextStyle.body16(color: Colors.white, fontWeight: FontWeight.w600),
                                        ),
                                      )),
                                      SizedBox(height: 20.h),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          ),
        ],
      ),
    );
  }
}
