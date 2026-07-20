import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/features/settings/widget/settings_container.dart';
import 'package:alexavierhar_flutter/features/support/presentation/get_support_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../util/text_style/app_text_style.dart';



class ChangePassword extends StatelessWidget {
  final VoidCallback onUpdate;
  final VoidCallback onCancel;
  const ChangePassword({
    super.key,
    required this.controller, required this.onUpdate, required this.onCancel,
  });

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return SettingsContainer(title: "Change Password", child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SameTxt(title: "Current Password"),
        SizedBox(height: 8.h,),
        Obx(() => SizedBox(
          height: 40.h,
          child: CustomTextField(
            hintText: "Enter current password",
            controller: controller.currentPassController,
            isPassword: true,
            obscureText:
            controller.showCurrentPassword.value,
            toggleVisibility: () {
              controller.showCurrentPassword.value =
              !controller.showCurrentPassword.value;
            },
            height: 40.h,
          ),
        )),
        SizedBox(height: 15.h,),
        SameTxt(title: "New Password"),
        SizedBox(height: 8.h,),
        Obx(() => SizedBox(
          height: 40.h,
          child: CustomTextField(
            hintText: "Enter new password",
            controller: controller.newPassController,
            isPassword: true,
            obscureText:
            controller.showNewPassword.value,
            toggleVisibility: () {
              controller.showNewPassword.value =
              !controller.showNewPassword.value;
            },
            height: 40.h,
          ),
        )),
        SizedBox(height: 15.h,),
        SameTxt(title: "Confirm New Password"),
        SizedBox(height: 8.h,),
        Obx(() => SizedBox(
          height: 40.h,
          child: CustomTextField(
            hintText: "Enter new password",
            controller: controller.confirmPassController,
            isPassword: true,
            obscureText:
            controller.showConfirmPassword.value,
            toggleVisibility: () {
              controller.showConfirmPassword.value =
              !controller.showConfirmPassword.value;
            },
            height: 40.h,
          ),
        ),),
        SizedBox(height: 25.h,),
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
                      border: Border.all(width: 1, color: Color(0xffe2e2e2))
                  ),
                  child: Padding(padding: EdgeInsets.symmetric(horizontal: 13), child: Center(
                    child: Text("Cancel", style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff000d19)),
                    ),
                  ),),
                ),
              ),
            ),
            SizedBox(width: 12.w,),

            Expanded(
              child: SizedBox(
                height: 36.h,
                child: Obx(() {
                  final isEnabled =
                      controller.currentPassword.isNotEmpty &&
                          controller.newPassword.isNotEmpty &&
                          controller.confirmPassword.isNotEmpty &&
                          !controller.isLoadingUpdatePassword.value;

                  return CustomElevatedButton(
                    backgroundColor: isEnabled
                        ? const Color(0xffBF816C)
                        : const Color(0xffead6cf),
                    onPressed: isEnabled
                        ? () async {
                      await controller.updatePassword();
                    }
                        : null,
                    text: controller.isLoadingUpdatePassword.value
                        ? "Updating..."
                        : "Update Password",
                    height: 36.h,
                    textStyle: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  );
                }),
              ),
            ),








            // Expanded(
            //   child: SizedBox(
            //     height: 36.h,
            //     child: Obx(() => CustomElevatedButton(
            //       backgroundColor: (controller.currentPassword.isNotEmpty &&
            //           controller.newPassword.isNotEmpty &&
            //           controller.confirmPassword.isNotEmpty) ?
            //       Color(0xffBF816C) : Color(0xffead6cf),
            //       onPressed: onUpdate,
            //       text: "Update Password",
            //       height: 36.h,
            //       textStyle: AppTextStyle.style(
            //           fontSize: 12.sp,
            //           fontWeight: FontWeight.w700,
            //           color: Colors.white
            //       ),
            //     )),
            //   ),
            // )
          ],
        )
      ],
    )
    );
  }
}
