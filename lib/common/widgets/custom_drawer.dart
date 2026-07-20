import 'package:alexavierhar_flutter/features/auth/controller/logout_controller.dart';
import 'package:alexavierhar_flutter/features/community/presentation/community_screen.dart';
import 'package:alexavierhar_flutter/features/dashboard/screens/dashboard_screen.dart';
import 'package:alexavierhar_flutter/features/equity_insight/controller/drawer_controller.dart';
import 'package:alexavierhar_flutter/features/equity_insight/screen/equity_insight_screen.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/screens/family_flow_calender_screen.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/controller/subscription_controller.dart';
import 'package:alexavierhar_flutter/features/the_vault/presentation/screens/the_vault_screen.dart';
import 'package:alexavierhar_flutter/features/wattsave/screen/wattsave_screen.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../features/chore_board/presentation/screens/chore_board_screen.dart';
import '../../features/home_scope/presentation/home_scope_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/subscription_screen/presentation/subscription_screen.dart';
import '../../features/support/presentation/get_support_screen.dart';
import '../../features/settings/controller/settings_controller.dart';
import '../../util/app_constants/app_constants.dart';
import '../../util/text_style/app_text_style.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../features/settings/widget/shimmer_circle_widget.dart';

class MyCustomDrawer extends StatelessWidget {
  MyCustomDrawer({super.key});
  final CustomDrawerController controller = Get.put(CustomDrawerController());
  final subscriptionController = Get.find<SubscriptionController>();
  final settingsController = Get.find<SettingsController>();
  final logoutController = Get.find<LogoutController>();

  @override
  Widget build(BuildContext context) {
    // Silently refresh permissions whenever drawer is opened
    settingsController.loadCurrentUserRoleAndAccess();

    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 40.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  AppImages.slideLogo,
                  height: 36.h,
                  width: 100.w,
                  fit: BoxFit.cover,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: SvgPicture.asset(
                    AppImages.crossSvg,
                    height: 20.h,
                    width: 30.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 14.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xffe6e6e6),
            ),
          ),
          SizedBox(
            height: 14.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Main Menu",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff5F646D)),
            ),
          ),
          
          SingleChildScrollView(
            padding: EdgeInsets.all(0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 14.h,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Obx(() {
                    final isSub = subscriptionController.isPremium.value;
                    return SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: [
                          SlideSameFields(
                            icon: AppImages.slideDashboard,
                            color: controller.selectedScreen.value == "Dashboard"
                                ? Color(0xfff6ece9)
                                : Colors.transparent,
                            title: "Dashboard",
                            isSubscribed: isSub,
                            onTap: () {
                              Get.toNamed(DashboardScreen.routeName);
                              controller.selectScreenValue("Dashboard");
                            },
                          ),
                          if (controller.hasAccess("Family Flow"))
                            SlideSameFields(
                              icon: AppImages.familyFlow,
                              color:
                              controller.selectedScreen.value == "Family Flow"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              title: "Family Flow",
                              isSubscribed: isSub,
                              onTap: () {
                                Get.toNamed(
                                    FamilyFlowCalendarStyleScreen.routeName);
                                controller.selectScreenValue("Family Flow");
                              },
                            ),
                          if (controller.hasAccess("Chore Board"))
                            SlideSameFields(
                              icon: AppImages.slideCheck,
                              title: "Chore Board",
                              isPremium: true,
                              isSubscribed: isSub,
                              color:
                              controller.selectedScreen.value == "Chore Board"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              onTap: () {
                                Get.toNamed(ChoreBoardScreen.routeName);
                                controller.selectScreenValue("Chore Board");
                              },
                            ),
                          if (controller.hasAccess("Home Scope"))
                            SlideSameFields(
                              icon: AppImages.slideLayer,
                              color: controller.selectedScreen.value == "Home Scope"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              title: "Home Scope",
                              isPremium: true,
                              isSubscribed: isSub,
                              onTap: () {
                                Get.toNamed(HomeScopeScreen.routeName);
                                controller.selectScreenValue("Home Scope");
                              },
                            ),
                          if (controller.hasAccess("WattSave"))
                            SlideSameFields(
                              icon: AppImages.slideThunder,
                              isSubscribed: isSub,
                              color: controller.selectedScreen.value == "WattSave"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              title: "WattSave",
                              isPremium: true,
                              onTap: () {
                                Get.toNamed(WattSaveScreen.routeName);
                                controller.selectScreenValue("WattSave");
                              },
                            ),
                          if (controller.hasAccess("Equity Insight"))
                            SlideSameFields(
                              icon: AppImages.slideBuilding,
                              isSubscribed: isSub,
                              color: controller.selectedScreen.value ==
                                  "Equity Insight"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              title: "Equity Insight",
                              isPremium: true,
                              onTap: () {
                                Get.toNamed(EquityInsightScreen.routeName);
                                controller.selectScreenValue("Equity Insight");
                              },
                            ),
                          if (controller.hasAccess("The Vault"))
                            SlideSameFields(
                              icon: AppImages.slideShield,
                              color: controller.selectedScreen.value == "The Vault"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              title: "The Vault",
                              isSubscribed: isSub,
                              isPremium: true,
                              onTap: () {
                                Get.toNamed(TheVaultScreen.routeName);
                                controller.selectScreenValue("The Vault");
                              },
                            ),
                        ],
                      ),
                    );
                  }),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Overview",
                    style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff5F646D)),
                  ),
                ),
                SizedBox(
                  height: 14.h,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Obx(() {
                    final isSub = subscriptionController.isPremium.value;
                    return SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: [
                          if (controller.hasAccess("Forum"))
                            SlideSameFields(
                              icon: AppImages.slideFile,
                              color: controller.selectedScreen.value == "Forum"
                                  ? Color(0xfff6ece9)
                                  : Colors.transparent,
                              title: "Forum",
                              isSubscribed: isSub,
                              onTap: () {
                                Get.toNamed(CommunityScreen.routeName);
                                controller.selectScreenValue("Forum");
                              },
                            ),
                          SlideSameFields(
                            icon: AppImages.slideMessage,
                            color: controller.selectedScreen.value == "Get Support"
                                ? Color(0xfff6ece9)
                                : Colors.transparent,
                            title: "Get Support",
                            isSubscribed: isSub,
                            onTap: () {
                              Get.toNamed(GetSupportScreen.routeName);
                              controller.selectScreenValue("Get Support");
                            },
                          ),
                          SlideSameFields(
                            color: controller.selectedScreen.value == "Settings"
                                ? Color(0xfff6ece9)
                                : Colors.transparent,
                            icon: AppImages.slideSetting,
                            title: "Settings",
                            isSubscribed: true,
                            onTap: () {
                              Get.toNamed(SettingsScreen.routeName);
                              controller.selectScreenValue("Settings");
                            },
                          ),
                        ],
                      ),
                    );
                  }),
                ),
                
              ],
            ),
          ),
          
      

          Expanded(
            child: SizedBox(),
          ),
          Container(
            height: 1,
            width: double.infinity,
            color: Color(0xffBFAEA6),
          ),
          SizedBox(
            height: 18.h,
          ),



          SafeArea(
            top: false,
            bottom: true,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 21),
              child: Obx(() {
                final user = settingsController.profileModel.value?.data?.user;
                final url = settingsController.avatarUrl.value;

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipOval(
                          child: url.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: AppConstants.baseUrl + url,
                                  height: 35.h,
                                  width: 35.w,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      ShimmerCircle(size: 35.h),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                    AppImages.profilePic,
                                    height: 35.h,
                                    width: 35.w,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : Image.asset(
                                  AppImages.profilePic,
                                  height: 35.h,
                                  width: 35.w,
                                  fit: BoxFit.cover,
                                ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.name ?? "User",
                              style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(
                              height: 4.h,
                            ),
                            Text(
                              user?.addresses?.homeName ?? "Household",
                              style: AppTextStyle.style(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                          ],
                        )
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        logoutController.logout();
                      },
                      child: SvgPicture.asset(
                        AppImages.logOut,
                        height: 28.h,
                        width: 28.w,
                      ),
                    )
                  ],
                );
              }),
            ),
          ),
          SizedBox(
            height: 18.h,
          ),
        ],
      ),
    );
  }
}

class SlideSameFields extends StatelessWidget {
  final dynamic icon;
  final dynamic title;
  final VoidCallback? onTap;
  final Color color;
  final bool isPremium;
  final bool isSubscribed;

  const SlideSameFields({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    required this.color,
    this.isPremium = false,
    required this.isSubscribed,
  });

  @override
  Widget build(BuildContext context) {
    bool isLocked = isPremium && !isSubscribed;
    return GestureDetector(
      onTap: isLocked
          ? () {
              // TODO: show subscription screen
              showSubscriptionDialog(context);
            }
          : onTap,
      child: Container(
        height: 38.h,
        width: double.infinity,
        color: color,
        child: Row(
          children: [
            SizedBox(width: 13.h),
            SvgPicture.asset(icon, height: 20.h, width: 20.w),
            SizedBox(width: 9.h),
            Text(
              title,
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: isLocked ? Color(0xffA0A0A0) : Color(0xff121212),
              ),
            ),
            Spacer(),
            if (isLocked)
              SvgPicture.asset(
                AppImages.lockIcon,
                height: 20.h,
                width: 20.w,
              ),
            SizedBox(width: 10.w),
          ],
        ),
      ),
    );
  }
}

void showSubscriptionDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Lock Icon
              Image.asset(
                AppImages.lockImage,
                height: 60,
                width: 60,
              ),
              SizedBox(height: 16),

              // Title
              Text(
                "Unlock Premium Features",
                style: AppTextStyle.style(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff121212),
                ),
              ),
              SizedBox(height: 8),

              // Description
              Text(
                "Subscribe to get full access to all premium features and take control of your home.",
                textAlign: TextAlign.center,
                style: AppTextStyle.style(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff5F646D),
                ),
              ),

              SizedBox(height: 20),

              // Subscribe Button
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed(SubscriptionScreen.routeName);
                },
                child: Container(
                  height: 45,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xffC58B77),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      "Subscribe for Full Access",
                      style: AppTextStyle.style(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12),

              // Maybe Later
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Maybe Later",
                  style: AppTextStyle.style(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff5F646D),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
