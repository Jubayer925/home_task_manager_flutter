import 'package:alexavierhar_flutter/common/widgets/custom_snackber.dart';
import 'package:alexavierhar_flutter/features/chore_board/controller/chore_board_controller.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'new_cleaning_schedule2.dart';

class NewCleaningSchedule1 extends StatefulWidget {
  const NewCleaningSchedule1({super.key});

  @override
  State<NewCleaningSchedule1> createState() => _NewCleaningSchedule1State();
}

class _NewCleaningSchedule1State extends State<NewCleaningSchedule1> {
  final choreBoardController = Get.find<ChoreBoardController>();
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// HEADER
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "New Cleaning Schedule",
                          style: AppTextStyle.style(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xff121212),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: SvgPicture.asset(
                            AppImages.crossSvg,
                            height: 24.h,
                            width: 24.h,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25.h),

                    Row(
                      children: [
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 4.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Rooms",
                              style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff121212),
                              ),
                            ),
                          ],
                        )),
                        SizedBox(width: 10.w),
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 4.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  color: Color(0xffd9d9d9)),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Tasks",
                              style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff717171),
                              ),
                            ),
                          ],
                        )),
                        SizedBox(width: 10.w),
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 4.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(2),
                                  color: Color(0xffd9d9d9)),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Review",
                              style: AppTextStyle.style(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xff717171),
                              ),
                            ),
                          ],
                        ))
                      ],
                    ),

                    SizedBox(height: 30.h),
                    Text(
                      "Add Rooms",
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(height: 18.h),

                    Text(
                      "Room Name",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(height: 12.h),

                    /// Room name controller
                    CustomTextField(
                      hintText: "e.g., Kitchen, Bathroom, Living Room",
                      controller: choreBoardController.roomNameController,
                      height: 48.h,
                    ),
                    Obx(() {
                      return choreBoardController.showRoomNameWarning.value
                          ? Text(
                              "Your room name is empty",
                              style:
                                  TextStyle(color: Colors.red, fontSize: 12.sp),
                            )
                          : SizedBox.shrink();
                    }),
                    SizedBox(height: 18.h),
                    Text(
                      "Select Room Icon",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(height: 12.h),

                    /// Selected Room Icon
                    SizedBox(
                      height: 145.h,
                      width: double.infinity,
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.horizontal,
                        itemCount: choreBoardController.roomDataList.length,
                        itemBuilder: (context, index) {
                          final room = choreBoardController.roomDataList[index];

                          // Wrap only the container that depends on observables
                          return Obx(() {
                            final isSelected =
                                choreBoardController.selectedRoomIndex.value ==
                                    index;
                            final showWarning =
                                choreBoardController.showRoomIconWarning.value;

                            return Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () {
                                  choreBoardController.selectedRoomIndex.value =
                                      index;
                                  choreBoardController
                                      .showRoomIconWarning.value = false;
                                },
                                child: Container(
                                  height: 142.h,
                                  width: 124.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      width: isSelected ? 2 : 1,
                                      color: isSelected
                                          ? Color(0xff121212)
                                          : showWarning
                                              ? Colors.red
                                              : Color(0xfff0f0f0),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(8),
                                            topRight: Radius.circular(8)),

                                        child: Image.network(room.iconUrl!,
                                            width: double.infinity,
                                            fit: BoxFit.cover, loadingBuilder:
                                                (context, child,
                                                    loadingProgress) {
                                          if (loadingProgress == null)
                                            return child;

                                          return Shimmer.fromColors(
                                            baseColor: Colors.grey.shade300,
                                            highlightColor:
                                                Colors.grey.shade100,
                                            child: Container(
                                              height: 104.h,
                                              width: double.infinity,
                                              color: Colors.white,
                                            ),
                                          );
                                        }, errorBuilder:
                                                (context, error, stackTrace) {
                                          return SizedBox(
                                            height: 104.h,
                                            child: const Center(
                                              child: Icon(Icons.broken_image),
                                            ),
                                          );
                                        }),

                                        // child: Image.asset(
                                        //   AppImages.bedroom,
                                        //   height: 104.h,
                                        //   width: double.infinity,
                                        //   fit: BoxFit.cover,
                                        // ),
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: Text(
                                            room.title ?? 'N/A',
                                            style: AppTextStyle.style(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xff121212),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          });
                        },
                      ),
                    ),
                    Obx(() {
                      return choreBoardController.showRoomIconWarning.value
                          ? Text(
                              "Please select a room icon",
                              style:
                                  TextStyle(color: Colors.red, fontSize: 12.sp),
                            )
                          : SizedBox.shrink();
                    }),
                    SizedBox(height: 20.h),

                    /// Add Room button
                    CustomElevatedButton(
                      backgroundColor: const Color(0xfff2e6e2),
                      onPressed: () async {
                        final name =
                            choreBoardController.roomNameController.text.trim();
                        final selectedIndex =
                            choreBoardController.selectedRoomIndex.value;

                        // reset warnings
                        choreBoardController.showRoomNameWarning.value = false;
                        choreBoardController.showRoomIconWarning.value = false;

                        // validation
                        if (name.isEmpty) {
                          choreBoardController.showRoomNameWarning.value = true;
                          return;
                        }

                        if (selectedIndex == -1) {
                          choreBoardController.showRoomIconWarning.value = true;
                          return;
                        }

                        // selected icon
                        final selectedIcon =
                            choreBoardController.roomDataList[selectedIndex];
                        final iconId = selectedIcon.id ?? 0;

                        // ✅ ADD ROOM (API + LOCAL)
                        final createdRoom =
                            await choreBoardController.addNewRoomInfo(
                          iconId: iconId,
                          roomName: name,
                        );

                        // ✅ UI RESET (NO API FETCH)
                        choreBoardController.roomNameController.clear();
                        choreBoardController.selectedRoomIndex.value = -1;
                      },
                      text: 'Add Room',
                      textColor: const Color(0xff121212),
                      height: 36.h,
                    ),

                    SizedBox(height: 25.h),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: Color(0xffe6e6e6),
                    ),
                    SizedBox(height: 25.h),

                    if (choreBoardController.roomNameList.isNotEmpty)
                      Text(
                        "Added Rooms (${choreBoardController.roomNameList.length})",
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                    SizedBox(height: 12.h),
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: choreBoardController.roomNameList.length,
                      itemBuilder: (context, index) {
                        final room = choreBoardController.roomNameList[index];
                        final color = choreBoardController.getRoomColor(index);
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Container(
                            height: 45.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(width: 1, color: color),
                              color: color.withValues(alpha: 0.1),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: double.infinity,
                                        width: 4,
                                        decoration: BoxDecoration(
                                          color: color,
                                          borderRadius:
                                              BorderRadius.circular(2),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(
                                        room.roomName ?? 'N/A',
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ],
                                  ),
                                  GestureDetector(
                                      onTap: () {
                                        choreBoardController
                                            .deleteRoomLocal(room.id ?? 0);
                                      },
                                      child: SvgPicture.asset(
                                        AppImages.crossDelete,
                                        height: 20.h,
                                        width: 20.w,
                                      ))
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 30.h),

                    /// Continue Button
                    CustomElevatedButton(
                      onPressed: () {
                        if (choreBoardController.roomNameList.length >= 1) {
                          showDialog(
                            context: context,
                            builder: (context) => NewCleaningSchedule2(),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text("Please add at least one room"),
                              backgroundColor: Colors.red,
                              behavior: SnackBarBehavior.floating,
                              margin: EdgeInsets.only(
                                bottom: MediaQuery.of(context).size.height - 150,
                                left: 20,
                                right: 20,
                              ),
                            ),
                          );
                        }
                      },
                      text: 'Continue',
                      height: 36.h,
                    ),
                    SizedBox(height: 5.h),
                  ],
                )),
          ),
        ),
      ),
    );
  }
}
