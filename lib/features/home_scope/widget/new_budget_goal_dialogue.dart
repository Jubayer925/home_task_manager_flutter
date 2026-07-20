import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../the_vault/data/model/budget_response_model.dart';
import '../controller/add_new_budget_controller.dart';


class AddNewBudgetGoalDialogue extends StatefulWidget {

  final bool isEdit;
  final Budget? budget;

  const AddNewBudgetGoalDialogue({
    super.key,
    this.isEdit = false,
    this.budget,
  });

  @override
  State<AddNewBudgetGoalDialogue> createState() => _AddNewBudgetGoalDialogueState();
}

class _AddNewBudgetGoalDialogueState extends State<AddNewBudgetGoalDialogue> {
  final controller = Get.find<AddNewBudgetController>();

  @override
  void initState() {
    super.initState();
    controller.currentSavingController.addListener(_formatCurrentSavingInput);
    controller.targetAmountController.addListener(_formatTargetAmountInput);
    _setEditData();
  }

  @override
  void dispose() {
    controller.currentSavingController.removeListener(_formatCurrentSavingInput);
    controller.targetAmountController.removeListener(_formatTargetAmountInput);
    super.dispose();
  }

  final NumberFormat _numberFormat = NumberFormat('#,###');

  void _formatCurrentSavingInput() {
    String text = controller.currentSavingController.text.replaceAll(',', '');
    if (text.isEmpty) return;
    
    final parts = text.split('.');
    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    if (integerPart.isEmpty) return;

    try {
      final double value = double.parse(integerPart);
      String newText = _numberFormat.format(value) + decimalPart;

      if (controller.currentSavingController.text != newText) {
        controller.currentSavingController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
        );
      }
    } catch (e) {
      // Ignore parsing errors
    }
  }

  void _formatTargetAmountInput() {
    String text = controller.targetAmountController.text.replaceAll(',', '');
    if (text.isEmpty) return;
    
    final parts = text.split('.');
    String integerPart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    if (integerPart.isEmpty) return;

    try {
      final double value = double.parse(integerPart);
      String newText = _numberFormat.format(value) + decimalPart;

      if (controller.targetAmountController.text != newText) {
        controller.targetAmountController.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
        );
      }
    } catch (e) {
      // Ignore parsing errors
    }
  }

  /// Prefill (SAFE: only once)
  void _setEditData() {
    if (widget.isEdit && widget.budget != null) {
      controller.descriptionController.text = widget.budget!.goal ?? "";
      
      final currentSavingsVal = widget.budget!.savings ?? 0;
      final targetAmountVal = widget.budget!.target ?? 0;

      controller.currentSavingController.text =
          (currentSavingsVal == currentSavingsVal.toInt())
              ? currentSavingsVal.toStringAsFixed(0)
              : currentSavingsVal.toString();
              
      controller.targetAmountController.text =
          (targetAmountVal == targetAmountVal.toInt())
              ? targetAmountVal.toStringAsFixed(0)
              : targetAmountVal.toString();

      if (widget.budget!.targetDate != null) {
        final d = widget.budget!.targetDate!;

        final formatted =
            "${d.day.toString().padLeft(2, '0')}/"
            "${d.month.toString().padLeft(2, '0')}/"
            "${d.year}";

        controller.dateController.text = formatted;
        controller.selectedDate.value = formatted;

        ///  AUTO SELECT MONTH
        final today = DateTime.now();
        final diffMonths =
            (d.year - today.year) * 12 + (d.month - today.month);

        if (diffMonths == 1) {
          controller.selectedMonth.value = 'one';
        } else if (diffMonths == 2) {
          controller.selectedMonth.value = 'two';
        } else if (diffMonths == 3) {
          controller.selectedMonth.value = 'three';
        } else if (diffMonths == 4) {
          controller.selectedMonth.value = 'four';
        } else {
          controller.selectedMonth.value = '';
        }
      }
    } else {
      controller.reset();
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
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                ///  TITLE (dynamic only)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.isEdit ? "Edit Budget Goal" : "Add New Budget Goal",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: Color(0xff121212),
                      ),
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

                ///-------------- Goal Description -----------------------------
                Text(
                  "Goal Description",
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: "Goal",
                  controller: controller.descriptionController,
                  height: 48.h,
                ),
                Obx(() => controller.budgetDescriptionError.value.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Text(
                    controller.budgetDescriptionError.value,
                    style: TextStyle(color: Colors.red, fontSize: 11.sp),
                  ),
                )),
                SizedBox(height: 18.h),

                ///--------------Current Savings--------------------------------
                Text(
                  "Current Saving",
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: "0.00",
                  leftIcon: Text("£"),
                  controller: controller.currentSavingController,
                  height: 48.h,
                ),

                SizedBox(height: 18.h),

                ///-------------- Target Amount ----------------------------------
                Text("Target Amount"),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: "0.00",
                  leftIcon: Text("£"),
                  controller: controller.targetAmountController,
                  height: 48.h,
                ),

                SizedBox(height: 18.h),

                ///-------------- Date -----------------------------------------
                Text("Target Date"),
                SizedBox(height: 10.h),

                CustomTextField(
                  controller: controller.dateController,
                  read: true,
                  rightIcon: SvgPicture.asset(AppImages.calendarIcon),
                  onRightTap: () => controller.pickStartDate(context),
                  hintText: "DD/MM/YYYY",
                  height: 45.h,
                ),

                SizedBox(height: 10.h),

                ///-------------- Month Buttons --------------------------------
                Obx(() => SizedBox(
                  height: 30.h,
                  child: Row(
                    children: [
                      _monthItem("1 Month", "one"),
                      _monthItem("2 Month", "two"),
                      _monthItem("3 Month", "three"),
                      _monthItem("4 Month", "four"),
                    ],
                  ),
                )),


                SizedBox(height: 30.h),

                ///  BUTTON (dynamic logic)
                Obx(
                      () => CustomElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () async {

                      if (!controller.validateForm()) return;

                      bool success;

                      if (widget.isEdit) {
                        success = await controller.updateGoal(
                          id: widget.budget!.id!,
                          goal: controller.descriptionController.text.trim(),
                          saving: controller.currentSavingController.text.replaceAll(',', ''),
                          target: controller.targetAmountController.text.replaceAll(',', ''),
                          targetDate: controller.dateController.text,
                        );
                      } else {
                        success = await controller.createGoal(
                          goal: controller.descriptionController.text.trim(),
                          saving: controller.currentSavingController.text.replaceAll(',', ''),
                          target: controller.targetAmountController.text.replaceAll(',', ''),
                          targetDate: controller.dateController.text,
                        );
                      }

                      if (success) {
                        controller.reset();
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      }
                    },
                    height: 36.h,
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                      widget.isEdit ? "Update Goal" : "Create Goal",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _monthItem(String title, String value) {
    final controller = Get.find<AddNewBudgetController>();

    final isSelected = controller.selectedMonth.value == value;

    return Expanded(
      child: GestureDetector(
        onTap: () => controller.selectDocumentType(value),
        child: Container(
          alignment: Alignment.center,
          margin: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xffBF816C) : Colors.transparent,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Color(0xff666666),
            ),
          ),
        ),
      ),
    );
  }
}



