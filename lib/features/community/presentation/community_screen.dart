import 'dart:convert';

import 'package:alexavierhar_flutter/common/widgets/cutstom_text_field2.dart';
import 'package:alexavierhar_flutter/features/community/controller/community_controller.dart';
import 'package:alexavierhar_flutter/features/community/presentation/read_more_screen.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../common/widgets/custom_drawer.dart';
import '../../../util/helper/time_ago.dart';
import '../../../util/text_style/app_text_style.dart';
import '../widget/article_shimmer_list_widget.dart';
import '../widget/category_list_widget.dart';
import '../widget/category_shimmer_list.dart';
import '../widget/community_appbar.dart';
import '../widget/posts_container.dart';
import '../widget/comment_bottom_sheet_widget.dart';

class CommunityScreen extends StatefulWidget {

  static const String routeName = '/community_screen';

 CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final communityController = Get.find<CommunityController>();
  final settingsController = Get.find<SettingsController>();


  String _getPlainText(String? deltaJson) {
    if (deltaJson == null || deltaJson.isEmpty) return "";

    try {
      final decoded = jsonDecode(deltaJson);
      final doc = Document.fromJson(decoded);
      return doc.toPlainText().trim();
    } catch (e) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      drawer: MyCustomDrawer(),
      backgroundColor: Color(0xfff4f0ed),
      body: Column(
        children: [
          CommunityAppbar(),
          Container(height: 1.h, width: double.infinity, color: Colors.white,),
          Expanded(child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Image.asset(AppImages.subscriptionBg,height: 180.h, width: double.infinity,fit: BoxFit.cover,),
                    Positioned(
                      bottom: 18,
                      left: 24,
                      right: 24,
                      top: 18,
                      child: Column(
                        children: [
                          Text(
                            "How can we help you?",
                            style: AppTextStyle.style(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          SizedBox(
                            height: 40.h,
                            child: Center(
                              child: CustomTextField(
                                leftIcon: SvgPicture.asset(AppImages.searchIcon, height: 16.h , width: 16.w,),
                                hintText: "Type to Search",
                                fieldColor: Colors.white,
                                height: 34,
                                radius: 20.0,
                                onChanged: (value){
                                  communityController.searchArticles(value);
                                },
                              ),
                            ),
                          ),


                          SizedBox(height: 20.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "For example ",
                                style: AppTextStyle.style(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "Cleaning Hacks",
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          )

                        ],
                      ),
                    ),

                  ],
                ),



                SizedBox(height: 30.h),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Categories",
                    style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: Color(0xff121212),
                    ),
                  ),
                ),
                SizedBox(height: 15.h),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Obx(() {
                    if (communityController.isLoadingCategories.value) {
                      return const CategoryShimmerList();
                    }

                    if (communityController.categoryList.isEmpty) {
                      return const Center(child: Text("No categories found"));
                    }

                    return CategoryListWidget(
                      categories: communityController.categoryList,
                      onCategoryTap: (category) {
                        communityController.selectCategory(category.id);
                      },
                      selectedCategoryId: communityController.selectedCategoryId.value,
                    );
                  }),
                ),
                SizedBox(height: 17.h),




                // articles
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20), 
                  child: Obx(() {
                    String title = "Popular help articles";
                    if (communityController.selectedCategoryId.value != null) {
                      try {
                        final category = communityController.categoryList.firstWhere(
                          (c) => c.id == communityController.selectedCategoryId.value
                        );
                        title = "${category.name} articles";
                      } catch (e) {}
                    }
                    return Text(
                      title,
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: Color(0xff121212),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20.h),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Obx(() {

                    if (communityController.isLoadingArticles.value ||
                        communityController.isSearching.value) {
                      return const ArticleShimmerList();
                    }

                    if (communityController.filteredArticleData.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 40.h),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.article_outlined, size: 48.sp, color: Colors.grey.withValues(alpha: 0.5)),
                              SizedBox(height: 16.h),
                              Text(
                                "No articles found",
                                style: AppTextStyle.style(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff5F646D),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "We couldn't find any articles for this category.",
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: communityController.filteredArticleData.length,
                      itemBuilder: (context, index) {
                        return Obx(() {

                          final article =
                          communityController.filteredArticleData[index];

                          final plainDescription =
                          _getPlainText(article.description);

                          return PostsContainer(
                            name: article.user?.name ?? "Unknown",
                            time: timeAgo(article.createdAt),
                            category: article.articleCategory?.name ?? "",
                            title: article.title ?? "",
                            description: plainDescription,
                            comment: article.commentsCount ?? 0,
                            love: (article.likesCount ?? 0).toString(),
                            isLiked: article.isLike ?? false,

                            onFavouriteTap: () {
                              if (settingsController.hasEditAccess("Forum")) {
                                communityController.toggleFavourite(
                                  articleIndex: index,
                                );
                              } else {
                                settingsController.showEditDeniedMessage();
                              }
                            },

                            onCommentTap: () {
                              if (settingsController.hasAddAccess("Forum")) {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) {
                                    return CommentBottomSheetWidget(article: article);
                                  },
                                );
                              } else {
                                settingsController.showAddDeniedMessage();
                              }
                            },

                            readMoreBtnOnTap: () {
                              Get.toNamed(
                                ReadMoreScreen.routeName,
                                arguments: {
                                  "article": article,
                                  "index": index,
                                },
                              );
                            },
                          );

                        });

                      },
                    );
                  }),
                ),




                /// ========== community ======================================
                SizedBox(height: 15.h),
                Padding(padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                  "Featured Community Posts",
                  style: AppTextStyle.style(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: Color(0xff121212),
                  ),
                ),
                ),
                SizedBox(height: 20.h),
                Obx(() {
                  if (communityController.isLoadingTopCommunity.value) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (communityController.topCommunityData.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.h),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.forum_outlined, size: 48.sp, color: Colors.grey.withValues(alpha: 0.5)),
                            SizedBox(height: 16.h),
                            Text(
                              "No top posts found",
                              style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff5F646D),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: communityController.topCommunityData.length,
                      itemBuilder: (context, index) {
                        final item = communityController.topCommunityData[index];
                        final plainDescription = _getPlainText(item.description);

                        return Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                ReadMoreScreen.routeName,
                                arguments: {
                                  "article": item,
                                  "index": index,
                                  "isFeature": true,
                                },
                              );
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(AppImages.topPost, height: 46.h, width: 46.w),
                                SizedBox(width: 15.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title ?? "",
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xff121212),
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        plainDescription,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.style(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff5F646D),
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      Text(
                                        "Last reply : ${item.latestComment?.user?.name ?? 'Unknown'}     ${item.latestComment?.timeAgo ?? ''}",
                                        style: AppTextStyle.style(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff5F646D),
                                        ),
                                      ),
                                      SizedBox(height: 16.h),
                                      Container(height: 1, width: double.infinity, color: Color(0xffdee3df))
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),

              ],
            ),
          ))
        ],
      ),
    );
  }
}

