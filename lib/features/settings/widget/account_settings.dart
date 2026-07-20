import 'dart:io';
import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/features/settings/widget/settings_container.dart';
import 'package:alexavierhar_flutter/features/settings/widget/shimmer_circle_widget.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../common/widgets/custom_info_widget.dart';
import '../../../util/text_style/app_text_style.dart';

class AccountSettings extends StatelessWidget {
  final VoidCallback onUpload;
  final VoidCallback onRemove;
  final SettingsController controller;

  const AccountSettings({
    super.key,
    required this.controller,
    required this.onUpload,
    required this.onRemove,
  });


  @override
  Widget build(BuildContext context) {
    return SettingsContainer(
        title: "Account Settings",
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Obx(() {
              if (controller.isProfileLoading.value) {
                return ShimmerCircle(size: 70.h);
              }

              if (controller.selectedImage.value != null) {
                return ClipOval(
                  child: Image.file(
                    File(controller.selectedImage.value!.path),
                    height: 70.h,
                    width: 70.w,
                    fit: BoxFit.cover,
                  ),
                );
              }

              if (controller.avatarUrl.value.isNotEmpty) {
                return ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: AppConstants.baseUrl + controller.avatarUrl.value,
                    height: 70.h,
                    width: 70.w,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => ShimmerCircle(size: 70.h),
                    errorWidget: (context, url, error) => Image.asset(
                      AppImages.profilePic,
                      height: 70.h,
                      width: 70.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              }

              return ClipOval(
                child: Image.asset(
                  AppImages.profilePic,
                  height: 70.h,
                  width: 70.w,
                  fit: BoxFit.cover,
                ),
              );
            }),


            SizedBox(
              height: 15.h,
            ),
            Text(
              "Profile Picture",
              style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff121212)),
            ),
            SizedBox(
              height: 8.h,
            ),

            Row(
              children: [
                GestureDetector(
                  onTap: onUpload,
                  child: Container(
                    height: 27.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Color(0xff121212)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 13),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            AppImages.uploadImage,
                            height: 14.h,
                            width: 14.w,
                          ),
                          SizedBox(
                            width: 6.w,
                          ),
                          Text(
                            "Upload Image",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    height: 27.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: Colors.transparent,
                        border: Border.all(width: 1, color: Color(0xffe2e2e2))),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 13),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            AppImages.removeImage,
                            height: 14.h,
                            width: 14.w,
                          ),
                          SizedBox(
                            width: 6.w,
                          ),
                          Text(
                            "Remove",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff000d19)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 8.h,
            ),
            Text(
              "We support PNGs, JPEGs under 10MB",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff666e75)),
            ),
            SizedBox(
              height: 18.h,
            ),
            Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xffdcdcdc),
            ),
            SizedBox(
              height: 18.h,
            ),
            //===================== Full name =================================
            SameTxt(title: "Full Name"),
            SizedBox(
              height: 8.h,
            ),
            SizedBox(
              height: 40.h,
              child: CustomTextField(
                hintText: "Your name",
                controller: controller.fullNameController,
                height: 48.h,
              ),
            ),
            SizedBox(
              height: 15.h,
            ),


            //===================== Full name =================================
            SameTxt(title: "Email Address"),
            SizedBox(
              height: 8.h,
            ),
            SizedBox(
              height: 40.h,
              child: CustomTextField(
                read: true,
                hintText: "Email Address",
                controller: controller.emailController,
                height: 40.h,
              ),
            ),
            SizedBox(
              height: 15.h,
            ),



            //===================== House name =================================
            Row(
              children: [
                SameTxt(title: "House Name"),
                // SizedBox(width: 8.w,),
                // CustomInfoWidget(text: 'If you selected an incorrect home address, please update it.',offset: Offset(20, 20),),
              ],
            ),
            SizedBox(
              height: 8.h,
            ),

            SizedBox(
              height: 40.h,
              child: CustomTextField(
                read: false,
                hintText: "House Name",
                controller: controller.houseController,
                height: 40.h,
              ),
            ),


            SizedBox(
              height: 15.h,
            ),


            Row(
              children: [
                SameTxt(title: "House Address"),
                SizedBox(width: 8.w,),
                CustomInfoWidget(
                  text: 'Updating your address will impact the Equity Insight data. Address changes are limited to once per month.',
                  offset: Offset(20, 20),
                ),
              ],
            ),

            // SameTxt(title: "House Address"),
            SizedBox(
              height: 8.h,
            ),

            TapRegion(
              onTapOutside: (event) {
                if (controller.addressSuggestions.isNotEmpty) {
                  controller.addressSuggestions.clear();
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 40.h,
                    child: CustomTextField(
                      hintText: "Your House Address",
                      controller: controller.houseAddressController,
                      height: 40.h,
                      onChanged: (val) => controller.fetchAddressSuggestions(val),
                    ),
                  ),
                  Obx(() => controller.addressSuggestions.isNotEmpty
                      ? Padding(
                    padding: EdgeInsets.only(top: 4.h),
                    child: Material(
                      elevation: 8,
                      borderRadius: BorderRadius.circular(10.r),
                      color: Colors.white,
                      child: Container(
                        constraints: BoxConstraints(maxHeight: 250.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: const Color(0xffCFDBD5)),
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: controller.addressSuggestions.length,
                          itemBuilder: (context, index) {
                            final suggestion = controller.addressSuggestions[index];
                            return ListTile(
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
                              title: Text(
                                suggestion['label'] ?? "",
                                style: AppTextStyle.body14(),
                              ),
                              onTap: () {
                                controller.selectAddress(suggestion);
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  )
                      : const SizedBox.shrink()),
                ],
              ),
            ),


          ],
        ));
  }
}

class SameTxt extends StatelessWidget {
  final String title;
  const SameTxt({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyle.style(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xff121212),
      ),
    );
  }
}