import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/settings_controller.dart';
import 'settings_container.dart';

class UserAccessSettings extends StatelessWidget {
  final SettingsController controller;
  const UserAccessSettings({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SettingsContainer(
      title: "Your Access & Permissions",
      child: Obx(() {
        if (controller.isAccessListLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final accessMap = controller.currentUserAccess;
        if (accessMap.isEmpty) {
          return Text(
            "No specific feature access granted yet.",
            style: AppTextStyle.style(fontSize: 14.sp, color: Colors.grey),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: accessMap.entries.map((entry) {
            final module = entry.key;
            final permissions = entry.value;
            final canView = permissions["viewing"] ?? false;
            final canEdit = permissions["editing"] ?? false;

            if (!canView) return const SizedBox.shrink();

            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    module,
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff121212),
                    ),
                  ),
                  Row(
                    children: [
                      _buildPermissionBadge("View", true),
                      if (canEdit) ...[
                        SizedBox(width: 8.w),
                        _buildPermissionBadge("Edit", true),
                      ],
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        );
      }),
    );
  }

  Widget _buildPermissionBadge(String label, bool active) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: active ? const Color(0xffF1F8E9) : const Color(0xffF5F5F5),
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
          color: active ? const Color(0xffC5E1A5) : const Color(0xffE0E0E0),
        ),
      ),
      child: Text(
        label,
        style: AppTextStyle.style(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: active ? const Color(0xff33691E) : const Color(0xff9E9E9E),
        ),
      ),
    );
  }
}
