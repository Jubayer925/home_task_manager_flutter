
import 'dart:convert';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/community_controller.dart';
import '../data/model/article_model.dart';
import '../data/model/categories_model.dart';

class EditCreatePostDialogue extends StatefulWidget {
  final ArticleData post;

  const EditCreatePostDialogue({super.key, required this.post,});

  @override
  State<EditCreatePostDialogue> createState() =>
      _EditCreatePostDialogueState();
}

class _EditCreatePostDialogueState extends State<EditCreatePostDialogue> {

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

    /// ---------- PREFILL TITLE ----------
    titleController.text = widget.post.title ?? "";

    /// ---------- PREFILL DESCRIPTION ----------
    final docJson = jsonDecode(widget.post.description ?? '[]');

    _quillController = QuillController(
      document: Document.fromJson(docJson),
      selection: const TextSelection.collapsed(offset: 0),
    );

    /// ---------- CATEGORY SELECT ----------
    if (communityController.categoryList.isNotEmpty) {
      final postCategoryId =
          widget.post.articlesCategoryId ??
              widget.post.articleCategory?.id;

      selectedCategory =
          communityController.categoryList.firstWhereOrNull(
                (c) => c.id == postCategoryId,
          );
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
    /// ===== SAME DESIGN AS CREATE =====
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
            padding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  /// HEADER
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Edit Post",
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
                      if (value == null ||
                          value.trim().isEmpty) {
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
                      items: communityController
                          .categoryList
                          .map((category) {
                        return DropdownMenuItem<CategoryList>(
                          value: category,
                          child:
                          Text(category.name ?? ''),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                      buttonStyleData: ButtonStyleData(
                        height: 48,
                        padding:
                        EdgeInsets.only(right: 12.w),
                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(8),
                          border: Border.all(
                              color:
                              Colors.grey.shade400),
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// TALKING POINT (SAME)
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
                      borderRadius:
                      BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xffCFDBD5)),
                    ),
                    child: Column(
                      children: [

                        if (showToolbar)
                          QuillSimpleToolbar(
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

                        if (showToolbar)
                          Divider(
                              height: 1,
                              color: Color(0xffCFDBD5)),

                        Container(
                          height: 200.h,
                          padding:
                          EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 14.h,
                          ),
                          child: QuillEditor(
                            controller: _quillController,
                            focusNode:
                            _editorFocusNode,
                            scrollController:
                            _scrollController,
                            config:
                            const QuillEditorConfig(
                              padding:
                              EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h),

                  /// UPDATE BUTTON
                  Obx(() {
                    return CustomElevatedButton(
                      onPressed: communityController
                          .isLoadingPost.value
                          ? null
                          : () async {

                        final isValid = _formKey.currentState?.validate() ?? false;
                        if (!isValid) return;

                        final deltaJson =
                        jsonEncode(_quillController.document.toDelta().toJson(),);

                        final success = await communityController.updatePostInfo(
                          postId: widget.post.id,
                          categoryId: selectedCategory!.id,
                          title: titleController.text.trim(),
                          description: deltaJson,
                        );



                        if (success==true) {
                          Navigator.pop(context);
                          Fluttertoast.showToast(
                            msg: "Post updated successfully",
                          );

                        }
                      },
                      height: 36.h,
                      child: communityController.isLoadingEditPost.value
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : Text(
                        'Update',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight:
                          FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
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
