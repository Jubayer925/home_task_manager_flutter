


import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/watt_save_controller.dart';
import 'add_reading_dialogue.dart';

class EditReadingDialogue extends StatefulWidget {
  const EditReadingDialogue({super.key});

  @override
  State<EditReadingDialogue> createState() => _EditReadingDialogueState();
}

class _EditReadingDialogueState extends State<EditReadingDialogue> {

  final WattSaveController controller = Get.find<WattSaveController>();
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;

  // Controller
  final TextEditingController electricityUnitController = TextEditingController();
  final TextEditingController electricityStandingChargeController = TextEditingController();
  final TextEditingController electricityUsageController = TextEditingController();
  final TextEditingController gasUnitController = TextEditingController();
  final TextEditingController gasStandingChargeController = TextEditingController();
  final TextEditingController gasUsageController = TextEditingController();


  //function
  final String currentMonth = DateFormat('MMMM').format(DateTime.now());

  /// ================= VALIDATOR ==============================================
  String? _requiredValidator(String? value) {
    if (!_submitted) return null;

    if (value == null || value.trim().isEmpty) {
      return "This field is required";
    }
    return null;
  }



  /// ================= SAVE LOGIC =============================================
  void _onSavePressed() async {
    setState(() {
      _submitted = true;
    });

    if (!_formKey.currentState!.validate()) return;

    List<Map<String, dynamic>> watt = [];

    if (controller.isSwitchedElectricity.value) {
      watt.add({
        "utility_type": "electricity",
        "unit_rate": double.tryParse(electricityUnitController.text) ?? 0,
        "standing_charge":
        double.tryParse(electricityStandingChargeController.text) ?? 0,
        "usage_amount":
        double.tryParse(electricityUsageController.text) ?? 0,
        "billing_month": currentMonth,
      });
    }

    if (controller.isSwitchedGas.value) {
      watt.add({
        "utility_type": "gas",
        "unit_rate": double.tryParse(gasUnitController.text) ?? 0,
        "standing_charge":
        double.tryParse(gasStandingChargeController.text) ?? 0,
        "usage_amount":
        double.tryParse(gasUsageController.text) ?? 0,
        "billing_month": currentMonth,
      });
    }

    if (watt.isEmpty) {
      Fluttertoast.showToast(
        msg: "Please enable Electricity or Gas",
      );
      return;
    }

    final hasData =
        controller.lastMonthEnergyTargetModel.value?.data != null;

    final bool ok;

    if (hasData) {
      ok = await controller.createWattSaveInfo(
        watt: watt,
      );
    } else {
      ok = await controller.createWattSaveInfo(
        watt: watt,
      );
    }

    if (ok) {
      if (mounted) Navigator.pop(context);

      controller.getEnergyUsageGraph();
      controller.getWattSaveDashboardInfo();
      controller.getNextMonthEnergyTarget();
      controller.getLastMonthEnergyTarget();
      controller.getEnergyForecastTarget();
      controller.getEnergyCardInfo();
    }
  }









  /// current month logic
  int get daysInCurrentMonth {
    final now = DateTime.now();
    final lastDay = DateTime(now.year, now.month + 1, 0);
    return lastDay.day;
  }







  @override
  void initState() {
    super.initState();
    _prefillDataIfExists();
  }


  void _prefillDataIfExists() {
    final data = controller.lastMonthEnergyTargetModel.value?.data;
    if (data == null) return;

    /// Electricity
    if (data.electricity != null) {
      controller.isSwitchedElectricity.value = true;

      electricityUnitController.text =
          data.electricity!.unitRate?.toString() ?? '';

      electricityUsageController.text =
          data.electricity!.actualUsage?.toString() ?? '';

      electricityStandingChargeController.text =
          data.electricity!.standingCharge?.toString() ?? '';
    }

    /// Gas
    if (data.gas != null) {
      controller.isSwitchedGas.value = true;

      gasUnitController.text =
          data.gas!.unitRate?.toString() ?? '';

      gasUsageController.text =
          data.gas!.actualUsage?.toString() ?? '';

      gasStandingChargeController.text =
          data.gas!.standingCharge?.toString() ?? '';
    }
  }








  @override
  Widget build(BuildContext context) {

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 18, vertical: 20.h),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                  /// ========= Title For Electricity ==========================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        "Add $currentMonth Reading",
                        style: AppTextStyle.style(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                            color: Color(0xff121212)),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset(
                          AppImages.crossSvg,
                          height: 24.h,
                          width: 24.h,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.flash,
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            "Electricity",
                            style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff121212)),
                          ),
                        ],
                      ),
                      Obx( () => CupertinoSwitch(
                        value: controller.isSwitchedElectricity.value,
                        onChanged: controller.toggleElectricity,
                        activeTrackColor: Color(0xffBF816C),
                        inactiveTrackColor: CupertinoColors.systemGrey,
                      ),)
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Obx(() => controller.isSwitchedElectricity.value
                      ? SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // unite rate
                        Text(
                          "Unit Rate",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 0.15",
                          rightText: "Per kWh",
                          controller: electricityUnitController,
                          validator: _requiredValidator,
                          onChanged: (_) {
                            // _autoCalculateCharge(
                            //   rateController: electricityUnitController,
                            //   usageController: electricityUsageController,
                            //   chargeController: electricityStandingChargeController,
                            // );

                            if (_submitted) _formKey.currentState?.validate();
                          },
                        ),
                        SizedBox(height: 15.h),


                        // Standing  charge
                        Text(
                          "Standing Charge",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 0.45",
                          rightText: "Per day",
                          controller: electricityStandingChargeController,
                          validator: _requiredValidator,
                        ),
                        SizedBox(height: 15.h),


                        // Standing usage
                        Text(
                          "Usage",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 300",
                          rightText: "kWh",
                          controller: electricityUsageController,
                          validator: _requiredValidator,
                          showIcon: false,
                          onChanged: (_) {
                            // _autoCalculateCharge(
                            //   rateController: electricityUnitController,
                            //   usageController: electricityUsageController,
                            //   chargeController: electricityStandingChargeController,
                            // );

                            if (_submitted) _formKey.currentState?.validate();
                          },
                        ),
                        SizedBox(height: 15.h),

                      ],
                    ),
                  )
                      : SizedBox.shrink(),
                  ),

                  SizedBox(height: 25.h),




                  /// ============Title For Gas ============ ====================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.flame,
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            "Gas",
                            style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff121212)),
                          ),
                        ],
                      ),
                      Obx( () => CupertinoSwitch(
                        value: controller.isSwitchedGas.value,
                        onChanged: controller.toggleGas,
                        activeTrackColor: Color(0xffBF816C),
                        inactiveTrackColor: CupertinoColors.systemGrey,
                      ),)
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Obx(() => controller.isSwitchedGas.value
                      ? SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Unit Rate",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 0.15",
                          rightText: "Per kWh",
                          controller: gasUnitController,
                          validator: _requiredValidator,
                          onChanged: (_) {
                            // _autoCalculateCharge(
                            //   rateController: gasUnitController,
                            //   usageController: gasUsageController,
                            //   chargeController: gasStandingChargeController,
                            // );

                            if (_submitted) _formKey.currentState?.validate();
                          },

                        ),
                        SizedBox(height: 15.h),

                        // standing charge
                        Text(
                          "Standing Charge",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 0.15",
                          rightText: "Per day",
                          controller: gasStandingChargeController,
                          validator: _requiredValidator,

                        ),
                        SizedBox(height: 15.h),

                        // gas usage
                        Text(
                          "Usage",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 300",
                          rightText: "kWh",
                          controller: gasUsageController,
                          validator: _requiredValidator,
                          showIcon: false,
                          onChanged: (_) {
                            // _autoCalculateCharge(
                            //   rateController: gasUnitController,
                            //   usageController: gasUsageController,
                            //   chargeController: gasStandingChargeController,
                            // );

                            if (_submitted) _formKey.currentState?.validate();
                          },

                        ),
                        SizedBox(height: 15.h),





                      ],
                    ),
                  )
                      : SizedBox.shrink(),
                  ),
                  SizedBox(height: 30.h),


                  /// Button Portion
                  Obx(() {
                    final isLoading = controller.isLoading.value || controller.isLoading.value;
                    return CustomElevatedButton(
                      onPressed: isLoading ? null : _onSavePressed,
                      height: 36.h,
                      child: isLoading
                          ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : Text(
                        "Save Readings",
                        style: AppTextStyle.style(
                            fontSize: 14.sp, color: AppColors.whiteColor),
                      ),
                    );
                  }),


                  // CustomElevatedButton(
                  SizedBox(height: 5.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
