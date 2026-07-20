import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:alexavierhar_flutter/features/wattsave/controller/watt_save_controller.dart';
import 'package:alexavierhar_flutter/features/wattsave/widget/add_reading_dialogue.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../wattsave/screen/wattsave_screen.dart';
import 'dashboard_container.dart';

class EnergyWidget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const EnergyWidget({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WattSaveController>();
    return Obx(() {
      final isLoading = controller.isDashboardLoading.value;
      final usage = controller.wattSaveDashBordModel.value?.data?.usageCard;

      if (isLoading) {
        return CleanlinessShimmer(height: showAction == false ? 126.h : 190.h);
      }

      final bool isEmpty = (usage == null || usage.value == null || usage.value!.isEmpty);

      if (isEmpty) {
        if (showAction) {
          return SizedBox(
            height: 190.h,
            child: DashboardContainer(
              title: "Energy Usage",
              chip: "WattSave",
              onAction: onAction,
              isAdded: isAdded,
              showAction: true,
              showChip: showChip,
              child: EmptyDashboardCard(
                buttonText: 'Add Readings',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddReadingDialogue(),
                  );
                },
                showAction: true,
                isCompact: true,
                isWithinContainer: true,
              ),
            ),
          );
        } else {
          return SizedBox(
            height: 126.h,
            child: EmptyDashboardCard(
              title: 'Add your monthly energy readings',
              buttonText: 'Add Readings',
              isCompact: true,
              isWithinContainer: true,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const AddReadingDialogue(),
                );
              },
            ),
          );
        }
      }

      return GestureDetector(
        onTap: () {
          if (!isEmpty) {
            Get.toNamed(WattSaveScreen.routeName);
          }
        },
        child: SizedBox(
          height: showAction == false ? 126.h : 190.h,
          child: DashboardContainer(
            title: "Energy Usage",
            chip: "WattSave",
            onAction: onAction,
            isAdded: isAdded,
            showAction: showAction,
            showChip: showChip,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      "${usage.percentage ?? ''}",
                      style: AppTextStyle.style(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: usage.isHigher == true
                            ? Colors.red
                            : Colors.green,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      usage.isHigher == true
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      color: usage.isHigher == true
                          ? Colors.red
                          : Colors.green,
                      size: 22.sp,
                    ),

                  ],
                ),

                // Text(
                //   "${usage.isHigher == true ? '↑' : '↓'} ${usage.percentage ?? ''}",
                //   style: AppTextStyle.style(
                //       fontSize: 22.sp, fontWeight: FontWeight.w700),
                // ),
                Text.rich(
                  TextSpan(
                    text: "Current Usage: ",
                    style: AppTextStyle.style(
                      fontSize: 11.sp,
                      color: const Color(0xff8A8A8A),
                    ),
                    children: [
                      TextSpan(
                        text: "${usage.value ?? ''}",
                        style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
