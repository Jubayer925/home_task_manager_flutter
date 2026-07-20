import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/watt_save_controller.dart';

class EditEnergyGoalBottomSheet extends StatefulWidget {
  final dynamic blackBoxUsage;
  final String blackBoxTitle;
  final String blackBoxLabel;
  final dynamic userSavedCustomGoal;
  final dynamic systemEstimation;
  final String targetMonthFormat;

  const EditEnergyGoalBottomSheet({
    Key? key,
    required this.blackBoxUsage,
    required this.blackBoxTitle,
    required this.blackBoxLabel,
    required this.userSavedCustomGoal,
    required this.systemEstimation,
    required this.targetMonthFormat,
  }) : super(key: key);

  @override
  State<EditEnergyGoalBottomSheet> createState() => _EditEnergyGoalBottomSheetState();
}

class _EditEnergyGoalBottomSheetState extends State<EditEnergyGoalBottomSheet> {
  late TextEditingController _goalController;
  final controller = Get.find<WattSaveController>();

  @override
  void initState() {
    super.initState();
    _goalController = TextEditingController(text: widget.userSavedCustomGoal.toInt().toString());
  }

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  void _onRevert() async {
    final revertedAmount = await controller.revertEnergyGoal(
      targetMonth: widget.targetMonthFormat,
    );
    if (revertedAmount != null) {
      setState(() {
        _goalController.text = revertedAmount.toInt().toString();
      });
      if (mounted) Navigator.pop(context);
      
      // Delay API calls so the dialog close animation runs smoothly
      Future.delayed(const Duration(milliseconds: 300), () {
        controller.getWattSaveDashboardInfo();
        // controller.getEnergyUsageGraph();
      });
    }
  }

  void _onSave() async {
    final userGoal = double.tryParse(_goalController.text) ?? widget.userSavedCustomGoal;
    final success = await controller.updateEnergyGoal(
      targetMonth: widget.targetMonthFormat,
      estimatedGoalKwh: widget.systemEstimation,
      userSetGoalKwh: userGoal,
    );
    if (success) {
      if (mounted) Navigator.pop(context);
      
      // Delay API calls so the dialog close animation runs smoothly
      Future.delayed(const Duration(milliseconds: 300), () {
        controller.getWattSaveDashboardInfo();
        // controller.getEnergyUsageGraph();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Edit Energy Goal",
                    style: AppTextStyle.style(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff121212),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.close, size: 24.sp, color: const Color(0xff121212)),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // Black Container
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: const Color(0xff121212),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.blackBoxTitle,
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white70,
                          ),
                        ),
                        Container(
                          // height: 23.h,
                          decoration: BoxDecoration(
                            color: Colors.white10,
                            borderRadius: BorderRadius.circular(222.r),
                          ),
                          child: Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            child: Text('Our estimate',style: AppTextStyle.style(fontSize: 12.sp,color: Colors.white),),
                          )
                        )
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          widget.systemEstimation.toInt().toString(),
                          style: AppTextStyle.style(
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "kWh",
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      widget.blackBoxLabel,
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Set Your Own Goal text
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Set Your Own Goal",
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff121212),
                    ),
                  ),
                  Text(
                    "kWh per month",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Text Field
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: TextField(
                  controller: _goalController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.style(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff121212),
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Warning container
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xffFAF0EB),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyle.style(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                    children: [
                      const TextSpan(text: "Set a realistic target based on your usage history. We recommend staying within "),
                      TextSpan(
                        text: "10-15%",
                        style: AppTextStyle.style(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xffBF816C), // matching the red text in design
                          height: 1.5,
                        ),
                      ),
                      const TextSpan(text: " of your average consumption for achievable goals."),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // Revert button
              Obx(() {
                final isReverting = controller.isRevertingGoal.value;
                return GestureDetector(
                  onTap: isReverting ? null : _onRevert,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: isReverting
                        ? const Center(
                            child: SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xff121212),
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.refresh, size: 18.sp, color: const Color(0xff121212)),
                              SizedBox(width: 8.w),
                              Text(
                                "Revert to our estimation (${widget.systemEstimation.toInt()} kWh)",
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xff121212),
                                ),
                              ),
                            ],
                          ),
                  ),
                );
              }),
              SizedBox(height: 16.h),

              // Info container
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xffF5F5F5),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: RichText(
                  text: TextSpan(
                    style: AppTextStyle.style(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(
                        text: "What is our estimation? ",
                        style: AppTextStyle.style(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                      const TextSpan(text: "We calculate this based on your past energy consumption and seasonal patterns."),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Save Button
              Obx(() {
                final isLoading = controller.isUpdatingGoal.value;
                return CustomElevatedButton(
                  onPressed: isLoading ? null : _onSave,
                  backgroundColor: const Color(0xffBF816C),
                  height: 48,
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          "Save Goal",
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
