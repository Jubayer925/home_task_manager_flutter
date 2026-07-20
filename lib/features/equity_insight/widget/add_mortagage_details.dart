import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/equity_insight/controller/add_mortgage_controller.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/custom_info_widget.dart';
import '../../../util/app_constants/app_info_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../settings/controller/settings_controller.dart';
import 'package:intl/intl.dart';

class AddMortgageDialogue extends StatefulWidget {
  AddMortgageDialogue({super.key});

  @override
  State<AddMortgageDialogue> createState() => _AddMortgageDialogueState();
}

class _AddMortgageDialogueState extends State<AddMortgageDialogue> {
  final AddMortgageController controller = Get.find<AddMortgageController>();
  final SettingsController settingsController = Get.find<SettingsController>();
  final TextEditingController fixedYearController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController fixedMonthController = TextEditingController();
  final TextEditingController interestController = TextEditingController();
  final TextEditingController totalYearController = TextEditingController();
  final TextEditingController totalMonthController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  final NumberFormat _numberFormat = NumberFormat('#,###');

  @override
  void initState() {
    super.initState();
    amountController.addListener(_formatAmountInput);
    final data = controller.previewMortgageData?.data;
    if (data != null && data.id != null) {
      if (data.startDate != null) {
        dateController.text = "${data.startDate!.year.toString().padLeft(4, '0')}-${data.startDate!.month.toString().padLeft(2, '0')}-${data.startDate!.day.toString().padLeft(2, '0')}";
      }
      if (data.loanAmount != null) {
        amountController.text = _numberFormat.format(data.loanAmount);
      }
      if (data.fixedTerm != null) {
        int ft = data.fixedTerm!.toInt();
        fixedYearController.text = (ft ~/ 12).toString();
        fixedMonthController.text = (ft % 12).toString();
      }
      if (data.totalTerm != null) {
        int tt = data.totalTerm!.toInt();
        totalYearController.text = (tt ~/ 12).toString();
        totalMonthController.text = (tt % 12).toString();
      }
      if (data.interestRate != null) {
        interestController.text = data.interestRate.toString();
      }
      if (data.postInterestRate != null) {
        rateController.text = data.postInterestRate.toString();
      }
    }
  }

  void _formatAmountInput() {
    String text = amountController.text.replaceAll(',', '');
    if (text.isEmpty) return;

    final parts = text.split('.');
    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    if (integerPart.isEmpty) return;

    try {
      final double value = double.parse(integerPart);
      String newText = _numberFormat.format(value) + decimalPart;

      if (amountController.text != newText) {
        amountController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
        );
      }
    } catch (e) {
      // Ignore if parse fails
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Dialog(
          backgroundColor: Colors.white,
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: Form(
              key: _formKey,
              autovalidateMode: _autovalidateMode,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.mortgageDataModel?.data?.mortgageId != null 
                                ? "Update Mortgage Details" 
                                : "Add Mortgage Details",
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
                      Text(
                        "Mortgage Type",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                      SizedBox(height: 10.h),
                      Obx(
                        () => GestureDetector(
                          onTap: () =>
                              controller.selectDocumentType('Fixed Rate'),
                          child: Container(
                            height: 38.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: controller.selectedDocumentType.value ==
                                      'Fixed Rate'
                                  ? Color(0xfff1f1f1)
                                  : Colors.transparent,
                              border: Border.all(
                                width: 1,
                                color: controller.selectedDocumentType.value == 'Fixed Rate'
                                    ? Color(0xff121212)
                                    : Color(0xffCFDBD5),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: Text(
                                "Fixed Rate",
                                style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff121212)),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Currently supports fixed-rate mortgage only. Variable and tracker rates coming soon",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                      
                      // start date
                      SizedBox(height: 18.h),
                      Row(
                        children: [
                          Text(
                            "Start Date",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 5.w,),
                          CustomInfoWidget(text: InfoTextName.startDateFixed, offset: Offset(250, 20),)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: dateController,
                        read: true,
                        rightIcon: SvgPicture.asset(AppImages.calendarIcon,
                            height: 20.h, width: 20.w),
                        onRightTap: () async {
                          FocusScope.of(context).requestFocus(FocusNode());
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null) {
                            dateController.text =
                                "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                          }
                        },
                        hintText: "DD/MM/YYYY",
                        fieldColor: Colors.transparent,
                        borderColor: Color(0xffebebeb),
                        height: 45.h,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a date';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 18.h),

                      // Mortgage amount
                      Row(
                        children: [
                          Text(
                            "Mortgage Amount",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 5.w,),
                          CustomInfoWidget(text: InfoTextName.mortgageAmountFixed, offset: Offset(220, 20),)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        hintText: "e.g., 500",
                        controller: amountController,
                        height: 48.h,
                        rightIcon: Text(
                          "\£",
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Amount is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Enter the original loan amount",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                      SizedBox(height: 18.h),

                      Row(
                        children: [
                          Text(
                            "Fixed Term",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 5,),
                          CustomInfoWidget(text: InfoTextName.fixedTermFixed, offset: Offset(180, 20),)
                        ],
                      ),
                      SizedBox(height: 18.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CustomTextField(
                              hintText: "10",
                              controller: fixedYearController,
                              height: 48.h,
                              rightIcon: Text(
                                "Years",
                                style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff121212)),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(
                            width: 12.w,
                          ),
                          Expanded(
                            child: CustomTextField(
                              hintText: "4",
                              controller: fixedMonthController,
                              height: 48.h,
                              rightIcon: Text(
                                "Months",
                                style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff121212)),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),

                      // Fixed interest rate
                      Row(
                        children: [
                          Text(
                            "Fixed Interest Rate",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 5.w,),
                          CustomInfoWidget(text: InfoTextName.fixedInterestRateFixed, offset: Offset(210, 20),)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        hintText: "0",
                        controller: interestController,
                        height: 48.h,
                        rightIcon: Text(
                          "%",
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 18.h),

                      // total term
                      Row(
                        children: [
                          Text(
                            "Total Term",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 5.w,),
                          CustomInfoWidget(text: InfoTextName.totalTermFixed, offset: Offset(180, 20),)
                        ],
                      ),
                      SizedBox(height: 18.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CustomTextField(
                              hintText: "10",
                              controller: totalYearController,
                              height: 48.h,
                              rightIcon: Text(
                                "Years",
                                style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff121212)),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(
                            width: 12.w,
                          ),
                          Expanded(
                            child: CustomTextField(
                              hintText: "4",
                              controller: totalMonthController,
                              height: 48.h,
                              rightIcon: Text(
                                "Months",
                                style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff121212)),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),

                      Row(
                        children: [
                          Text(
                            "Standard Mortgage Rate",
                            style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff121212)),
                          ),
                          SizedBox(width: 5.w,),
                          CustomInfoWidget(text: InfoTextName.standardMortgageRateFixed, offset: Offset(180, 20),)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        hintText: "0",
                        controller: rateController,
                        height: 48.h,
                        rightIcon: Text(
                          "%",
                          style: AppTextStyle.style(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30.h),
                      Obx(() => CustomElevatedButton(
                            onPressed: controller.isLoadingMortgage.value
                                ? null
                                : () async {
                                  if (controller.selectedDocumentType.isEmpty) {
                                      Fluttertoast.showToast(msg: 'Please select a mortgage type');
                                      return;
                                    }

                                    if (_formKey.currentState!.validate()) {
                                      final int fixedY = int.tryParse(fixedYearController.text) ?? 0;
                                      final int fixedM = int.tryParse(fixedMonthController.text) ?? 0;
                                      final int fixedTerm = (fixedY * 12) + fixedM;

                                      final int totalY = int.tryParse(totalYearController.text) ?? 0;
                                      final int totalM = int.tryParse(totalMonthController.text) ?? 0;
                                      final int totalTerm = (totalY * 12) + totalM;

                                      final propertyValuation = settingsController.profileModel.value?.data?.user?.addresses?.propertyValue;

                                      bool? success = false;
                                      final int? existingId = controller.mortgageDataModel?.data?.mortgageId;
                                      final String formattedLoanAmount = amountController.text.replaceAll(',', '');

                                      if (existingId != null) {
                                        success = await controller.updateMortgage(
                                          id: existingId,
                                          startDate: dateController.text,
                                          loanAmount: formattedLoanAmount,
                                          fixedTerm: fixedTerm,
                                          totalTerm: totalTerm,
                                          interestRate: interestController.text,
                                          postInterestRate: rateController.text,
                                          propertyValuation: propertyValuation,
                                        );
                                      } else {
                                        success = await controller.addMortgage(
                                          startDate: dateController.text,
                                          loanAmount: formattedLoanAmount,
                                          fixedTerm: fixedTerm,
                                          totalTerm: totalTerm,
                                          interestRate: interestController.text,
                                          postInterestRate: rateController.text,
                                          propertyValuation: propertyValuation,
                                        );
                                      }

                                      if (success == true) {
                                        Navigator.pop(context);
                                        Fluttertoast.showToast(msg: existingId != null ? 'Mortgage updated successfully' : 'Mortgage added successfully');
                                      }
                                    } else {
                                      setState(() {
                                        _autovalidateMode = AutovalidateMode.onUserInteraction;
                                      });
                                    }
                                  },
                            text: 'Save Mortgage Details',
                            height: 36.h,
                          )),
                      SizedBox(height: 5.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Obx(() {
          if (controller.isLoadingMortgage.value) {
            return Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFFBF816C), // AppColors.btnColor
                  ),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }
}
