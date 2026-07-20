
import 'dart:developer';
import 'package:alexavierhar_flutter/features/auth/controller/sign_in_controller.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/widgets/gradient_container.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/app_string/app_string.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../widgets/auth_info_container.dart';


class AuthInfoScreen extends StatelessWidget {
  static const String routeName = '/auth_info';
  const AuthInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignInController signInController = Get.find();
    return Scaffold(
      body: Stack(
        children: [
          GradientContainer(),
          Column(
            children: [

              SizedBox(height: 70.h,),

              SvgPicture.asset(AppImages.appLogo, height: 150.h,width: 160.w,fit: BoxFit.cover,),
              SizedBox(height: 30.h,),

              SizedBox(
                height: 100.h,
                child: PageView.builder(
                  controller: signInController.pageController,
                   itemCount: authScreenSlog.length,
                  onPageChanged: signInController.onPageChanged,
                  itemBuilder: (context, index){
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30.w,),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(authScreenSlog[index].title,
                            textAlign: TextAlign.center,
                            style:AppTextStyle.title24(color: AppColors.whiteColor,fontWeight: FontWeight.w500,).copyWith(fontSize: 22.sp)
                          ),
                        ],
                      ),
                    );
                  }
                  ),
              ),

              // Dots indicator
              Obx(() {
                final activePage = signInController.currentPage.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(authScreenSlog.length, (index) {
                      bool isActive = activePage == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        width: isActive ? 20.w : 6.w,
                        height: 6.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: isActive
                              ? BorderRadius.circular(20.r)
                              : BorderRadius.circular(50.r),
                        ),
                      );
                    },
                  ),
                );
              }),


              SizedBox(height:150.h,),

              // profile
              // Obx(() {
              //   final name = signInController.savedName.value;
              //   final role = signInController.savedRole.value;
              //   final avatar = signInController.savedAvatar.value;
              //
              //   if (name.isEmpty) {
              //     return ProfileCard(
              //       name:"Unknown user",
              //       role: "User",
              //       imagePath: AppImages.profilePic,
              //     );
              //   }
              //
              //   return ProfileCard(
              //     name: name,
              //     role: role.isEmpty ? "Owner" : role,
              //     imagePath: avatar.isEmpty ? AppImages.profilePic : avatar,
              //   );
              // }),
              // SizedBox(height:30.h,),

              Expanded(
                child: AuthInfoContainer(
                  onSignUp: () {
                    log("================ It is calling");
                    Get.toNamed(SignUpScreen.routeName); },
                  onSignIn: () {
                    Get.toNamed(SignInScreen.routeName);
                },),
              ),






            ],
          ),
        ],
      ),
    );
  }

}














