import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../common/widgets/cuatom_app_bar.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../widget/account_settings.dart';
import '../widget/change_password.dart';
import '../widget/manage_access.dart';
import '../widget/manage_subscription.dart';
import '../widget/notification_preference.dart';
import '../widget/edit_access_dialog.dart';
import '../widget/add_member_dialog.dart';
import '../widget/user_access_settings.dart';
import '../data/model/access_memberlist_model.dart';
import '../../subscription_screen/controller/subscription_controller.dart';
import '../../subscription_screen/presentation/subscription_screen.dart';
import 'package:intl/intl.dart';
import 'dart:io' show Platform;
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';
import '../../equity_insight/controller/drawer_controller.dart';

class SettingsScreen extends StatefulWidget {
  static const String routeName = '/settings_screen';
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsController controller = Get.find<SettingsController>();
  final subController = Get.find<SubscriptionController>();
  final drawerController = Get.find<CustomDrawerController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.hasChanges) {
        controller.resetFields();
      }
    });
  }

  @override
  void dispose() {
    if (controller.hasChanges) {
      controller.resetFields();
    }
    super.dispose();
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  controller.pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  controller.pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyCustomDrawer(),
      backgroundColor: AppColors.backGroundColor,
      appBar: CustomAppBar(
        title: 'Settings',
        action: Obx(() {
          final isSaving = controller.isLoadingUpdateProfile.value;
          final canSave = controller.hasChanges;

          if (!canSave && !isSaving) {
            return const SizedBox.shrink();
          }

          return CustomElevatedButton(
            onPressed: isSaving
                ? null
                : () async {
                    await controller.updateProfile();
                    // await controller.allNotificationPreference();
                  },
            text: isSaving ? "Saving..." : "Save Changes",
            height: 35.h,
            width: 128.w,
            textStyle: AppTextStyle.style(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          );
        }),
      ),


      body: RefreshIndicator(
        onRefresh: () async {
          await controller.getProfile();
          await controller.loadCurrentUserRoleAndAccess();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),

              AccountSettings(
                controller: controller,
                onRemove: controller.removeAvatar,
                onUpload: () {
                  _showPicker(context);
                },
              ),

              SizedBox(
                height: 20.h,
              ),
              ChangePassword(
                controller: controller,
                onUpdate: () {},
                onCancel: () {},
              ),
              SizedBox(
                height: 20.h,
              ),

              //================  manage access / your access ===============================
              Obx(() {
                final role = controller.currentUserRole.value;
                final isSubUser = role == 'sub-user' || role == 'sub user';

                if (isSubUser) {
                  return Column(
                    children: [
                      UserAccessSettings(controller: controller),
                      SizedBox(
                        height: 20.h,
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    ManageAccess(
                      controller: controller,
                      onAdd: () {
                        showDialog(
                            context: context,
                            builder: (context) => const AddMemberDialog());
                      },
                      onEdit: (Datum member) {
                        showDialog(
                            context: context,
                            builder: (context) =>
                                EditAccessDialog(member: member));
                      },
                      onDelete: (id) async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (_) {
                            return AlertDialog(
                              title: Text(
                                "Remove Access",
                                style: AppTextStyle.title18(),
                              ),
                              content: Text(
                                "Are you sure you want to remove access for this member?",
                                style: AppTextStyle.style(fontSize: 14.sp),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text("Remove",
                                      style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            );
                          },
                        );
                        if (confirm == true) {
                          controller.deleteAccessMemberList(id: id);
                        }
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                );
              }),

              //============= Manage subscription ==================
              Obx(() {
                final role = controller.currentUserRole.value;
                if (role == 'sub-user' || role == 'sub user')
                  return const SizedBox.shrink();

                final bool isPremium = subController.isPremium.value;
                final info = subController.purchaserInfo.value;
                final proEntitlement = info?.entitlements.all['pro'];

                String planName = "Free Plan";
                String statusText = "✗ Inactive";
                String cycleText = "N/A";
                String methodText = "N/A";

                if (isPremium && proEntitlement != null) {
                  planName = proEntitlement.productIdentifier.contains('family')
                      ? "Family Plan"
                      : "Single Plan";
                  statusText = "✓ Active";
                  methodText = subController.getStoreName();

                  if (proEntitlement.expirationDate != null) {
                    final date = DateFormat('dd MMM yyyy')
                        .format(DateTime.parse(proEntitlement.expirationDate!));
                    cycleText = proEntitlement.willRenew
                        ? "Renews on $date"
                        : "Expires on $date";
                  }
                }

                return Column(
                  children: [
                    ManageSubscription(
                      onCancel: () async {
                        final Uri url = Platform.isIOS
                            ? Uri.parse(
                                'https://apps.apple.com/account/subscriptions')
                            : Uri.parse(
                                'https://play.google.com/store/account/subscriptions');
                        if (await canLaunchUrl(url))
                          await launchUrl(url,
                              mode: LaunchMode.externalApplication);
                      },
                      onChange: () async {
                        final Uri url = Platform.isIOS
                            ? Uri.parse(
                                'https://apps.apple.com/account/subscriptions')
                            : Uri.parse(
                                'https://play.google.com/store/account/subscriptions');
                        if (await canLaunchUrl(url))
                          await launchUrl(url,
                              mode: LaunchMode.externalApplication);
                      },
                      onUpgrade: () =>
                          Get.toNamed(SubscriptionScreen.routeName),
                      cycle: cycleText,
                      status: statusText,
                      method: methodText,
                      plan: planName,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                );
              }),

              //========= Notification =============================
              NotificationPreference(),
              SizedBox(
                height: 54.h,
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
