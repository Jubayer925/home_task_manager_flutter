

import 'package:alexavierhar_flutter/features/chore_board/data/models/chores_response_model.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/chore_board_controller.dart';



class RoomsEditAlert extends StatefulWidget {
  final ChoreModel chore;

  const RoomsEditAlert({super.key, required this.chore});

  @override
  State<RoomsEditAlert> createState() => _RoomsEditAlertState();
}

class _RoomsEditAlertState extends State<RoomsEditAlert> {
  final choreBoardController = Get.find<ChoreBoardController>();
  final roomNameController = TextEditingController();

  @override
  void initState() {
    super.initState();

    ///  set initial room name
    roomNameController.text = widget.chore.roomName ?? "";

    ///  auto select icon once
    final index = choreBoardController.roomDataList
        .indexWhere((icon) => icon.id == widget.chore.iconId);

    if (index != -1) {
      choreBoardController.selectedRoomIndex.value = index;
    }
  }

  @override
  void dispose() {
    roomNameController.dispose();
    super.dispose();
  }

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
        child: Stack(
          children: [

            /// ================= MAIN UI =================
            SingleChildScrollView(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    /// HEADER
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Edit Room",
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

                    /// Room Name
                    Text(
                      "Room Name",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),

                    SizedBox(height: 12.h),

                    CustomTextField(
                      hintText:
                      "e.g., Kitchen, Bathroom, Living Room",
                      controller: roomNameController,
                      height: 48.h,
                    ),

                    SizedBox(height: 18.h),

                    /// ICON TITLE
                    Text(
                      "Select Room Icon",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff121212),
                      ),
                    ),

                    SizedBox(height: 12.h),

                    /// ICON LIST
                    SizedBox(
                      height: 145.h,
                      width: double.infinity,
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.horizontal,
                        itemCount: choreBoardController
                            .roomDataList.length,
                        itemBuilder: (context, index) {
                          final room = choreBoardController
                              .roomDataList[index];

                          return Obx(() {
                            final isSelected =
                                choreBoardController
                                    .selectedRoomIndex.value ==
                                    index;

                            return Padding(
                              padding:
                              const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () {
                                  choreBoardController
                                      .selectedRoomIndex
                                      .value = index;
                                },
                                child: Container(
                                  height: 142.h,
                                  width: 124.w,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(8),
                                    border: Border.all(
                                      width:
                                      isSelected ? 2 : 1,
                                      color: isSelected
                                          ? const Color(
                                          0xff121212)
                                          : const Color(
                                          0xfff0f0f0),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                        const BorderRadius.only(
                                          topLeft:
                                          Radius.circular(8),
                                          topRight:
                                          Radius.circular(8),
                                        ),
                                        child: Image.asset(
                                          AppImages.bedroom,
                                          height: 104.h,
                                          width:
                                          double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: Text(
                                            room.title ??
                                                "N/A",
                                            style:
                                            AppTextStyle
                                                .style(
                                              fontSize:
                                              12.sp,
                                              fontWeight:
                                              FontWeight
                                                  .w400,
                                              color: const Color(
                                                  0xff121212),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          });
                        },
                      ),
                    ),

                    SizedBox(height: 30.h),

                    /// BUTTON
                    CustomElevatedButton(
                      onPressed: choreBoardController
                          .isLoadingUpdateRoom.value
                          ? null
                          : () async {
                        final selectedIndex =
                            choreBoardController
                                .selectedRoomIndex
                                .value;

                        final selectedIcon =
                        selectedIndex != -1
                            ? choreBoardController
                            .roomDataList[
                        selectedIndex]
                            : null;

                        final roomName =
                        roomNameController.text
                            .trim();

                        if (selectedIcon == null) {
                          Get.snackbar(
                              "Error",
                              "Please select a room icon");
                          return;
                        }

                        if (roomName.isEmpty) {
                          Get.snackbar("Error",
                              "Room name required");
                          return;
                        }

                        await choreBoardController
                            .updateChoreRoomData(
                          choresId:
                          widget.chore.id,
                          roomName: roomName,
                          selectedRoomIconId:
                          selectedIcon.id!,
                        );
                      },
                      text: 'Edit Room',
                      height: 36.h,
                    ),

                    SizedBox(height: 15.h),
                  ],
                )),
              ),
            ),

            /// ================= LOADER OVERLAY =================
            Obx(() {
              if (!choreBoardController.isLoadingUpdateRoom.value) {
                return const SizedBox();
              }

              return Positioned.fill(
                child: Container(
                  color: Colors.black.withValues(alpha: .15),
                  child:  Center(
                    child: CircularProgressIndicator(color: AppColors.btnColor,),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}










