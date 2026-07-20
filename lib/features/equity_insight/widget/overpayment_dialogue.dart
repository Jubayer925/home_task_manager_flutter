import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/equity_insight/controller/add_mortgage_controller.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/text_style/app_text_style.dart';

class OverPaymentDialogue extends StatelessWidget {
  OverPaymentDialogue({super.key});

  final AddMortgageController controller = Get.find<AddMortgageController>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Overpayment Simulator",
                      style: AppTextStyle.style(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          color: Color(0xff121212)),
                    ),
                    GestureDetector(
                      onTap: () {
                        controller.clearSimulatorFields();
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
                SizedBox(height: 6.h),
                Text(
                  "See how extra payments can save you money",
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),
                ),
                SizedBox(height: 24.h),
                Text(
                  "Overpayment Type",
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff121212)),
                ),
                Text(
                  "Select one or both options",
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff999999)),
                ),
                SizedBox(height: 12.h),
                
                // Monthly Overpayment Option
                Obx(() => GestureDetector(
                  onTap: () => controller.toggleOverpaymentType('monthly'),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    height: 52.h,
                    decoration: BoxDecoration(
                      color: Color(0xffF9F9F9),
                      border: Border.all(
                        color: controller.isMonthlySelected.value 
                            ? Color(0xff121212) 
                            : Color(0xffE0E0E0),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      children: [
                        _customCheckbox(controller.isMonthlySelected.value),
                        SizedBox(width: 12.w),
                        Text(
                          "Monthly Overpayment",
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff121212)),
                        ),
                      ],
                    ),
                  ),
                )),
                
                Obx(() => controller.isMonthlySelected.value 
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16.h),
                        Text(
                          "Monthly Overpayment Amount",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          hintText: "e.g. £ 500",
                          controller: controller.monthlyAmountCntrl,
                          height: 48.h,
                          radius: 8.r,
                          keyboardType: TextInputType.number,
                          leftIcon: Text(
                            "£",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff121212)),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          "Enter the additional amount you want to pay each month",
                          style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff999999)),
                        ),
                      ],
                    )
                  : SizedBox.shrink()
                ),
                
                SizedBox(height: 16.h),
                Divider(color: Color(0xffE0E0E0)),
                SizedBox(height: 16.h),

                // Lump Sum Payment Option
                Obx(() => GestureDetector(
                  onTap: () => controller.toggleOverpaymentType('lump_sum'),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    height: 52.h,
                    decoration: BoxDecoration(
                      color: Color(0xffF9F9F9),
                      border: Border.all(
                        color: controller.isLumpSumSelected.value 
                            ? Color(0xff121212) 
                            : Color(0xffE0E0E0),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      children: [
                        _customCheckbox(controller.isLumpSumSelected.value),
                        SizedBox(width: 12.w),
                        Text(
                          "Lump Sum Payment",
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff121212)),
                        ),
                      ],
                    ),
                  ),
                )),

                Obx(() => controller.isLumpSumSelected.value 
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16.h),
                        Text(
                          "Lump Sum Amount",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          hintText: "e.g. £ 500",
                          controller: controller.lumpSumAmountCntrl,
                          height: 48.h,
                          radius: 8.r,
                          keyboardType: TextInputType.number,
                          leftIcon: Text(
                            "£",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff121212)),
                            ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          "Date of Lump Sum",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(height: 8.h),
                        GestureDetector(
                          onTap: () => _selectDate(context),
                          child: AbsorbPointer(
                            child: CustomTextField(
                              hintText: "DD/MM/YYYY",
                              controller: controller.lumpSumDateCntrl,
                              height: 48.h,
                              radius: 8.r,
                              rightIcon: Icon(Icons.calendar_today_outlined, color: Color(0xff999999), size: 20.sp),
                            ),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          "Enter the date you plan to make this payment",
                          style: AppTextStyle.style(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff999999)),
                        ),
                      ],
                    )
                  : SizedBox.shrink()
                ),

                SizedBox(height: 32.h),
                Obx(() => controller.isSimulatorLoading.value 
                  ? Center(child: CircularProgressIndicator())
                  : CustomElevatedButton(
                      onPressed: () => controller.addSimulatorInfo(),
                      text: 'Calculate Savings',
                      height: 48.h,
                    )
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _customCheckbox(bool isSelected) {
    return Container(
      width: 20.h,
      height: 20.h,
      decoration: BoxDecoration(
        color: isSelected ? Color(0xffBC8E76) : Colors.transparent,
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
          color: isSelected ? Color(0xffBC8E76) : Color(0xffE0E0E0),
          width: 1,
        ),
      ),
      child: isSelected 
          ? Icon(Icons.check, size: 14.h, color: Colors.white) 
          : null,
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      controller.lumpSumDateCntrl.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }
}