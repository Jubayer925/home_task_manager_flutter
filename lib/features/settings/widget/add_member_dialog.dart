import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../subscription_screen/controller/subscription_controller.dart';
import '../controller/settings_controller.dart';

class AddMemberDialog extends StatefulWidget {
  const AddMemberDialog({super.key});

  @override
  State<AddMemberDialog> createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends State<AddMemberDialog> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController  = TextEditingController();
  final SettingsController controller = Get.find<SettingsController>();
  bool _submitted = false;
  bool _obscurePassword = true;

  // Default access levels for new member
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
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    setState(() => _submitted = true);

    if (_nameController.text.trim().isEmpty || 
        _emailController.text.trim().isEmpty || 
        _passwordController.text.trim().isEmpty) return;

    final success = await controller.createMember(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      accessLevels: accessLevels,
    );

    if (success) {
      Navigator.pop(context);
      controller.getAccessMemberList(); // Refresh the list
      Fluttertoast.showToast(msg: 'Member added successfully');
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
                    Text(
                      "Add New Member",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff121212),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        color: Color(0xff121212),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: Color(0xffE0E0E0)),

              // Body
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 12.h),

                      // Name Field
                      Text(
                        "Full Name",
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xff121212),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      CustomTextField(
                        hintText: "e.g. John Doe",
                        controller: _nameController,
                        height: 48.h,
                        onChanged: (val) {
                          if (_submitted) setState(() {});
                        },
                        validator: _submitted && _nameController.text.trim().isEmpty
                            ? (_) => "Name is required"
                            : null,
                      ),
                      if (_submitted && _nameController.text.trim().isEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: Text(
                            "Name is required",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 11.sp,
                            ),
                          ),
                        ),
                      SizedBox(height: 16.h),

                      // Email Field
                      Text(
                        "Email Address",
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xff121212),
                        ),
                      ),
                      SizedBox(height: 8.h),

                      // email
                      CustomTextField(
                        hintText: "e.g. john@example.com",
                        controller: _emailController,
                        height: 48.h,
                        inputType: TextInputType.emailAddress,
                        onChanged: (val) {
                          if (_submitted) setState(() {});
                        },
                      ),
                      if (_submitted && _emailController.text.trim().isEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: Text(
                            "Email is required",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 11.sp,
                            ),
                          ),
                        ),
                      SizedBox(height: 8.h),

                      Text(
                        "Password",
                        style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xff121212),
                        ),
                      ),
                      SizedBox(height: 8.h),


                      // password
                      CustomTextField(
                        hintText: "*******",
                        controller: _passwordController,
                        height: 48.h,
                        isPassword: true,
                        obscureText: _obscurePassword,
                        toggleVisibility: () => setState(() => _obscurePassword = !_obscurePassword),
                        inputType: TextInputType.visiblePassword,
                        onChanged: (val) {
                          if (_submitted) setState(() {});
                        },
                      ),



                      if (_submitted && _passwordController.text.trim().isEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: Text(
                            "Password is required",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 11.sp,
                            ),
                          ),
                        ),
                      SizedBox(height: 20.h),

                      // Access Section Header
                      Text(
                        "Module Access",
                        style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff121212),
                        ),
                      ),
                      const Divider(color: Color(0xffE0E0E0)),

                      // Module Access List
                      ...accessLevels.entries.map((entry) {
                        return _buildModuleSection(entry.key, entry.value);
                      }),

                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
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
                        onPressed: controller.isCreateMemberLoading.value ? null : _onSave,
                        text: controller.isCreateMemberLoading.value ? "Adding..." : "Add Member",
                        height: 40.h,
                        textStyle: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff121212),
              ),
            ),
            if (isRestricted) ...[
              SizedBox(width: 8.w),
              SvgPicture.asset(AppImages.lockIcon, height: 16.h, width: 16.w, colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn)),
            ]
          ],
        ),
        SizedBox(height: 6.h),
        _buildAccessRow("Viewing Access", access["viewing"]!, (val) {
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
        }),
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
