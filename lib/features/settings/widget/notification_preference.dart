import 'package:alexavierhar_flutter/features/settings/widget/settings_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:flutter/cupertino.dart';

import '../controller/settings_controller.dart';

class NotificationPreference extends StatelessWidget {
  const NotificationPreference({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();

    return Obx(() {
      final isSubUser = controller.currentUserRole.value == 'sub-user' || 
                       controller.currentUserRole.value == 'sub user';

      return SettingsContainer(
        title: "Notification Preferences",
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ===== NORMAL ITEMS =====
            _buildSwitch("App Updates", controller.appUpdates),
            
            if (!isSubUser) ...[
              _buildSwitch("Family Access Changes", controller.familyAccessChanges),
              _buildSwitch("Subscription Reminders", controller.subscriptionReminders),
            ],
            
            _buildSwitch("Security Alerts", controller.securityAlerts),
            _buildSwitch("Promotional Offers", controller.promotionalOffers),

            SizedBox(height: 20.h),

            /// ===== DIVIDER =====
            Divider(thickness: 1, color: Color(0xffE6EAF0)),

            SizedBox(height: 12.h),

            /// ===== EXPAND HEADER =====
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: controller.toggleExpand,
                        child: Icon(
                          controller.isFeatureExpanded.value
                              ? Icons.keyboard_arrow_down
                              : Icons.keyboard_arrow_right,
                          size: 20.sp,
                          color: Color(0xff6F7C8E),
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          "Specific Feature Notifications",
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff121212),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Transform.scale(
                  scale: 0.80,
                  child: CupertinoSwitch(
                    value: controller.isFeatureEnabled.value,
                    onChanged: controller.toggleFeatureAll,
                    activeTrackColor: CupertinoColors.systemBlue,
                    inactiveTrackColor: CupertinoColors.systemGrey,
                  ),
                )
              ],
            ),

            /// ===== CHILD LIST =====
            if (controller.isFeatureExpanded.value) 
              Padding(
                padding: EdgeInsets.only(left: 26.w, top: 12.h),
                child: Column(
                  children: controller.featureToggles.keys.where((key) {
                    if (isSubUser) {
                      final access = controller.currentUserAccess[key];
                      return access?["viewing"] == true;
                    }
                    return true;
                  }).map((key) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 14.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            key,
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff6F7C8E),
                            ),
                          ),
                          Transform.scale(
                            scale: 0.80,
                            child: CupertinoSwitch(
                              value: controller.featureToggles[key]!.value,
                              activeTrackColor: CupertinoColors.systemBlue,
                              inactiveTrackColor: CupertinoColors.systemGrey,
                              onChanged: (val) {
                                controller.toggleFeature(key, val);
                              },
                            ),
                          )
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

            SizedBox(height: 20.h),

            /// ===== FOOTER TEXT =====
            Text(
              "Tip: You'll always receive essential security notifications to keep you informed and protected.",
              style: AppTextStyle.style(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff6F7C8E),
              ),
            ),
          ],
        ),
      );
    });
  }

  ///  reusable row
  Widget _buildSwitch(String title, RxBool value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.h),
      child: Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyle.style(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff121212),
            ),
          ),
          Transform.scale(
            scale: 0.80,
            child: CupertinoSwitch(
              value: value.value,
              onChanged: (val) {
                value.value = val;
                Get.find<SettingsController>().allNotificationPreference();
              },
              activeTrackColor: CupertinoColors.systemBlue,
              inactiveTrackColor: CupertinoColors.systemGrey,
            ),
          )
        ],
      )),
    );
  }
}


