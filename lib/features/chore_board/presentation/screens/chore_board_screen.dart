import 'package:alexavierhar_flutter/common/widgets/cuatom_app_bar.dart';
import 'package:alexavierhar_flutter/features/chore_board/controller/chore_board_controller.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/custom_drawer.dart';
import '../widgets/rooms_edit_alert.dart';
import 'room_tasks_screen.dart';
import '../widgets/new_cleaning_schedule1.dart';
import '../../../home_scope/widget/overview_widget.dart';
import '../../../home_scope/widget/rooms_widget.dart';
import '../widgets/room_shimmer_widget.dart';

class ChoreBoardScreen extends StatelessWidget {
  static const String routeName = '/chore_board_screen';

  ChoreBoardScreen({super.key});

  final choreBoardController = Get.find<ChoreBoardController>();
  final settingsController = Get.find<SettingsController>();

  @override
  Widget build(BuildContext context) {
    print("CHORE DEBUG: Role: ${settingsController.currentUserRole.value}");
    print("CHORE DEBUG: Access Map for Chore Board: ${settingsController.currentUserAccess['Chore Board']}");
    
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      drawer: MyCustomDrawer(),
      appBar: CustomAppBar(
        title: 'Chore Board',
        action: Obx(() {
          // Trigger reactivity
          settingsController.currentUserAccess.value;
          return GestureDetector(
            onTap: () {
              if (settingsController.hasAddAccess("Chore Board")) {
                showDialog(
                  context: context,
                  builder: (context) => NewCleaningSchedule1(),
                );
              } else {
                settingsController.showAddDeniedMessage();
              }
            },
            child: SvgPicture.asset(AppImages.taskIcn,),
          );
        }),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await choreBoardController.getAllChoresInfo();
        },
        child: Obx(() {
          if (!choreBoardController.isAllChoresLoading.value && choreBoardController.allChoresList.isEmpty) {
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Spacer(flex: 3),
                        Transform.translate(
                          offset: const Offset(-8, 0),
                          child: Image.asset(
                            AppImages.choresEmpty,
                            height: 100.h,
                            width: 100.w,
                          ),
                        ),
                        SizedBox(height: 14.h),
                        Text(
                          'Nothing to see here yet',
                          style: AppTextStyle.title18(),
                        ),
                        SizedBox(height: 9.h),
                        Text(
                          "No chores added . Tap '+' to create your first \n cleaning schedule and stay organised",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.style(
                            fontSize: 13.sp,
                            color: const Color(0xff121212).withValues(alpha: 0.6),
                          ),
                        ),
                        const Spacer(flex: 4),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Overview',
                    style: AppTextStyle.title18(),
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  Obx(() {
                    final overview = choreBoardController.overviewData;

                    final leastRoom = overview['least_clean_room'];

                    return OverviewWidget(
                      overviewName: 'House Cleanliness Score',
                      houseCleanlinessScore: overview['house_cleanliness_score'] ?? 0,
                      label: (overview['label'] ?? "unknown").toString(),
                      leastCleanRoom: leastRoom?['room_name'] ?? "N/A",
                      leastRoomPercent:
                          ((leastRoom?['room_cleanliness'] ?? 0) / 10)
                              .clamp(0.0, 1.0),
                    );
                  }),

                  SizedBox(
                    height: 28.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "All Rooms",
                        style: AppTextStyle.style(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff121212)),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              choreBoardController.sortRoomsByName();
                            },
                            child: Container(
                              height: 32.h,
                              width: 90.w,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(
                                    0xFFe9e5e2), // light background (adjust as needed)
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                   Text(
                                    "Sort",
                                    style: AppTextStyle.style(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(width: 8),

                                  Obx(() => Icon(
                                        choreBoardController.isAscending.value
                                            ? Icons.arrow_drop_down
                                            : Icons.arrow_drop_up,
                                        color: Colors.black,
                                        size: 20,
                                      ))
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Obx(() {
                    ///  Loading
                    if (choreBoardController.isAllChoresLoading.value) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 2,
                        itemBuilder: (_, __) => Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: RoomsShimmer(),
                        ),
                      );
                    }

                    ///  Empty
                    if (choreBoardController.allChoresList.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Transform.translate(
                                offset: const Offset(-8, 0),
                                child: Image.asset(
                                  AppImages.homeScopeAllProjectEmpty,
                                  height: 100.h,
                                  width: 100.w,
                                ),
                              ),
                              SizedBox(height: 14.h),
                              Text(
                                'No rooms yet',
                                style: AppTextStyle.title18(),
                              ),
                              SizedBox(height: 9.h),
                              Text(
                                "Tap '+' to create your first room and track \n cleaning schedule, tasks, and cleanliness score",
                                textAlign: TextAlign.center,
                                style: AppTextStyle.style(
                                  fontSize: 13.sp,
                                  color: const Color(0xff121212).withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    ///  Data Loaded
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: choreBoardController.allChoresList.length,
                      itemBuilder: (context, index) {
                        final chore = choreBoardController.allChoresList[index];
                        return Dismissible(
                          key: Key(chore.id.toString()),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 15),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: const Color(0xffE8D7D7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          confirmDismiss: (direction) async {
                            if (!settingsController.hasEditAccess("Chore Board")) {
                              settingsController.showEditDeniedMessage();
                              return false;
                            }
                            final confirm = await showDialog(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: Text(
                                    "Delete Room",
                                    style: AppTextStyle.title18(),
                                  ),
                                  content: Text(
                                    "Are you sure you want to delete this room? All data will be erased.",
                                    style: AppTextStyle.style(fontSize: 14.sp),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, false),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                );
                              },
                            );
                            if (confirm == true) {
                              await choreBoardController.deleteRoomDataInfo(roomId: chore.id);
                              return true;
                            }
                            return false;
                          },
                          onDismissed: (direction) {
                            choreBoardController.deleteRoomDataInfo(roomId: chore.id);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              onTap: () {
                                Get.toNamed(
                                  RoomTaskScreen.routeName,
                                  arguments: chore.id,
                                );
                              },
                              child: RoomsWidget(
                                roomName: chore.roomName ?? '',
                                taskCondition: chore.type ?? '',
                                taskLength: chore.totalTasks,
                                taskPercentage: "${chore.roomCleanliness ?? '0'}",
                                progressBarValue: chore.progressPercentage,
                                editButtonTap: () {
                                  if (settingsController.hasEditAccess("Chore Board")) {
                                    Get.dialog(
                                      RoomsEditAlert(chore: chore),
                                      barrierDismissible: false,
                                    );
                                  } else {
                                    settingsController.showEditDeniedMessage();
                                  }
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
