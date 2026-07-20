import 'package:alexavierhar_flutter/common/button/custom_elevated_button.dart';
import 'package:alexavierhar_flutter/features/support/controller/get_support_controller.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/widgets/cuatom_app_bar.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

class GetSupportScreen extends StatelessWidget {
  static const String routeName = '/get_support_screen';
  GetSupportScreen({super.key});

  final GetSupportController controller = Get.find<GetSupportController>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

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
    return Scaffold(
      drawer: MyCustomDrawer(),
      backgroundColor: AppColors.backGroundColor,
      appBar: CustomAppBar(
        title: 'Get Support',
      ),
      body: Stack(
        children: [

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                autovalidateMode: controller.isSubmitted.value
                    ? AutovalidateMode.always
                    : AutovalidateMode.disabled,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Text(
                      "Need help?",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(
                      height: 6.h,
                    ),
                    Text(
                      "Submit a support request and our team will get back to you shortly.",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff121212),
                      ),
                    ),
                    SizedBox(
                      height: 35.h,
                    ),
                    SameTxt(
                      title: "Full Name",
                    ),
                    SizedBox(
                      height: 8.h,
                    ),


                    SameTxtField(
                      controller: nameController,
                      hint: "Your name",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Full name is required";
                        }
                        return null;
                      },
                      onChanged: (_) {
                        if (controller.isSubmitted.value) {
                          _formKey.currentState!.validate();
                        }
                      },

                    ),


                    SizedBox(
                      height: 15.h,
                    ),
                    SameTxt(
                      title: "Email Address",
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SameTxtField(
                      controller: emailController,
                      hint: "Email address",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Email is required";
                        }
                        if (!GetUtils.isEmail(value.trim())) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                      onChanged: (_) {
                        if (controller.isSubmitted.value) {
                          _formKey.currentState!.validate();
                        }
                      },

                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    SameTxt(
                      title: "Subject",
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SameTxtField(
                        controller: subjectController,
                        hint: "Issue subject",
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Subject is required";
                          }
                          return null;
                        },
                      onChanged: (_) {
                        if (controller.isSubmitted.value) {
                          _formKey.currentState!.validate();
                        }
                      },


                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    SameTxt(
                      title: "Category",
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    Obx(() => Container(
                      height: 48.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xffebe8e5),
                        border:
                        Border.all(width: 1, color: const Color(0xffcfdbd5)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: controller.selectedFrequency.value,
                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            size: 16,
                            color: Color(0xff121212),
                          ),
                          items: controller.categories.map((value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff121212),
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) controller.updateFrequency(val);
                          },
                        ),
                      ),
                    )
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    SameTxt(
                      title: "Message",
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    CustomTextField(
                      hintText: "  Message",
                      controller: messageController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Message cannot be empty";
                        }
                        return null;
                      },
                      onChanged: (_) {
                        if (controller.isSubmitted.value) {
                          _formKey.currentState!.validate();
                        }
                      },

                      fieldColor: Color(0xffebe8e5),
                      height: 110.h,
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Row(
                      children: [
                        SameTxt(
                          title: "Attachment ",
                        ),
                        Text(
                          "(Optional)",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff61605f),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 8.h,),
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
                                  onTap: () => _showPicker(context),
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
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 27.h,),

                    Obx(() => CustomElevatedButton(
                      text: "Submit Ticket",
                      onPressed: controller.isLoading.value
                          ? null
                          : () async {
                        controller.isSubmitted.value = true;

                        if (_formKey.currentState!.validate()) {
                          final isSuccess = await controller.addSupportData(
                            name: nameController.text.trim(),
                            email: emailController.text.trim(),
                            subject: subjectController.text.trim(),
                            message: messageController.text.trim(),
                            category: controller.selectedFrequency.value,
                          );

                          if (isSuccess) {
                            _formKey.currentState!.reset();

                            nameController.clear();
                            emailController.clear();
                            subjectController.clear();
                            messageController.clear();

                            controller.selectedImage.value = null;
                            controller.isSubmitted.value = false;

                            FocusScope.of(context).unfocus(); // keyboard close
                          }
                        }
                      },




                      // onPressed: controller.isLoading.value
                      //     ? null
                      //     : () {
                      //   controller.isSubmitted.value = true;
                      //
                      //   if (_formKey.currentState!.validate()) {
                      //     controller.addSupportData(
                      //       name: nameController.text.trim(),
                      //       email: emailController.text.trim(),
                      //       subject: subjectController.text.trim(),
                      //       message: messageController.text.trim(),
                      //       category: controller.selectedFrequency.value,
                      //     );
                      //   }
                      // },
                    )),

                    SizedBox(height: 20.h,),
                  ],
                ),
              ),
            ),
          ),

          Obx(() {
            if (!controller.isLoading.value) return const SizedBox();
            return Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.25),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: CircularProgressIndicator(color: AppColors.btnColor),
                  ),
                ),
              ),
            );
          }),



        ],
      ),
    );
  }
}


class SameTxtField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;

  const SameTxtField({
    super.key,
    required this.hint,
    required this.controller,
    required this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      hintText: hint,
      controller: controller,
      fieldColor: Color(0xffebe8e5),
      height: 48.h,
      validator: validator,
      onChanged: onChanged,
    );
  }
}



class SameTxt extends StatelessWidget {
  final String title;
  const SameTxt({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "$title",
      style: AppTextStyle.style(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: const Color(0xff121212),
      ),
    );
  }
}
