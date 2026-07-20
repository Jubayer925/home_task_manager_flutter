import 'package:alexavierhar_flutter/features/chore_board/controller/chore_board_controller.dart';
import 'package:alexavierhar_flutter/features/chore_board/presentation/widgets/new_cleaning_schedule1.dart';
import 'package:alexavierhar_flutter/features/dashboard/widget/test_widget/cleanliness_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:alexavierhar_flutter/features/chore_board/presentation/screens/chore_board_screen.dart';
import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import '../../../../util/text_style/app_text_style.dart';

class RoomCleanlinessBreakdownCustomizeDashboardWidget extends StatelessWidget {
  final VoidCallback? onAction;
  final bool isAdded;
  final bool showAction;
  final bool showChip;

  const RoomCleanlinessBreakdownCustomizeDashboardWidget({
    super.key,
    this.onAction,
    this.isAdded = true,
    this.showAction = true,
    this.showChip = true,
  });

  @override
  Widget build(BuildContext context) {
    final choreController = Get.find<ChoreBoardController>();

    return Obx(() {
      if (choreController.isAllChoresLoading.value) {
        return const CleanlinessShimmer();
      }

      final chores = choreController.allChoresList;
      final bool isEmpty = chores.isEmpty;

      if (isEmpty) {
        if (showAction) {
          // CUSTOMIZE VIEW EMPTY STATE
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: const Color(0xffF4F4F4),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xff6C8E3D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Room Cleanliness Breakdown",
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: onAction,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xff6C8E3D),
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(5.w),
                        child: Icon(
                          isAdded ? Icons.remove : Icons.add,
                          color: Colors.white,
                          size: 18.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                EmptyDashboardCard(
                  buttonText: 'Add Chores',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => const NewCleaningSchedule1(),
                    );
                  },
                  showAction: true,
                  isCompact: true,
                  isWithinContainer: true,
                ),
              ],
            ),
          );
        } else {
          // DASHBOARD VIEW EMPTY STATE
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Room Cleanliness Breakdown",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff4A4A4A),
                  ),
                ),
                SizedBox(height: 10.h),
                EmptyDashboardCard(
                  title: 'Track room cleanliness by adding chores',
                  buttonText: 'Add Chores',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => const NewCleaningSchedule1(),
                    );
                  },
                ),
              ],
            ),
          );
        }
      }

      // DATA STATE
      if (!showAction) {
        // DASHBOARD VIEW
        return GestureDetector(
          onTap: () {
            Get.toNamed(ChoreBoardScreen.routeName);
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Room Cleanliness Breakdown",
                style: AppTextStyle.style(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4A4A4A),
                ),
              ),
              SizedBox(height: 10.h),
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 220.h),
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: chores.length,
                  itemBuilder: (context, index) {
                    final chore = chores[index];
                    final score = chore.roomCleanliness ?? 0;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 14.h),
                      child: _roomItem(
                        room: chore.roomName ?? "N/A",
                        status: _getStatusLabel(score),
                        progress: score.toDouble(),
                        color: _getStatusColor(score),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ));
      }

      // CUSTOMIZE VIEW
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: const Color(0xffF4F4F4),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xff6C8E3D)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Room Cleanliness Breakdown",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                /// ACTION BUTTON
                GestureDetector(
                  onTap: onAction,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xff6C8E3D),
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(5.w),
                    child: Icon(
                      isAdded ? Icons.remove : Icons.add,
                      color: Colors.white,
                      size: 18.sp,
                    ),
                  ),
                ),
              ],
            ),

            if (showChip) SizedBox(height: 6.h),

            if (showChip)

              /// CHIP
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xffEAEAEA),
                  border: Border.all(color: const Color(0xffD0D0D0)),
                ),
                child: Text(
                  "Chore Board",
                  style: AppTextStyle.style(fontSize: 11.sp),
                ),
              ),

            SizedBox(height: 12.h),

            /// INNER CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: const Color(0xffF7F7F7),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 220.h),
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: chores.length,
                  itemBuilder: (context, index) {
                    final chore = chores[index];
                    final score = chore.roomCleanliness ?? 0;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 14.h),
                      child: _roomItem(
                        room: chore.roomName ?? "N/A",
                        status: _getStatusLabel(score),
                        progress: score.toDouble(),
                        color: _getStatusColor(score),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  String _getStatusLabel(num score) {
    if (score < 4) return "Needs Work!";
    if (score < 8) return "Getting There";
    return "Spotless";
  }

  Color _getStatusColor(num score) {
    if (score < 4) return Colors.black;
    if (score < 8) return const Color(0xffB07A59);
    return const Color(0xff6C8E3D);
  }

  Widget _roomItem({
    required String room,
    required String status,
    required double progress,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              room,
              style: AppTextStyle.style(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: _statusBg(status),
              ),
              child: Text(
                status,
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  color: _statusText(status),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        HomeProgressBar(
          completeValue: progress,
          mainValue: 10,
          height: 8,
          width: double.infinity,
          backgroundColor: const Color(0xffE3E3E3),
          progressColors: const [Color(0xFF121212), Color(0xFF121212)],
        ),
      ],
    );
  }

  Color _statusBg(String status) {
    switch (status) {
      case "Needs Work!":
        return const Color(0xffFDE7E5);
      case "Getting There":
        return const Color(0xffF3E2D6);
      case "Spotless":
        return const Color(0xffE4ECD9);
      default:
        return Colors.grey.shade200;
    }
  }

  Color _statusText(String status) {
    switch (status) {
      case "Needs Work!":
        return const Color(0xffE74C3C);
      case "Getting There":
        return const Color(0xffB07A59);
      case "Spotless":
        return const Color(0xff6C8E3D);
      default:
        return Colors.black;
    }
  }
}

