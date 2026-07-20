import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../../util/helper/time_ago.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import '../controller/community_controller.dart';
import '../data/model/all_comments_response_model.dart';

class CommentBottomSheetWidget extends StatefulWidget {
  final dynamic article;

  const CommentBottomSheetWidget({super.key, required this.article});

  @override
  State<CommentBottomSheetWidget> createState() => _CommentBottomSheetWidgetState();
}

class _CommentBottomSheetWidgetState extends State<CommentBottomSheetWidget> {
  final communityController = Get.find<CommunityController>();
  final settingsController = Get.find<SettingsController>();
  final commentController = TextEditingController();
  int? currentUserId;

  @override
  void initState() {
    super.initState();
    communityController.getAllCommentsData(articleId: widget.article.id);
    _loadCurrentUserId();
  }

  Future<void> _loadCurrentUserId() async {
    final uidStr = await SharedPreferencesClass.getValue(AppConstants.userId);
    if (uidStr != null) {
      setState(() {
        currentUserId = int.tryParse(uidStr.toString());
      });
    }
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, controller) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.backGroundColor,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(24.r),
              ),
            ),
            child: Column(
              children: [
                /// HANDLE BAR
                SizedBox(height: 10.h),
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                SizedBox(height: 12.h),

                /// TITLE
                Obx(() => Text(
                  "Comments (${communityController.commentsList.length})",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                )),

                SizedBox(height: 12.h),

                Divider(height: 1),

                /// COMMENT LIST
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.backGroundColor),
                    child: Obx(() {
                      /// LOADING
                      if (communityController.isLoadingAllComments.value) {
                        return ListView.builder(
                          controller: controller,
                          padding: EdgeInsets.all(16.w),
                          itemCount: 6,
                          itemBuilder: (_, index) => _commentShimmer(),
                        );
                      }

                      /// EMPTY
                      if (communityController.commentsList.isEmpty) {
                        return const Center(
                          child: Text("No comments yet"),
                        );
                      }

                      /// DATA
                      return ListView.builder(
                        controller: controller,
                        padding: EdgeInsets.all(16.w),
                        itemCount: communityController.commentsList.length,
                        itemBuilder: (_, index) {
                          final comment = communityController.commentsList[index];
                          return _commentItem(comment);
                        },
                      );
                    }),
                  ),
                ),

                /// INPUT FIELD
                _commentInput(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _commentShimmer() {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 10.h,
                  width: 120.w,
                  color: Colors.grey.shade300,
                ),
                SizedBox(height: 6.h),
                Container(
                  height: 10.h,
                  width: double.infinity,
                  color: Colors.grey.shade300,
                ),
                SizedBox(height: 6.h),
                Container(
                  height: 10.h,
                  width: 200.w,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _commentItem(AllCommentsData comment) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// AVATAR
          CircleAvatar(
            radius: 18.r,
            backgroundColor: Colors.grey.shade300,
          ),
          SizedBox(width: 10.w),

          /// CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// NAME + TIME
                Row(
                  children: [
                    Text(
                      comment.user.name,
                      style: AppTextStyle.style(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      timeAgo(comment.createdAt),
                      style: AppTextStyle.style(
                        fontSize: 11.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),

                /// COMMENT TEXT
                Text(
                  comment.content,
                  style: AppTextStyle.style(
                    fontSize: 13.sp,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 6.h),

                /// REACTION ROW
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (settingsController.hasEditAccess("Forum")) {
                          final index = communityController.commentsList.indexOf(comment);
                          communityController.toggleCommentReact(
                            commentIndex: index,
                            commentId: comment.id,
                          );
                        } else {
                          settingsController.showEditDeniedMessage();
                        }
                      },
                      child: Row(
                        children: [
                          Icon(
                            comment.isLike ? Icons.favorite : Icons.favorite_border,
                            size: 16.sp,
                            color: comment.isLike ? Colors.red : Colors.grey,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            comment.likesCount.toString(),
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16.w),
                  ],
                ),
              ],
            ),
          ),
          if (currentUserId == comment.userId)
            PopupMenuButton<String>(
              icon: Icon(
                Icons.more_vert,
                size: 18.sp,
                color: Colors.grey.shade600,
              ),
              padding: EdgeInsets.zero,
              offset: const Offset(0, 36),
              color: Colors.white,
              surfaceTintColor: Colors.white,
              elevation: 8,
              shadowColor: Colors.black.withValues(alpha: 0.15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              constraints: BoxConstraints(
                maxWidth: 140.w,
              ),
              onSelected: (value) {
                if (value == 'edit') {
                  _editCommentDialog(comment);
                } else if (value == 'delete') {
                  _confirmDeleteComment(comment);
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'edit',
                  height: 38.h,
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.editIcon,
                        height: 18.h,
                        width: 18.w,
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        'Edit',
                        style: AppTextStyle.body14(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  height: 38.h,
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.deleteIcon,
                        height: 18.h,
                        width: 18.w,
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        'Delete',
                        style: AppTextStyle.body14(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _editCommentDialog(AllCommentsData comment) {
    final editController = TextEditingController(text: comment.content);
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          "Edit Comment",
          style: AppTextStyle.style(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        content: TextField(
          controller: editController,
          maxLines: 3,
          style: AppTextStyle.style(fontSize: 14.sp, color: Colors.black),
          decoration: InputDecoration(
            hintText: "Enter updated comment...",
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              "Cancel",
              style: AppTextStyle.style(color: Colors.grey, fontSize: 14.sp),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffBF816C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            onPressed: () async {
              final newContent = editController.text.trim();
              if (newContent.isEmpty) return;
              Get.back();
              final success = await communityController.updateCommentInfo(
                commentId: comment.id,
                articleId: widget.article.id,
                content: newContent,
              );
              if (success == true) {
                Fluttertoast.showToast(
                  msg: "Comment updated successfully",
                );
                // Get.snackbar("Success", "Comment updated successfully", snackPosition: SnackPosition.BOTTOM);
              }
            },
            child: Text(
              "Update",
              style: AppTextStyle.style(color: Colors.white, fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteComment(AllCommentsData comment) {
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          "Delete Comment",
          style: AppTextStyle.style(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        content: Text(
          "Are you sure you want to delete this comment?",
          style: AppTextStyle.style(fontSize: 14.sp, color: Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              "Cancel",
              style: AppTextStyle.style(color: Colors.grey, fontSize: 14.sp),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            onPressed: () async {
              Get.back();
              final success = await communityController.deleteCommentInfo(
                commentId: comment.id,
                articleId: widget.article.id,
              );
              if (success == true) {
                Fluttertoast.showToast(
                  msg: "Comment deleted successfully",
                );
              }
              // if (success == true) {
              //   Get.snackbar("Success", "Comment deleted successfully", snackPosition: SnackPosition.BOTTOM);
              // }
            },
            child: Text(
              "Delete",
              style: AppTextStyle.style(color: Colors.white, fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _commentInput() {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 20.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: commentController,
              decoration: InputDecoration(
                hintText: "Add a comment...",
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 10.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Obx(() => GestureDetector(
            onTap: communityController.isLoadingAddComments.value
                ? null
                : () async {
                    if (settingsController.hasAddAccess("Forum")) {
                      if (commentController.text.trim().isEmpty) return;
                      final success = await communityController.addCommentsInfo(
                        articleId: widget.article.id,
                        contentTitle: commentController.text.trim(),
                      );
                      if (success == true) {
                        commentController.clear();
                      }
                    } else {
                      settingsController.showAddDeniedMessage();
                    }
                  },
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xffBF816C),
                shape: BoxShape.circle,
              ),
              child: communityController.isLoadingAddComments.value
                  ? SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 18,
                    ),
            ),
          )),
        ],
      ),
    );
  }
}
