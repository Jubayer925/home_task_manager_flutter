
import 'dart:convert';
import 'dart:developer';
import 'package:alexavierhar_flutter/features/community/widget/edit_create_post_dialougue_widget.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/helper/time_ago.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import '../controller/community_controller.dart';
import '../data/model/all_comments_response_model.dart';
import '../widget/comment_bottom_sheet_widget.dart';


class ReadMoreScreen extends StatefulWidget {
  static const String routeName = '/read_more_screen';
  final dynamic article;
  final int index;
  final bool isFeature;

  const ReadMoreScreen({super.key, required this.article, required this.index, this.isFeature = false});

  @override
  State<ReadMoreScreen> createState() => _ReadMoreScreenState();
}

class _ReadMoreScreenState extends State<ReadMoreScreen> {
  bool showMenu = false;
  final communityController = Get.find<CommunityController>();
  final settingsController = Get.find<SettingsController>();
  late QuillController _viewController;
  final commentController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final docJson = jsonDecode(widget.article.description ?? '[]');

    _viewController = QuillController(
      document: Document.fromJson(docJson),
      selection: const TextSelection.collapsed(offset: 0),
    );

    _viewController.readOnly = true;
  }
  void _openCommentsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return CommentBottomSheetWidget(article: widget.article);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: Column(
          children: [

            /// HEADER (NOW FIXED)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 8.w, bottom: 12.h, top: 12.h),
                    child: Image.asset(
                      AppImages.arrowBackIcon,
                      height: 40.h,
                      width: 50.w,
                    ),
                  ),
                ),
                if (!widget.isFeature)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        showMenu = !showMenu;
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: Image.asset(
                        AppImages.threeDotMenuIcon,
                        height: 40.h,
                        width: 50.w,
                      ),
                    ),
                  ),
                if (widget.isFeature)
                  SizedBox(width: 50.w), // placeholder to balance the flex if needed, or just nothing
              ],
            ),

            Container(
              height: 1,
              color: const Color(0xffBFAEA6),
            ),

            /// CONTENT AREA
            Expanded(
              child: Stack(
                children: [

                  /// SCROLLABLE CONTENT
                  Obx(() {
                    dynamic article = widget.article;
                    int topIndex = communityController.topCommunityData.indexWhere((e) => e.id == widget.article.id);
                    int popIndex = communityController.articleData.indexWhere((e) => e.id == widget.article.id);

                    if (topIndex != -1) {
                      article = communityController.topCommunityData[topIndex];
                    } else if (popIndex != -1) {
                      article = communityController.articleData[popIndex];
                    }

                    final docJson =
                    jsonDecode(article.description ?? '[]');

                    final viewController = QuillController(
                      document: Document.fromJson(docJson),
                      selection: const TextSelection.collapsed(offset: 0),
                    )..readOnly = true;

                    return SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                            SizedBox(height: 16.h),

                            /// USER
                            Row(
                              children: [
                                SvgPicture.asset(
                                  AppImages.person,
                                  height: 34.h,
                                  width: 34.w,
                                ),
                                SizedBox(width: 12.w),
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      article.user?.name ??
                                          "Unknown",
                                      style: AppTextStyle.style(
                                        fontSize: 14.sp,
                                        fontWeight:
                                        FontWeight.w500,
                                        color: const Color(
                                            0xff121212),
                                      ),
                                    ),
                                    Text(
                                      timeAgo(
                                          article.createdAt),
                                      style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight:
                                        FontWeight.w400,
                                        color: const Color(
                                            0xff121212),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),

                            SizedBox(height: 16.h),

                            /// TITLE
                            Text(
                              article.title ?? "",
                              style: AppTextStyle.style(
                                fontSize: 18.sp,
                                fontWeight:
                                FontWeight.w700,
                                color:
                                const Color(0xff121212),
                              ),
                            ),

                            SizedBox(height: 8.h),

                            /// DESCRIPTION
                            Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(
                                    0xffEAE6E3),
                                borderRadius:
                                BorderRadius.circular(
                                    14.r),
                              ),
                              child: QuillEditor(
                                controller: viewController,
                                focusNode: FocusNode(),
                                scrollController:
                                ScrollController(),
                                config:
                                const QuillEditorConfig(
                                  padding:
                                  EdgeInsets.zero,
                                  showCursor: false,
                                ),
                              ),
                            ),

                            SizedBox(height: 8.h),

                            /// ACTION ROW
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                              children: [
                                Row(
                                  children: [

                                    /// LOVE
                                    GestureDetector(
                                      onTap: () {
                                        if (settingsController.hasEditAccess("Forum")) {
                                          int topIndex = communityController.topCommunityData.indexWhere((e) => e.id == widget.article.id);
                                          int popIndex = communityController.articleData.indexWhere((e) => e.id == widget.article.id);
                                          if (topIndex != -1) {
                                            communityController.toggleFavourite(articleIndex: topIndex, isFeature: true);
                                          } else if (popIndex != -1) {
                                            communityController.toggleFavourite(articleIndex: popIndex, isFeature: false);
                                          }
                                        } else {
                                          settingsController.showEditDeniedMessage();
                                        }
                                      },
                                      child: Container(
                                        decoration:
                                        BoxDecoration(
                                          color:
                                          const Color(
                                              0xffe4e0dd),
                                          borderRadius:
                                          BorderRadius
                                              .circular(
                                              100),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h,),
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(article.isLike ==true ? AppImages.fillFavourite : AppImages.heart, height: 15.h, width: 15.w,),
                                              SizedBox(width: 4.w),
                                              Text(article.likesCount.toString(),
                                                style: AppTextStyle.style(
                                                  fontSize: 12.sp, fontWeight: FontWeight.w400,
                                                  color: const Color(0xff121212),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(width: 10.w),

                                    /// COMMENT
                                    GestureDetector(
                                      onTap: () {
                                        if (settingsController.hasAddAccess("Forum")) {
                                          _openCommentsSheet(context);
                                        } else {
                                          settingsController.showAddDeniedMessage();
                                        }
                                      },
                                      child: Container(
                                        decoration:
                                        BoxDecoration(
                                          color: const Color(0xffe4e0dd),
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h,),
                                          child: Row(
                                            children: [
                                              SvgPicture.asset(
                                                AppImages.comment, height: 15.h, width: 15.w,
                                              ),
                                              SizedBox(width: 4.w),

                                              Text(
                                                widget.article.commentsCount.toString(), style: AppTextStyle.style(fontSize: 12.sp, fontWeight: FontWeight.w400,
                                                  color: const Color(0xff121212),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                /// SHARE
                                GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    padding:
                                    EdgeInsets.symmetric(
                                        horizontal:
                                        12.w,
                                        vertical:
                                        6.h),
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                          0xffBF816C)
                                          .withValues(
                                          alpha:
                                          0.1),
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          100),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppImages
                                              .shareIcon,
                                          width: 14.w,
                                          height: 14.h,
                                        ),
                                        SizedBox(
                                            width: 5.w),
                                        Text(
                                          "Share",
                                          style:
                                          AppTextStyle
                                              .style(
                                            fontSize:
                                            12.sp,
                                            fontWeight:
                                            FontWeight
                                                .w700,
                                            color:
                                            const Color(
                                                0xffBF816C),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  /// OUTSIDE TAP CLOSE
                  if (showMenu)
                    Positioned.fill(
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => showMenu = false),
                        child: Container(
                            color: Colors.transparent),
                      ),
                    ),

                  /// POPUP
                  if (showMenu)
                    Positioned(
                      top: 0,
                      right: 10.w,
                      child: TweenAnimationBuilder<double>(
                        duration:
                        const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        tween: Tween(begin: 0, end: showMenu ? 1 : 0),
                        builder:
                            (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, (1 - value) * -10),
                              child: Transform.scale(
                                scale: 0.95 + (0.05 * value),
                                alignment: Alignment.topRight,
                                child: IgnorePointer(
                                  ignoring:
                                  value == 0,
                                  child: child,
                                ),
                              ),
                            ),
                          );
                        },
                        child: _buildPopup(),
                      ),
                    ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }




  Widget _buildPopup() {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 163.w,
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: 10.w,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            /// EDIT
            InkWell(
              borderRadius: BorderRadius.circular(8.r),
                onTap: () {
                  if (settingsController.hasEditAccess("Forum")) {
                    setState(() => showMenu = false);

                    Future.delayed(const Duration(milliseconds: 150), () {
                      Get.dialog(
                        EditCreatePostDialogue(post: widget.article),
                      );
                    });
                  } else {
                    setState(() => showMenu = false);
                    settingsController.showEditDeniedMessage();
                  }
                },

              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 8.h,
                  horizontal: 6.w,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.editIcon,
                      height: 18.h,
                      width: 18.w,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      "Edit Post",
                      style: AppTextStyle.body14(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 6.h),

            /// DELETE
            InkWell(
              borderRadius: BorderRadius.circular(8.r),
              onTap: () async {
                if (settingsController.hasEditAccess("Forum")) {
                  setState(() => showMenu = false);
                  log("Delete Clicked");

                  final success = await communityController.deletePostInfo(
                    postId: widget.article.id,
                  );
                  if (success == true) {
                    Navigator.pop(context);
                    Fluttertoast.showToast(msg: "Post deleted successfully" );

                  }
                } else {
                  setState(() => showMenu = false);
                  settingsController.showEditDeniedMessage();
                }
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 8.h,
                  horizontal: 6.w,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.deleteIcon,
                      height: 18.h,
                      width: 18.w,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      "Delete",
                      style: AppTextStyle.body14(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}














