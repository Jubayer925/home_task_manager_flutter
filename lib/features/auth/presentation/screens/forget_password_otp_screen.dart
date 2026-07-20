import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/sign_in_controller.dart';
import 'reset_password_screen.dart';

class ForgetPasswordOtpScreen extends StatefulWidget {
  static const String routeName = '/forget_password_otp';
  const ForgetPasswordOtpScreen({super.key});

  @override
  State<ForgetPasswordOtpScreen> createState() => _ForgetPasswordOtpScreenState();
}

class _ForgetPasswordOtpScreenState extends State<ForgetPasswordOtpScreen> {
  final controller = Get.find<SignInController>();
  final List<TextEditingController> otpControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());
  final RxInt focusedIndex = 0.obs;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 6; i++) {
      focusNodes[i].addListener(() {
        if (focusNodes[i].hasFocus) {
          focusedIndex.value = i;
        }
      });
    }
  }

  @override
  void dispose() {
    for (var c in otpControllers) {
      c.dispose();
    }
    for (var n in focusNodes) {
      n.dispose();
    }
    super.dispose();
  }

  String get otp => otpControllers.map((c) => c.text).join();

  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty) {
      if (index < 5) {
        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
      } else {
        focusNodes[index].unfocus();
      }
    } else {
      if (index > 0) {
        FocusScope.of(context).requestFocus(focusNodes[index - 1]);
      }
    }
  }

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
                        Padding(
                          padding: EdgeInsets.only(left: 8.w, top: 4.h),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: IconButton(
                              onPressed: () => Get.back(),
                              icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20.sp),
                            ),
                          ),
                        ),
                        SizedBox(height: 50.h),
                        Image.asset(AppImages.logo, height: 50.h),
                        SizedBox(height: 50.h),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(28.r),
                                topRight: Radius.circular(28.r),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(20.w, 40.h, 20.w, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Text(
                                      'Verify Your Email',
                                      style: AppTextStyle.style(fontSize: 28.sp, fontWeight: FontWeight.w700, color: Colors.black),
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  Center(
                                    child: Text(
                                      "Enter the 6-digit verification code sent to your email",
                                      style: AppTextStyle.body14(color: AppColors.ashGray),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(height: 32.h),
                                  Text('Enter 6-digit code', style: AppTextStyle.style(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                                  SizedBox(height: 16.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: List.generate(6, (index) => _otpBox(index)),
                                  ),
                                  SizedBox(height: 32.h),
                                  CustomElevatedButton(
                                    onPressed: () {
                                      if (controller.verifyForgetPasswordOtp(otp)) {
                                        Get.toNamed(ResetPasswordScreen.routeName);
                                      }
                                    },
                                    child: Text(
                                      'Verify & Continue',
                                      style: AppTextStyle.style(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.white),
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

  Widget _otpBox(int index) {
    return Obx(() {
      final isFocused = focusedIndex.value == index;
      return Container(
        height: 56.h,
        width: 48.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: isFocused ? AppColors.btnColor : const Color(0xffEFF0F0), width: 1.2),
        ),
        child: Center(
          child: TextFormField(
            controller: otpControllers[index],
            focusNode: focusNodes[index],
            autofocus: index == 0,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            onChanged: (val) => onOtpChanged(index, val),
            style: AppTextStyle.style(fontSize: 22.sp, fontWeight: FontWeight.w600, color: Colors.black),
            decoration: const InputDecoration(counterText: "", border: InputBorder.none, contentPadding: EdgeInsets.zero),
          ),
        ),
      );
    });
  }
}
