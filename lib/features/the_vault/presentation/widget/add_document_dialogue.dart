import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/the_vault/presentation/widget/reminder_widget.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../common/button/custom_elevated_button.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/vault_controller.dart';

class AddDocumentDialogue extends StatefulWidget {
  const AddDocumentDialogue({super.key});

  @override
  State<AddDocumentDialogue> createState() => _AddDocumentDialogueState();
}

class _AddDocumentDialogueState extends State<AddDocumentDialogue> {
  final VaultController controller = Get.find<VaultController>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController providerController = TextEditingController();
  final TextEditingController productController = TextEditingController();
  final TextEditingController otherController = TextEditingController();
  final TextEditingController activationDateController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();

  bool imageError = false;
  bool nameError = false;
  bool typeError = false;
  bool coverageError = false;
  bool activationError = false;
  bool expiryError = false;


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
              ListTile(
                leading: const Icon(Icons.file_present),
                title: const Text('Files'),
                onTap: () async {
                  FilePickerResult? result =
                  await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: ['jpg', 'png', 'pdf'],
                  );
                  if (result != null) {
                    controller.selectedImage.value =
                        XFile(result.files.single.path!);
                  }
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
    return Obx(()=>Stack(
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
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Add Document",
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
                      "Upload Document",
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      height: 128.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: Color(0xfff6edea)
                      ),
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                            dashPattern: [8, 8],
                            strokeWidth: 1.5,
                            radius: Radius.circular(16),
                            color: Color(0xffbf816c)
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Upload Document",
                                  style: AppTextStyle.style(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff000000)),
                                ),
                                SizedBox(height: 10.h),
                                Obx(() => Text(
                                  controller.selectedImage.value == null ?
                                  "JPEG, PNG, and PDF, up to 50MB" :  controller.selectedImage.value!.path.toString(),
                                  maxLines: 2, overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xff000000)),
                                ),),
                                SizedBox(height: 12.h),
                                GestureDetector(
                                  onTap: () {
                                    _showPicker(context);
                                    if (imageError) setState(() => imageError = false);
                                  },
                                  child: Container(
                                    height: 24.h,
                                    width: 70.w,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6.r),
                                        color: Colors.transparent,
                                        border: Border.all(width: 1, color: Colors.black54)
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Browse",
                                        style: AppTextStyle.style(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff000000)),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (imageError) ...[
                      SizedBox(height: 4.h),
                      Text('Document file is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                    ],
                    SizedBox(height: 18.h),
                    Text(
                      "Document Name",
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 10.h),
                    SizedBox(
                      height: 48.h,
                      child: CustomTextField(
                        height: 48.h,
                        controller: nameController,
                        hintText: "e.g; Home Insurance",
                        onChanged: (val) {
                          if (nameError) setState(() => nameError = false);
                        },
                      ),
                    ),
                    if (nameError) ...[
                      SizedBox(height: 4.h),
                      Text('Document name is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                    ],
                    SizedBox(height: 18.h),
                    Text(
                      "Document Type",
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 10.h),
                    Obx(
                          () => Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                controller.selectDocumentType('Insurance');
                                if (typeError) setState(() => typeError = false);
                              },
                              child: Container(
                                height: 38.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: controller.selectedDocumentType.value == 'Insurance'
                                      ? Color(0xfff1f1f1)
                                      : Colors.transparent,
                                  border: Border.all(
                                    width: 1,
                                    color: controller.selectedDocumentType.value == 'Insurance'
                                        ? Color(0xff121212)
                                        : Color(0xffCFDBD5),
                                  ),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: Text(
                                    "Insurance",
                                    style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff121212)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                controller.selectDocumentType('Warranty');
                                if (typeError) setState(() => typeError = false);
                              },
                              child: Container(
                                height: 38.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: controller.selectedDocumentType.value == 'Warranty'
                                      ? Color(0xfff1f1f1)
                                      : Colors.transparent,
                                  border: Border.all(
                                    width: 1,
                                    color: controller.selectedDocumentType.value == 'Warranty'
                                        ? Color(0xff121212)
                                        : Color(0xffCFDBD5),
                                  ),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: Text(
                                    "Warranty",
                                    style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff121212)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Obx(
                          () => GestureDetector(
                        onTap: () {
                          controller.selectDocumentType('Other');
                          if (typeError) setState(() => typeError = false);
                        },
                        child: Container(
                          height: 38.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: controller.selectedDocumentType.value == 'Other'
                                ? Color(0xfff1f1f1)
                                : Colors.transparent,
                            border: Border.all(
                              width: 1,
                              color: controller.selectedDocumentType.value == 'Other'
                                  ? Color(0xff121212)
                                  : Color(0xffCFDBD5),
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Center(
                            child: Text(
                              "Other",
                              style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff121212)),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (typeError) ...[
                      SizedBox(height: 4.h),
                      Text('Document type is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                    ],
                    Obx(() {
                      final selectedType = controller.selectedDocumentType.value;
                      if (selectedType.isEmpty || selectedType == 'Other') {
                        return const SizedBox.shrink();
                      }
                      final String labelText;
                      final TextEditingController activeController;
                      if (selectedType == 'Warranty') {
                        labelText = 'Product';
                        activeController = productController;
                      } else {
                        labelText = 'Provider';
                        activeController = providerController;
                      }
                      return Padding(
                        padding: EdgeInsets.only(top: 18.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              labelText,
                              style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff121212)),
                            ),
                            SizedBox(height: 10.h),
                            SizedBox(
                              height: 48.h,
                              child: CustomTextField(
                                height: 48.h,
                                controller: activeController,
                                hintText: labelText,
                                onChanged: (val) {
                                  if (coverageError) setState(() => coverageError = false);
                                },
                              ),
                            ),
                            if (coverageError) ...[
                              SizedBox(height: 4.h),
                              Text('$labelText is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                            ],
                          ],
                        ),
                      );
                    }),
                    SizedBox(height: 18.h),
                    Text(
                      "Date of Activation",
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: activationDateController,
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
                          activationDateController.text =
                          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                          if (activationError) setState(() => activationError = false);
                        }
                      },
                      hintText: "DD/MM/YYYY",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    if (activationError) ...[
                      SizedBox(height: 4.h),
                      Text('Activation date is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                    ],
                    SizedBox(height: 18.h),
                    Text(
                      "Expiry Date",
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: expiryDateController,
                      read: true,
                      rightIcon: SvgPicture.asset(AppImages.calendarIcon,
                          height: 20.h, width: 20.w),
                      onRightTap: () async {
                        FocusScope.of(context).requestFocus(FocusNode());
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate != null) {
                          expiryDateController.text =
                          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                          if (expiryError) setState(() => expiryError = false);
                        }
                      },
                      hintText: "DD/MM/YYYY",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    if (expiryError) ...[
                      SizedBox(height: 4.h),
                      Text('Expiry date is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                    ],
                    SizedBox(height: 18.h),
                    ReminderWidget(controller: controller),
                    SizedBox(height: 30.h),



                    ///===============Button =======================================
                    CustomElevatedButton(
                      onPressed: () async {
                        // Validation
                        bool hasError = false;
                        if (controller.selectedImage.value == null) {
                          imageError = true;
                          hasError = true;
                        }
                        if (nameController.text.isEmpty) {
                          nameError = true;
                          hasError = true;
                        }
                        final String selectedType = controller.selectedDocumentType.value;
                        if (selectedType.isEmpty) {
                          typeError = true;
                          hasError = true;
                        }
                        
                        final String labelText;
                        final String coverageValue;
                        if (selectedType == 'Warranty') {
                          labelText = 'Product';
                          coverageValue = productController.text.trim();
                        } else if (selectedType == 'Insurance') {
                          labelText = 'Provider';
                          coverageValue = providerController.text.trim();
                        } else {
                          labelText = 'Other';
                          coverageValue = 'Other';
                        }

                        if (selectedType != 'Other' && coverageValue.isEmpty) {
                          coverageError = true;
                          hasError = true;
                        }
                        if (activationDateController.text.isEmpty) {
                          activationError = true;
                          hasError = true;
                        }
                        if (expiryDateController.text.isEmpty) {
                          expiryError = true;
                          hasError = true;
                        }

                        if (hasError) {
                          setState(() {});
                          return;
                        }

                        // Call API
                        bool? success = await controller.add(
                          file: controller.selectedImage.value,
                          name: nameController.text.trim(),
                          type: selectedType,
                          activationDate: activationDateController.text,
                          expirationDate: expiryDateController.text,
                          coverage: coverageValue,
                        );

                        if (success == true) {
                          // Clear the form and close dialog
                          controller.selectedImage.value = null;
                          controller.selectedDocumentType.value = '';
                          controller.selectedReminderType.value = null;
                          controller.selectedValue.value = 7;
                          nameController.clear();
                          providerController.clear();
                          productController.clear();
                          otherController.clear();
                          activationDateController.clear();
                          expiryDateController.clear();
                          // Close dialog and refresh main screen
                          Navigator.pop(context, true);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Document added successfully', style: TextStyle(color: Colors.white)),
                              backgroundColor: Colors.green,
                              duration: Duration(seconds: 4),
                            ),
                          );
                        }
                      },
                      text: 'Save Document',
                      // height: 48.h,
                    ),

                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ),

        // ===== Loading Overlay =====
        if (controller.isAddDocumentLoading.value)
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),

      ],
    ));
  }


}

