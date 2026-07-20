import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/features/settings/data/model/access_list_model.dart';
import 'package:alexavierhar_flutter/features/settings/data/model/access_memberlist_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import '../../../common/button/custom_elevated_button.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../subscription_screen/controller/subscription_controller.dart';

class EditAccessDialog extends StatefulWidget {
  final Datum member;

  const EditAccessDialog({
    super.key,
    required this.member,
  });

  @override
  State<EditAccessDialog> createState() => _EditAccessDialogState();
}

class _EditAccessDialogState extends State<EditAccessDialog> {
  final SettingsController controller = Get.find<SettingsController>();

  // Local state for each module's access switches
  final Map<String, Map<String, bool>> accessLevels = {
    "Family Flow": {"viewing": false, "adding": false, "editing": false},
    "Chore Board": {"viewing": false, "adding": false, "editing": false},
    "Home Scope": {"viewing": false, "adding": false, "editing": false},
    "WattSave": {"viewing": false, "adding": false, "editing": false},
    "Equity Insight": {"viewing": false, "adding": false, "editing": false},
    "The Vault": {"viewing": false, "adding": false, "editing": false},
    "Forum": {"viewing": false, "adding": false, "editing": false},
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchAccessList();
    });
  }

  Future<void> _fetchAccessList() async {
    await controller.getAccessList(widget.member.id);
    if (controller.accessListModel.value != null) {
      _populateAccessLevels(controller.accessListModel.value!);
    }
  }


  void _populateAccessLevels(AccessListResponseModel model) {
    final accessList = model.data?.access ?? [];
    setState(() {
      for (var access in accessList) {
        final uiName = convertApiNameToKey(access.moduleName ?? "");
        if (accessLevels.containsKey(uiName)) {

          bool isEditing = access.canEdit == 1;
          bool isAdding = access.canAdd == 1;
          bool isViewing = access.canView == 1;

          //  FIX: Editing ON → Viewing must be ON
          if (isEditing) {
            isViewing = true;
          }

          accessLevels[uiName]!["editing"] = isEditing;
          accessLevels[uiName]!["adding"] = isEditing || isAdding;
          accessLevels[uiName]!["viewing"] = isViewing;
        }
      }
    });
  }



  String convertApiNameToKey(String apiName) {
    switch (apiName) {
      case "chores":
        return "Chore Board";
      case "family_flow":
        return "Family Flow";
      case "home_scop":
        return "Home Scope";
      case "wattsaves":
        return "WattSave";
      case "equlity_insight":
        return "Equity Insight";
      case "the_vault":
        return "The Vault";
      case "forum":
        return "Forum";
      default:
        return apiName;
    }
  }

  Future<void> _saveChanges({bool isImmediate = false}) async {
    if (widget.member.id == null) return;

    final success = await controller.updateMemberAccessLisInfo(
      userId: widget.member.id!,
      accessLevels: accessLevels,
      showLoading: !isImmediate,
    );

    if (!isImmediate) {
      if (success) {
        Navigator.pop(context);

        // Get.back();
        controller.getAccessMemberList(); // Refresh list
        Fluttertoast.showToast(msg: 'Changes saved successfully');

      } else {
        Fluttertoast.showToast(msg: 'Failed to update access');
      }
    } else if (success) {
      // Refresh list in background for immediate updates
      controller.getAccessMemberList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.member.email ?? "Unknown",
                          style: AppTextStyle.style(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff121212),
                          ),
                        ),
                        Text(
                          widget.member.accessLabel ?? "Member",
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff919191),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: Color(0xff121212), size: 24,),
                    ),
                  ],
                ),
              ),
              const Divider(color: Color(0xffE0E0E0)),

              // Module List
              Flexible(
                child: Obx(() {
                  if (controller.isAccessListLoading.value) {
                    return const Center(
                      child: CupertinoActivityIndicator(),
                    );
                  }
                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: accessLevels.entries.map((entry) {
                        return _buildModuleSection(entry.key, entry.value);
                      }).toList(),
                    ),
                  );
                }),
              ),

              // Footer
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          side: const BorderSide(color: Color(0xffE0E0E0)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          "Cancel",
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff121212),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Obx(() => CustomElevatedButton(
                        onPressed: controller.isUpdateMemberLoading.value ? null : _saveChanges,
                        text: controller.isUpdateMemberLoading.value ? "Saving..." : "Save Changes",
                        height: 40.h,
                        textStyle: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white
                        ),
                      )),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildModuleSection(String title, Map<String, bool> access) {
    final isPremium = Get.find<SubscriptionController>().isPremium.value;
    final isRestricted = !isPremium && title != "Family Flow" && title != "Forum";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 12.h),
        Row(
          children: [
            Text(
              title,
              style: AppTextStyle.style(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xff121212),
              ),
            ),
            if (isRestricted) ...[
              SizedBox(width: 8.w),
              SvgPicture.asset(AppImages.lockIcon, height: 16.h, width: 16.w, colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
            ]
          ],
        ),
        SizedBox(height: 8.h),

        _buildAccessRow(
          "Viewing Access",
          access["viewing"]!,
          (val) {
            final isPremium = Get.find<SubscriptionController>().isPremium.value;
            if (!isPremium && title != "Family Flow" && title != "Forum") {
              Fluttertoast.showToast(
                  msg: "This module requires a premium subscription. Please upgrade to unlock.",
                  toastLength: Toast.LENGTH_LONG,
                  backgroundColor: Colors.redAccent,
                  textColor: Colors.white,
              );
              return;
            }
            setState(() {
              access["viewing"] = val;
              if (!val) {
                access["editing"] = false;
                access["adding"] = false;
              }
            });
            _saveChanges(isImmediate: true);
          },
        ),

        _buildAccessRow("Editing Access", access["editing"]!, (val) {
          final isPremium = Get.find<SubscriptionController>().isPremium.value;
          if (!isPremium && title != "Family Flow" && title != "Forum") {
            Fluttertoast.showToast(
                msg: "This module requires a premium subscription. Please upgrade to unlock.",
                toastLength: Toast.LENGTH_LONG,
                backgroundColor: Colors.redAccent,
                textColor: Colors.white,
            );
            return;
          }
          if (val && access["viewing"] == false) {
            Fluttertoast.showToast(
              msg: "Please enable Viewing Access first.",
              backgroundColor: Colors.redAccent,
              textColor: Colors.white,
            );
            return;
          }
          setState(() {
            access["editing"] = val;
            access["adding"] = val; // Consolidate adding into editing
          });
          _saveChanges(isImmediate: true);
        }),
        SizedBox(height: 4.h),
        const Divider(color: Color(0xffF1F1F1)),
      ],
    );
  }

  Widget _buildAccessRow(String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xff666666),
            ),
          ),
          Transform.scale(
            scale: 0.7,
            child: CupertinoSwitch(
              value: value,
              activeTrackColor: const Color(0xff5B9BD5),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
