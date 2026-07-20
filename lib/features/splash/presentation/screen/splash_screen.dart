


import 'package:alexavierhar_flutter/features/subscription_screen/controller/subscription_controller.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/services.dart';
import '../../controller/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash_screen';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  final splashController = Get.find<SplashController>();
  final subscriptionController = Get.find<SubscriptionController>();

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }



  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.backGroundImage,
            fit: BoxFit.cover,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
          ),

          Positioned(
            left: 0,
            right: 0,
            top: 200.h,
            child: SvgPicture.asset(AppImages.appLogo,width: 231.w,height:200 .h,),
          ),

          Positioned(
            left: 0,
            right: 0,
            top: 340.h,
            child: Center(
              child: Text(
                'Manage Your Home With Ease',
                style: AppTextStyle.title18(color: AppColors.whiteColor),
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            top: 400.h,
            child: SpinKitRing(
              color: Colors.white,
              size: 50.0,
              lineWidth: 6.0,
              controller: _controller,
            )
            ,
          ),
        ],
      ),
    );
  }
}
