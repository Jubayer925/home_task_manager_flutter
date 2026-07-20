import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/common/button/custom_outline_button.dart';
import 'package:alexavierhar_flutter/common/widgets/text_form_filed.dart';
import 'package:alexavierhar_flutter/features/auth/controller/sign_in_controller.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/auth_info_screen.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/widgets/gradient_container.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../util/app_images/app_images.dart';

class SignInScreen extends StatelessWidget {

  static const String routeName = '/sign_in';
  SignInScreen({super.key});
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    final SignInController signInController = Get.find<SignInController>();


    return  Scaffold(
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
                        SizedBox(height: 40.h,),
                        IconButton(onPressed: (){
                          Get.offAllNamed(AuthInfoScreen.routeName);
                        }, icon: Icon(Icons.arrow_back_ios_new_rounded,color: AppColors.whiteColor,size: 20.sp,)),
                        Center(
                            child: Image.asset(AppImages.logo, height: 60.h,width: 150.w,)
                        ),
                        SizedBox(height: 40.h,),
                  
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
                                SizedBox(height:16.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Sign in', style: AppTextStyle.heading34()),
                                  ],
                                ),
                                SizedBox(height:10.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Enter your details to proceed further',
                                      style: AppTextStyle.body14(color: AppColors.ashGray),
                                    ),
                                  ],
                                ),
                                SizedBox(height:5.h),
                    
                                Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height:20.h),
                    
                                      // Email Portion
                                      Text('Email', style: AppTextStyle.body14(fontWeight: FontWeight.w700)),
                                      SizedBox(height:10.h),
                                      CustomTextFormField(
                                        controller: signInController.emailController,
                                        hintText: 'Enter Your email',
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Email is required';
                                          }
                                          if (!GetUtils.isEmail(value.trim())) {
                                            return 'Enter a valid email';
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height:18.h),
                    
                                      // password portion
                                      Text('Password', style: AppTextStyle.body14(fontWeight: FontWeight.w700)),
                                      SizedBox(height:10.h),
                                      Obx(() => CustomTextFormField(
                                      controller: signInController.passwordController,
                                      isPasswordFiled: true,
                                      hintText: 'Enter your password',
                                      validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Password is required';
                                          }
                                          if (value.trim().length < 6) {
                                            return 'Password must be at least 6 characters';
                                          }
                                          return null;
                                        },
                                      obscureText: signInController.isPasswordObscured.value,
                                      onToggleVisibility: () {
                                        signInController. togglePasswordVisibility();
                                      },
                                    )),
                                      SizedBox(height:18.h),
                          
                                      // Remember me + Recover
                                      Obx(()=>   Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          GestureDetector(
                                            onTap: (){
                                              signInController.toggleRememberMe();
                                            },
                                            child: Row(
                                              children: [
                                                Container(
                                                  height: 20.h,
                                                  width: 20.w,
                                                  decoration: BoxDecoration(
                                                    color: Color(0XFFF5F5FA),
                                                    borderRadius: BorderRadius.circular(4.r),
                                                  ),
                                                  child: signInController.isRememberMe.value? Icon(Icons.check,size: 16.sp,):null,
                                                ),
                                                SizedBox(width:10.w),
                                                Text('Remember me', style:AppTextStyle.body14())
                                              ],
                                            ),
                                          ),
                                          TextButton(
                                              onPressed: () {
                                                Get.toNamed('/forget_password');
                                              },
                                              child: Text('Recover Password', style:AppTextStyle.style(fontSize: 12.sp, fontWeight: FontWeight.w500))
                                          )
                                        ],
                                      ),),
                                      SizedBox(height:30.h),
                                      // Sign in button
                                      Obx(() => CustomElevatedButton(
                                        onPressed: signInController.isLoading.value
                                            ? () {}
                                            : () {
                                          if (_formKey.currentState!.validate()) {
                                            signInController.signInInfo(
                                              loginController: signInController.emailController.text.trim(),
                                              passWordController: signInController.passwordController.text.trim(),
                                            );
                                          }
                                        },
                                        child: signInController.isLoading.value
                                            ? SizedBox(
                                          height: 20.h,
                                          width: 20.w,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                            : Text(
                                          'Sign In Now',
                                          style: AppTextStyle.body16(color: Colors.white, fontWeight: FontWeight.w600),
                                        ),
                                      )),
                                      SizedBox(height:30.h),
                    
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Container(
                                            width: 132.w,
                                            height: 0.5.h,
                                            color: AppColors.ashGray,
                                          ),
                                          Text('Or'),
                                          Container(
                                            width: 132.w,
                                            height: 0.5.h,
                                            color: AppColors.ashGray,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height:30.h),
                    
                                      // outline button
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomOutlinedButton(
                                              onPressed: (){},
                                              text: 'Google',
                                            isExistIcon: true,
                                             iconPath: 'assets/icons/google.png',
                                              width: 166.w,
                                          ),
                    
                                          CustomOutlinedButton(
                                            iconPath: 'assets/icons/facebook.png',
                                              isExistIcon: true,
                                              onPressed: (){},
                                              text: 'Facebook',
                                               width: 166.w,
                                          ),
                                        ],
                                      ),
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


