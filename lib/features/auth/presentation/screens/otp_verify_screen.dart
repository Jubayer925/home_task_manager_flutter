
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/verify_otp_controller.dart';


class VerifyOtpScreen extends StatelessWidget {
  static const String routeName = '/verify_otp_screen';

  VerifyOtpScreen({super.key});

  final controller = Get.find<VerifyOtpController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.3),
              radius: 1.2,
              colors: [
                Color(0xFFAFC097),
                Color(0xFF879865),
              ],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          /// Back Button
                          Padding(
                            padding: EdgeInsets.only(left: 8.w, top: 4.h),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                          ),
                    
                          SizedBox(height: 50.h),
                    
                          /// Logo (Orddu)
                          Image.asset(
                            AppImages.logo,
                            height: 50.h,
                          ),
                    
                          SizedBox(height: 50.h),
                    
                          /// White Section
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(28.r),
                                  topRight: Radius.circular(28.r),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, -4),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(20.w, 40.h, 20.w, 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// Title
                                    Center(
                                      child: Text(
                                        'Verify Your Email',
                                        style: AppTextStyle.style(
                                          fontSize: 28.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                    
                                    SizedBox(height: 12.h),
                    
                                    /// Subtitle
                                    Center(
                                      child: Text(
                                        "We've sent a verification code to your email",
                                        style: AppTextStyle.body14(
                                          color: AppColors.ashGray,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                    
                                    SizedBox(height: 32.h),
                    
                                    /// Label
                                    Text(
                                      'Enter 6-digit code',
                                      style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                    
                                    SizedBox(height: 16.h),
                    
                                    /// OTP Fields
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: List.generate(
                                        6,
                                        (index) => _otpBox(index),
                                      ),
                                    ),
                    
                                    SizedBox(height: 32.h),
                    
                                    /// Resend
                                    Center(
                                      child: Column(
                                        children: [
                                          Text(
                                            "Didn't receive the code?",
                                            style: AppTextStyle.body14(
                                              color: AppColors.ashGray,
                                            ),
                                          ),
                                          Obx(
                                            () => TextButton(
                                              onPressed: controller.resendCooldown.value > 0
                                                  ? null
                                                  : () => controller.resendCode(),
                                              child: Text(
                                                controller.resendCooldown.value > 0
                                                    ? "Resend in ${controller.resendCooldown.value}s"
                                                    : "Resend Code",
                                                style: AppTextStyle.style(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: controller.resendCooldown.value > 0
                                                      ? AppColors.ashGray
                                                      : AppColors.btnColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                    
                                    SizedBox(height: 32.h),
                    
                                    /// 🔘 Bottom Button
                                    Obx(
                                      () => CustomElevatedButton(
                                        onPressed: controller.isLoading.value
                                            ? null
                                            : () => controller.verifyAndContinue(),
                                        child: controller.isLoading.value
                                            ? const SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: Colors.white,
                                                ),
                                              )
                                            : Text(
                                                'Verify & Continue',
                                                style: AppTextStyle.style(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                              ),
                                      ),
                                    ),
                                    SizedBox(height: 40.h),
                                  ],
                                ),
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
          ),
        ),
      ),
    );
  }

  /// OTP BOX
  Widget _otpBox(int index) {
    return Obx(() {
      final isFocused = controller.focusedIndex.value == index;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 56.h,
        width: 48.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isFocused ? AppColors.btnColor : const Color(0xffEFF0F0),
            width: 1.2,
          ),
        ),
        child: Center(
          child: TextFormField(
            controller: controller.otpControllers[index],
            focusNode: controller.focusNodes[index],
            autofocus: index == 0,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            onChanged: (val) => controller.onOtpChanged(index, val),
            style: AppTextStyle.style(
              fontSize: 22.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            decoration: const InputDecoration(
              counterText: "",
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      );
    });
  }
}