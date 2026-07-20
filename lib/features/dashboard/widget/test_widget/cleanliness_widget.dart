import 'package:alexavierhar_flutter/features/chore_board/controller/chore_board_controller.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../chore_board/presentation/screens/chore_board_screen.dart';
import 'dashboard_container.dart';

class CleanlinessWidget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  CleanlinessWidget({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  final choresBordController = Get.find<ChoreBoardController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (choresBordController.isAllChoresLoading.value) {
        return CleanlinessShimmer(height: showAction ? 240.h : 180.h);
      }

      final overview = choresBordController.overviewData;

      final bool isEmpty = choresBordController.overviewData.isEmpty;

      if (isEmpty) {
        if (showAction) {
          return SizedBox(
            height: 240.h,
            child: DashboardContainer(
              title: "House\nCleanliness",
              chip: "Chore Board",
              onAction: onAction,
              isAdded: isAdded,
              showAction: true,
              showChip: showChip,
              child: EmptyDashboardCard(
                // title: 'Add chores to see your cleanliness score',
                buttonText: 'Set Up Chores',
                onTap: onAction,
                showAction: true,
                isCompact: false,
                isWithinContainer: true,
              ),
            ),
          );
        } else {
          return SizedBox(
            height: 180.h,
            child: EmptyDashboardCard(
              title: 'Add chores to see your cleanliness score',
              buttonText: 'Set Up Chores',
              onTap: onAction,
            ),
          );
        }
      }

      num score = overview["house_cleanliness_score"] ?? 0;
      final String status = overview["label"] ?? "";

      return GestureDetector(
         onTap: (){
           if (!choresBordController.overviewData.isEmpty) {
             Get.toNamed(ChoreBoardScreen.routeName);
           }

         },
        child: SizedBox(
          height: showAction ? 240.h : 180.h,
          child: HouseCleanlinessContainer(
            score: score,
            status: status,
            onAction: onAction,
            isAdded: isAdded,
            showAction: showAction,
            showChip: showChip,
          ),
        ),
      );
    });
  }
}

class EmptyDashboardCard extends StatelessWidget {
  final String? title;
  final String buttonText;
  final VoidCallback? onTap;
  final bool isWithinContainer;
  final bool showAction;
  final bool isCompact;


  const EmptyDashboardCard({
    super.key,
    this.title,
    required this.buttonText,
    this.onTap,
    this.isWithinContainer = false,
    this.showAction = true,
    this.isCompact = false,

  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(15.r),
        dashPattern: const [8, 4],
        color: const Color(0xffCFCFCF),
        strokeWidth: 1.3,
      ),
      child: Container(
          height: isWithinContainer
              ? (isCompact ? 120.h : 160.h)
              : 180.h,
        // height: isWithinContainer ? double.infinity : 180.h,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: isWithinContainer ? Colors.transparent : const Color(0xffF6F6F6),
          borderRadius: BorderRadius.circular(15.r),
        ),

          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null && title!.isNotEmpty)
                  Text(
                    title!,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff333333),
                    ),
                  ),

                if (title != null && title!.isNotEmpty) SizedBox(height: 16.h),

                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xffD0D0D0),
                      ),
                    ),
                    child: Text(
                      buttonText,
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )

      ),
    );
  }
}


class CleanlinessShimmer extends StatelessWidget {
  final double? height;
  const CleanlinessShimmer({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        height: height ?? 180.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
        ),
      ),
    );
  }
}