import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/vault_controller.dart';
import 'custom_check_box.dart';




class ReminderWidget extends StatelessWidget {
  const ReminderWidget({
    super.key,
    required this.controller,
  });

  final VaultController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xfffaf5f4),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(width: 1, color: Color(0xffede9e8)),
      ),
      child: Padding(
        padding: EdgeInsets.all(15.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [

                CustomCheckBox19(
                  value: controller.isThirtyChecked,
                  onChanged: () {
                    controller.selectReminder(ReminderType.thirtyDays);
                  },
                ),



                SizedBox(width: 8.w),
                Text(
                  "Add 30 Day Reminder",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                CustomCheckBox19(
                  value: controller.isCustomChecked,
                  onChanged: () {
                    controller.selectReminder(ReminderType.custom);
                  },
                ),

                SizedBox(width: 8.w),
                Text(
                  "Custom reminder",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Container(
                  height: 32.h,
                  width: 75.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: DropdownButtonHideUnderline(
                    child: Obx(() => DropdownButton<int>(
                      value: controller.selectedValue.value,
                      isExpanded: true,
                      icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: Colors.black),
                      items: List.generate(
                        20,
                            (index) => DropdownMenuItem(
                          value: index + 1,
                          child: Text(
                            "${index + 1}",
                            style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ),
                      ),
                      onChanged: controller.selectedReminderType.value == ReminderType.custom
                          ? (value) {
                        controller.selectedValue.value = value!;
                      }
                          : null, /// <<< CHANGE HERE: disable dropdown if 30-day selected
                    )),
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  "days before expiry",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



