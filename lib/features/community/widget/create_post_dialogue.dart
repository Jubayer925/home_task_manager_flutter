import 'dart:convert';
import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/community_controller.dart';
import '../data/model/categories_model.dart';
import 'package:flutter_quill/flutter_quill.dart';





class CreatePostDialogue extends StatefulWidget {
  const CreatePostDialogue({super.key});

  @override
  State<CreatePostDialogue> createState() => _CreatePostDialogueState();
}

class _CreatePostDialogueState extends State<CreatePostDialogue> {

  final TextEditingController titleController = TextEditingController();

  final communityController = Get.find<CommunityController>();
  CategoryList? selectedCategory;

  final _formKey = GlobalKey<FormState>();

  late QuillController _quillController;
  final FocusNode _editorFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  bool showToolbar = false;

  @override
  void initState() {
    super.initState();

    _quillController = QuillController.basic();

    if (communityController.categoryList.isNotEmpty) {
      selectedCategory = communityController.categoryList.first;
    }

    _editorFocusNode.addListener(() {
      setState(() {
        showToolbar = _editorFocusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _quillController.dispose();
    _editorFocusNode.dispose();
    _scrollController.dispose();
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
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
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Create a Post",
                        style: AppTextStyle.style(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xff121212),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset(
                          AppImages.crossSvg,
                          height: 24.h,
                          width: 24.h,
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: 20.h),

                  /// TITLE
                  Text(
                    "Title",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff121212),
                    ),
                  ),
                  SizedBox(height: 10.h),

                  CustomTextField(
                    hintText: "What’s on your mind?",
                    controller: titleController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Title is required';
                      }
                      return null;
                    },
                    height: 48.h,
                  ),

                  SizedBox(height: 18.h),

                  /// CATEGORY
                  Text(
                    "Category",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff121212),
                    ),
                  ),

                  const SizedBox(height: 6),

                  DropdownButtonHideUnderline(
                    child: DropdownButton2<CategoryList>(
                      isExpanded: true,
                      value: selectedCategory,
                      hint: const Text('Select category'),
                      items: communityController.categoryList.map((category) {
                        return DropdownMenuItem<CategoryList>(
                          value: category,
                          child: Text(category.name ?? ''),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                      buttonStyleData: ButtonStyleData(
                        height: 48,
                        padding: EdgeInsets.only(right: 12.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade400),
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// DESCRIPTION
                  Text(
                    "Talking Point",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff121212),
                    ),
                  ),

                  SizedBox(height: 10.h),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xffCFDBD5)),
                    ),
                    child: Column(
                      children: [

                        /// TOOLBAR
                        if (showToolbar)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 0.w),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(10),
                              ),
                            ),

                            child: QuillSimpleToolbar(
                              controller: _quillController,
                              config: const QuillSimpleToolbarConfig(
                                multiRowsDisplay: false,
                                showColorButton: false,
                                showBackgroundColorButton: false,
                                showCodeBlock: false,
                                showQuote: false,
                                showSearchButton: false,
                                decoration: BoxDecoration(
                                  color: Colors.transparent
                                ),
                              ),
                            ),
                          ),

                        /// DIVIDER
                        if (showToolbar)
                          Divider(height: 1, color: Color(0xffCFDBD5)),

                        /// EDITOR
                        Container(
                          height: 200.h,
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 14.h,
                          ),
                          child: QuillEditor(
                            controller: _quillController,
                            focusNode: _editorFocusNode,
                            scrollController: _scrollController,
                            config:  QuillEditorConfig(
                              placeholder: "Share your thoughts with the community...",
                              padding: EdgeInsets.zero,
                              onTapOutsideEnabled: true,
                              customStyles: DefaultStyles(
                                placeHolder: DefaultTextBlockStyle(
                                  TextStyle(
                                    color: AppColors.c979797,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  const HorizontalSpacing(0, 0),
                                  const VerticalSpacing(0, 0),
                                  const VerticalSpacing(0, 0),
                                  null,
                                ),
                              ),
                            ),

                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h),

                  /// BUTTON
                  Obx(() {
                    return CustomElevatedButton(
                      onPressed: communityController.isLoadingPost.value
                          ? null
                          : () async {

                        final isValid =
                            _formKey.currentState?.validate() ?? false;
                        if (!isValid) return;

                        final description = _quillController.document.toPlainText().trim();

                        final deltaJson = jsonEncode(
                          _quillController.document.toDelta().toJson(),
                        );

                        print("Talking Point Delta:");
                        print(deltaJson);


                        if (description.isEmpty) {
                          Get.snackbar(
                            'Validation Error',
                            'Please share your thoughts',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                          return;
                        }

                        if (selectedCategory == null) {
                          Get.snackbar(
                            'Validation Error',
                            'Please select a category',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                          return;
                        }

                        final success =
                        await communityController.addPostInfo(
                          categoryId: selectedCategory!.id,
                          title: titleController.text.trim(),
                          description: jsonEncode(
                            _quillController.document
                                .toDelta()
                                .toJson(),
                          ),
                        );

                        if (success == true) {
                          Navigator.pop(context);
                          Fluttertoast.showToast(msg: "Post created successfully");

                          // Get.back();
                          // Get.snackbar(
                          //   'Success',
                          //   'Post created successfully',
                          //   snackPosition: SnackPosition.BOTTOM,
                          // );
                        }
                      },
                      child: communityController.isLoadingPost.value
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : Text(
                        'Post',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      height: 36.h,
                    );
                  }),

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

