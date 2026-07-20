import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/features/settings/data/model/access_memberlist_model.dart';
import 'package:alexavierhar_flutter/features/settings/widget/settings_container.dart';
import 'package:alexavierhar_flutter/features/settings/widget/shimmer_circle_widget.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../util/text_style/app_text_style.dart';


class ManageAccess extends StatelessWidget {
  final VoidCallback onAdd;
  final Function(Datum) onEdit;
  final Function(dynamic) onDelete;
  final SettingsController controller;

  const ManageAccess({
    super.key, 
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SettingsContainer(
      title: "Manage Access", 
      child: Obx(() {
        if (controller.isMemberListLoading.value) {
          return Column(
            children: List.generate(3, (index) => _buildShimmerItem()),
          );
        }

        final members = controller.memberListModel.value?.data ?? [];

        return Column(
          children: [
            if (members.isNotEmpty)
              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: members.length,
                itemBuilder: (context, index) {
                  final member = members[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ClipOval(
                              child: member.avatar != null && member.avatar!.isNotEmpty
                                  ? Image.network(
                                      member.avatar!.startsWith('http') 
                                          ? member.avatar! 
                                          : "${AppConstants.baseUrl}/${member.avatar!}",
                                      height: 36.h,
                                      width: 36.w,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Image.asset(
                                        AppImages.profilePic,
                                        height: 36.h,
                                        width: 36.w,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Image.asset(
                                      AppImages.profilePic,
                                      height: 36.h,
                                      width: 36.w,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  member.email ?? "Unknown Member",
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff000d19),
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Row(
                                  children: [
                                    Text(
                                      member.accessLabel ?? "Member",
                                      style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xff000d19),
                                      ),
                                    ),
                                    Text(
                                      " • ",
                                      style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xffcbcbcb),
                                      ),
                                    ),
                                    Text(
                                      member.status ?? "",
                                      style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: member.status?.toLowerCase() == 'active' 
                                            ? const Color(0xff6F913D) 
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => onEdit(member),
                              child: SvgPicture.asset(
                                AppImages.penLine,
                                height: 18.h,
                                width: 18.w,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            GestureDetector(
                              onTap: () => onDelete(member.id),
                              child: Obx(() => controller.deletingMemberId.value == member.id
                                ? SizedBox(
                                    height: 18.h,
                                    width: 18.w,
                                    child: const CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : SvgPicture.asset(
                                    AppImages.crossDelete,
                                    height: 18.h,
                                    width: 18.w,
                                  )),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            if (members.isNotEmpty) SizedBox(height: 12.h),
            GestureDetector(
              onTap: onAdd,
              child: Container(
                height: 35.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: const Color(0xfff1f1f1),
                ),
                child: DottedBorder(
                  options: const RoundedRectDottedBorderOptions(
                    dashPattern: [8, 8],
                    strokeWidth: 1,
                    radius: Radius.circular(8),
                    color: Color(0xff121212),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add, size: 15, color: Colors.black),
                        SizedBox(width: 7.w),
                        Text(
                          "Add New Member",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff121212),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildShimmerItem() {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          const ShimmerCircle(size: 36),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(height: 14),
                SizedBox(height: 4.h),
                const ShimmerBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}