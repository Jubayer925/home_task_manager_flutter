



import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthInfoContainer extends StatelessWidget {
  final VoidCallback onSignUp;
  final VoidCallback onSignIn;

  const AuthInfoContainer({
    super.key,required this.onSignUp,
    required this.onSignIn,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20.r),topRight: Radius.circular(20.r))
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
              child: Column(
                children: [
                  Text('Join The Orddu Community',
                    style:AppTextStyle.style(fontSize: 28.sp,fontWeight: FontWeight.w700 ) ,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h,),
                  Text('Enter your details to proceed further',
                    style:AppTextStyle.body14( color: AppColors.ashGray) ,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height:7.h,),
        
        
                ],
              ),
            ),
            Divider(height: 1.h,color: Color(0xffCFDBD5),),
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Don't have an account",style: AppTextStyle.body14(),),
                  TextButton(onPressed:(){
                    onSignUp();
        
                  }, child: Text('Sign up',style: AppTextStyle.body16(color: AppColors.btnColor,fontWeight: FontWeight.w600),))
        
        
                ],
              ),
            ),
            Divider(height: 1.h,color: Color(0xffCFDBD5),),
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Already have an account",style: AppTextStyle.body14(),),
                  TextButton(onPressed:(){
                    onSignIn();
                  }, child: Text('Sign In',style: AppTextStyle.body16(fontWeight: FontWeight.w600),))
        
                ],
              ),
            ),
            Divider(height: 1.h,color: Color(0xffCFDBD5),),
        
          ],
        ),
      ),

    );
  }
}