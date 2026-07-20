import 'package:alexavierhar_flutter/common/widgets/custom_info_widget.dart';
import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/wattsave/controller/watt_save_controller.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/app_constants/app_info_text.dart';
import '../../../util/text_style/app_text_style.dart';


class AddReadingDialogue extends StatefulWidget {

  const AddReadingDialogue({super.key});


  @override
  State<AddReadingDialogue> createState() => _AddReadingDialogueState();
}

class _AddReadingDialogueState extends State<AddReadingDialogue> {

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

  @override
  void initState() {
    super.initState();
    _fetchLatestReading();
  }

  void _fetchLatestReading() async {
    await controller.getLastMonthEnergyTarget();
    if (!mounted) return;

    final latestTarget = controller.lastMonthEnergyTargetModel.value;
    if (latestTarget != null && latestTarget.data != null) {
      final elec = latestTarget.data!.electricity;
      final gas = latestTarget.data!.gas;

      setState(() {
        if (elec != null) {
          if (elec.unitRate != null) {
            electricityUnitController.text = elec.unitRate.toString();
          }
          if (elec.standingCharge != null) {
            electricityStandingChargeController.text = elec.standingCharge.toString();
          }
        }

        if (gas != null) {
          if (gas.unitRate != null) {
            gasUnitController.text = gas.unitRate.toString();
          }
          if (gas.standingCharge != null) {
            gasStandingChargeController.text = gas.standingCharge.toString();
          }
        }
      });
    }
  }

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

    List<Map<String, dynamic>> wattList = [];
    final String currentMonth = DateFormat('MMMM').format(DateTime.now());

    if (controller.isSwitchedElectricity.value) {
      wattList.add({
        "utility_type": "electricity",
        "unit_rate": double.tryParse(electricityUnitController.text) ?? 0,
        "standing_charge":
        double.tryParse(electricityStandingChargeController.text) ?? 0,
        "usage_amount":
        double.tryParse(electricityUsageController.text) ?? 0,
        "billing_month": currentMonth
      });
    }

    if (controller.isSwitchedGas.value) {
      wattList.add({
        "utility_type": "gas",
        "unit_rate": double.tryParse(gasUnitController.text) ?? 0,
        "standing_charge":
        double.tryParse(gasStandingChargeController.text) ?? 0,
        "usage_amount":
        double.tryParse(gasUsageController.text) ?? 0,
        "billing_month": "April"
      });
    }

    if (wattList.isEmpty) {
      Fluttertoast.showToast(
        msg: "Please enable Electricity or Gas",
      );
      return;
    }

    final success = await controller.createWattSaveInfo(watt: wattList);

    if (success) {
      Navigator.pop(context);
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
                        Row(
                          children: [
                            Text(
                              "Unit Rate",
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(width: 8.w,),
                            CustomInfoWidget(text: InfoTextName.unitRateElectricity, offset: Offset(250, 20),)
                          ],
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


                        // Standing usage
                        Row(
                          children: [
                            Text(
                              "Standing Charge",
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(width: 8.w,),
                            CustomInfoWidget(text: InfoTextName.standingChargeElectricity, offset: Offset(220, 18),)
                          ],
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "eg; 0.45",
                          rightText: "Per day",
                          controller: electricityStandingChargeController,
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



                        // Standing electricity charge
                        Row(
                          children: [
                            Text(
                              "Usage",
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(width: 8.w,),
                            CustomInfoWidget(text: InfoTextName.usageElectricity, offset: Offset(220, 18),)
                          ],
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




                  /// ============Title For Gas ================================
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

                        Row(
                          children: [
                            Text(
                              "Unit Rate",
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(width: 8.w,),
                            CustomInfoWidget(text: InfoTextName.unitRateGas, offset: Offset(190, 18),)
                          ],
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
                        Row(
                          children: [
                            Text(
                              "Standing Charge",
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(width: 8.w,),
                            CustomInfoWidget(text: InfoTextName.standingChargeGas, offset: Offset(150, 18),)
                          ],
                        ),
                        SizedBox(height: 10.h),
                        SameField(
                          hint: "e.g; 0.15",
                          rightText: "Per day",
                          controller: gasStandingChargeController,
                          validator: _requiredValidator,
                          onChanged: (_) {
                            if (_submitted) _formKey.currentState?.validate();
                          },


                        ),
                        SizedBox(height: 15.h),


                        // gas usage
                        Row(
                          children: [
                            Text(
                              "Usage",
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                            SizedBox(width: 8.w,),
                            CustomInfoWidget(text: InfoTextName.usageGas, offset: Offset(200, 18),)
                          ],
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






                      ],
                    ),
                  )
                      : SizedBox.shrink(),
                  ),
                  SizedBox(height: 30.h),


                  /// Button Portion
                  Obx(() => CustomElevatedButton(
                    onPressed: controller.isLoading.value ? null : _onSavePressed,
                    height: 36.h,
                    child: controller.isLoading.value
                        ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Text("Save Readings",style: TextStyle(color: Colors.white),),
                  )),


                  // CustomElevatedButton(
                  //   onPressed: controller.isLoading.value ? null : _onSavePressed,
                  //   text: 'Save Readings',
                  //   height: 36.h,
                  // ),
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






class SameField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final bool showIcon;
  final dynamic rightText;
  final bool isReadOnly;

  const SameField({
    super.key,
    required this.hint,
    required this.controller,
    this.showIcon = true,
    required this.validator,
    this.rightText,
    this.onChanged,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      hintText: hint,
      controller: controller,
      height: 48.h,
      read: isReadOnly,
      rightIcon: Text(
        rightText,
        style: AppTextStyle.style(
            fontSize: 14.sp, fontWeight: FontWeight.w400, color: Color(0xff979797)),
      ),

      leftIcon: showIcon
          ? SizedBox(
        height: 21.h,
        width: 7.w,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: SvgPicture.asset(
              AppImages.currencyIcon,
              height: 12.h,
              width: 7.w,
              fit: BoxFit.cover,
            ),
          ),
        ),
      )
          : null,


      // leftIcon: showIcon
      //     ? SizedBox(
      //   height: 21.h,
      //   width: 7.w,
      //   child: Center(
      //     child: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 6),
      //       child: SvgPicture.asset(
      //         AppImages.currencyIcon,
      //         height: 12.h,
      //         width: 7.w,
      //         fit: BoxFit.cover,
      //       ),
      //     ),
      //   ),
      // )
      //     : SizedBox(height: 0, width: 0),
      validator: validator,
      onChanged: onChanged,
    );
  }
}