import 'package:alexavierhar_flutter/features/settings/widget/settings_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/text_style/app_text_style.dart';



class ManageSubscription extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onChange;
  final VoidCallback onUpgrade;
  final String status;
  final String method;
  final String plan;
  final String cycle;

  const ManageSubscription({
    super.key, required this.onCancel, required this.onChange, required this.onUpgrade, required this.status, required this.method, required this.plan, required this.cycle,
  });

  @override
  Widget build(BuildContext context) {
    return SettingsContainer(title: "Manage Subscription", child: Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Current Plan",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff979797))),
              Text("$plan",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff121212))),
            ],
          ),
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: const Color(0xffd9d9d9),
          margin: EdgeInsets.symmetric(vertical: 8.h),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Billing Cycle",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff979797))),
              Text("$cycle",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff121212))),
            ],
          ),
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: const Color(0xffd9d9d9),
          margin: EdgeInsets.symmetric(vertical: 8.h),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Payment Method",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff979797))),
              Text("$method",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff121212))),
            ],
          ),
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: const Color(0xffd9d9d9),
          margin: EdgeInsets.symmetric(vertical: 8.h),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Status",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff979797))),
              Text("$status",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff6F913D))),
            ],
          ),
        ),
        SizedBox(height: 20.h,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: onCancel,
                child: Container(
                  height: 36.h,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: Colors.transparent,
                      border: Border.all(width: 1, color: Color(0xfffae2e0))
                  ),
                  child: Padding(padding: EdgeInsets.symmetric(horizontal: 13), child: Center(
                    child: Text("Cancel Plan", style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: Color(0xffDB0F00)),
                    ),
                  ),),
                ),
              ),
            ),
            SizedBox(width: 12.w,),
            Expanded(
              child: GestureDetector(
                onTap: onChange,
                child: Container(
                  height: 36.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: Color(0xffededed),

                  ),
                  child: Padding(padding: EdgeInsets.symmetric(horizontal: 13), child: Center(
                    child: Text("Change Payment", style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black),
                    ),
                  ),),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h,),
        CustomElevatedButton(onPressed: onUpgrade, text: "Upgrade Plan", height: 36.h,)
      ],
    ));
  }
}