
import 'dart:developer';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/features/community/data/model/all_comments_response_model.dart';
import 'package:alexavierhar_flutter/features/community/data/model/article_model.dart';
import 'package:alexavierhar_flutter/features/community/data/model/favourite_response_model.dart';
import 'package:alexavierhar_flutter/features/community/data/repository/community_repo.dart';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/base_response/api_response.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/model/categories_model.dart';

class CommunityController extends GetxController{
  final DioClient dioClient;
  final CommunityRepo communityRepo;
  CommunityController({required this.dioClient,required this.communityRepo});


  // categories
  var isLoadingCategories = false.obs;
  CategoryListResponseModel? categoryListResponseModel;
  var categoryList = <CategoryList>[].obs;

  // add post
  var isLoadingPost = false.obs;
  var isLoadingEditPost = false.obs;
  var  isLoadingDelete = false.obs;

  // articles
  var isLoadingArticles = false.obs;
  ArticleResponseModel? articleResponseModel;
  var articleData = <ArticleData>[].obs;

  var selectedCategoryId = Rxn<int>();

  List<ArticleData> get filteredArticleData {
    if (selectedCategoryId.value == null) return articleData;
    return articleData.where((e) => e.articlesCategoryId == selectedCategoryId.value).toList();
  }

  void selectCategory(int? id) {
    if (selectedCategoryId.value == id) {
      selectedCategoryId.value = null; // Toggle off if clicked again
    } else {
      selectedCategoryId.value = id;
    }
  }

  var isLoadingTopCommunity = false.obs;
  var topCommunityData = <ArticleData>[].obs;


  //all comments
  var isLoadingAllComments = false.obs;
  AllCommentsResponseModel? allCommentsResponseModel;
  var commentsList = <AllCommentsData>[].obs;

  // add comments
   var isLoadingAddComments = false.obs;
   var isLoadingUpdateComment = false.obs;
   var isLoadingDeleteComment = false.obs;


  // favourite toggle
  var isLoadingFavourite = false.obs;
  FavouriteResponseModel? favouriteResponseModel;
  var favouriteData = FavouriteResponseModel().obs;

  // article searching
  var isSearching = false.obs;
  var searchText = ''.obs;





  @override
  void onInit() {
    super.onInit();
    // TODO: implement onInit
    getAllCategoriesData();
    getAllArticles();
    getTopCommunityPosts();

  }


  //get All Categories
  Future<void> getAllCategoriesData() async {
    isLoadingCategories.value = true;
    try {
      ApiResponse apiResponse = await communityRepo.getAllCategoriesInfo();
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'

        categoryListResponseModel =  CategoryListResponseModel.fromJson(apiResponse.response!.data);
        categoryList.clear();

        if (categoryListResponseModel?.data != null) {
          categoryList.addAll(categoryListResponseModel!.data!);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to category data');
      debugPrint("Error: $e");
    } finally {
      isLoadingCategories .value = false;
    }
  }


  // get All comments
  Future<void> getAllCommentsData({required dynamic articleId, bool isSilent = false}) async {
    if (!isSilent) isLoadingAllComments.value = true;
    try {
      ApiResponse apiResponse = await communityRepo.getAllArticleCommentInfo(id: articleId);
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 && apiResponse.response!.data['success'] == true) {

        allCommentsResponseModel =  AllCommentsResponseModel.fromJson(apiResponse.response!.data);
        commentsList.clear();

        if (allCommentsResponseModel?.data != null) {
          commentsList.addAll(allCommentsResponseModel!.data);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to category data');
      debugPrint("Error: $e");
    } finally {
      if (!isSilent) isLoadingAllComments.value = false;
    }
  }




  Future<bool?> addPostInfo({
    required dynamic categoryId,
    required String title,
    required String description,

  }) async {
    isLoadingPost.value = true;
    try {
      final data = {
        "articles_category_id": categoryId,
        "title": title,
        "description": description,
      };

      ApiResponse apiResponse = await communityRepo.addPost(data);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        await refreshAllArticles();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addPostt: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingPost.value = false;
    }
  }



  // add comment
  Future<bool?> addCommentsInfo({
    required dynamic articleId,
    required String contentTitle,
  }) async {
    isLoadingAddComments.value = true;

    try {
      final data = {
        "content": contentTitle,
      };

      ApiResponse apiResponse =
      await communityRepo.addComments(data, articleId: articleId);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final statusCode = apiResponse.response!.statusCode;


      if (success && (statusCode == 200 || statusCode == 201)) {
        await getAllCommentsData(articleId: articleId, isSilent: true);

        final int index = articleData.indexWhere((element) => element.id == articleId);
        if (index != -1) {
          articleData[index].commentsCount = (articleData[index].commentsCount ?? 0) + 1;
          articleData.refresh();
        }

        return true;
      } else {
        final msg = responseData["message"];
        Get.snackbar('Error', responseData["message"]?.toString() ?? "Something went wrong");
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addCommentsInfo: $e\n$stackTrace");
      Get.snackbar('Error', 'Failed to add comment');
      return false;
    } finally {
      isLoadingAddComments.value = false;
    }
  }

  // update comment
  Future<bool?> updateCommentInfo({
    required dynamic commentId,
    required dynamic articleId,
    required String content,
  }) async {
    isLoadingUpdateComment.value = true;
    try {
      final data = {
        "comment": content,
      };

      ApiResponse apiResponse =
      await communityRepo.updateComment(data, commentId: commentId);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final statusCode = apiResponse.response!.statusCode;

      if (success && (statusCode == 200 || statusCode == 201)) {
        await getAllCommentsData(articleId: articleId, isSilent: true);
        return true;
      } else {
        Get.snackbar('Error', responseData["message"]?.toString() ?? "Something went wrong");
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in updateCommentInfo: $e\n$stackTrace");
      Get.snackbar('Error', 'Failed to update comment');
      return false;
    } finally {
      isLoadingUpdateComment.value = false;
    }
  }

  // delete comment
  Future<bool?> deleteCommentInfo({
    required dynamic commentId,
    required dynamic articleId,
  }) async {
    isLoadingDeleteComment.value = true;
    try {
      ApiResponse apiResponse =
      await communityRepo.deleteComment(commentId: commentId);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final statusCode = apiResponse.response!.statusCode;

      if (success && (statusCode == 200 || statusCode == 201)) {
        // Decrease comments count locally
        final int index = articleData.indexWhere((element) => element.id == articleId);
        if (index != -1) {
          if (articleData[index].commentsCount != null && articleData[index].commentsCount! > 0) {
            articleData[index].commentsCount = articleData[index].commentsCount! - 1;
            articleData.refresh();
          }
        }

        await getAllCommentsData(articleId: articleId, isSilent: true);
        return true;
      } else {
        Get.snackbar('Error', responseData["message"]?.toString() ?? "Something went wrong");
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in deleteCommentInfo: $e\n$stackTrace");
      Get.snackbar('Error', 'Failed to delete comment');
      return false;
    } finally {
      isLoadingDeleteComment.value = false;
    }
  }






  Future<bool?> updatePostInfo({
    required dynamic categoryId,
    required String title,
    required dynamic postId,
    required String description,

  }) async {
    isLoadingEditPost.value = true;
    try {
      final data = {
        "articles_category_id": categoryId,
        "title": title,
        "description": description,
      };

      ApiResponse apiResponse = await communityRepo.updatePost(data,id: postId);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        await refreshAllArticles();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addPostt: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingEditPost.value = false;
    }
  }



  /// DELETE ARTICLE
  Future<bool?> deletePostInfo({
    required int postId,
  }) async {
    isLoadingDelete.value = true;

    try {
      ApiResponse apiResponse =
      await communityRepo.deletePost(id: postId);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar(
          'Error',
          apiResponse.message ?? 'Server connection failed',
        );
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {

        /// REMOVE FROM LOCAL LIST INSTANTLY
        articleData.removeWhere((e) => e.id == postId);
        topCommunityData.removeWhere((e) => e.id == postId);

        articleData.refresh();
        topCommunityData.refresh();

        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage =
        msg is List ? msg.join(", ") : msg.toString();

        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Delete failed');
      return false;
    } finally {
      isLoadingDelete.value = false;
    }
  }



  Future<void> getAllArticles() async {
    isLoadingArticles.value = true;
    try {
      ApiResponse apiResponse = await communityRepo.getAllArticlesData();
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'

        articleResponseModel =  ArticleResponseModel.fromJson(apiResponse.response!.data);
        articleData.clear();

        if (articleResponseModel?.data != null) {
          articleData.addAll(articleResponseModel!.data!);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to category data');
      debugPrint("Error: $e");
    } finally {
      isLoadingArticles.value = false;
    }
  }

  Future<void> getTopCommunityPosts() async {
    isLoadingTopCommunity.value = true;
    try {
      ApiResponse apiResponse = await communityRepo.getTopCommunityPostsData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {

        final articleResponseModel = ArticleResponseModel.fromJson(apiResponse.response!.data);
        topCommunityData.clear();

        if (articleResponseModel.data != null) {
          topCommunityData.addAll(articleResponseModel.data!);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch top community posts');
      debugPrint("Error: $e");
    } finally {
      isLoadingTopCommunity.value = false;
    }
  }


  ///  favourite
  Future<void> toggleFavourite({
    required int articleIndex,
    bool isFeature = false,
  }) async {

    final article = isFeature ? topCommunityData[articleIndex] : articleData[articleIndex];

    /// STEP 1 — instant toggle UI
    final currentLike = article.isLike ?? false;

    article.isLike = !currentLike;

    /// optional likes count update
    if (!currentLike) {
      article.likesCount = (article.likesCount ?? 0) + 1;
    } else {
      article.likesCount = (article.likesCount ?? 1) - 1;
    }

    if (isFeature) {
      topCommunityData[articleIndex] = article;
      topCommunityData.refresh();
    } else {
      articleData[articleIndex] = article;
      articleData.refresh();
    }

    try {
      ApiResponse apiResponse =
      await communityRepo.articleFavouriteToggle(id: article.id!);

      handleTokenExpiration(apiResponse);

    } catch (e) {

      article.isLike = currentLike;
      if (isFeature) {
        topCommunityData[articleIndex] = article;
        topCommunityData.refresh();
      } else {
        articleData[articleIndex] = article;
        articleData.refresh();
      }

      Get.snackbar('Error', 'Favourite update failed');
    }
  }





  Future<void> searchArticles(String text) async {
    searchText.value = text;

    // empty হলে full list দেখাবে
    if (text.trim().isEmpty) {
      await getAllArticles();
      return;
    }

    try {
      isSearching.value = true;

      ApiResponse apiResponse =
      await communityRepo.searchArticles(search: text);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200 &&
          apiResponse.response?.data['success'] == true) {

        articleResponseModel =
            ArticleResponseModel.fromJson(apiResponse.response!.data);

        articleData.clear();

        if (articleResponseModel?.data != null) {
          articleData.addAll(articleResponseModel!.data!);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Search failed');
    } finally {
      isSearching.value = false;
    }
  }



  /// COMMENT REACT TOGGLE
  Future<void> toggleCommentReact({
    required int commentIndex,
    required int commentId,
  }) async {

    final comment = commentsList[commentIndex];
    final currentLike = comment.isLike;
    commentsList[commentIndex].isLike = !currentLike;
    if (!currentLike) {
      commentsList[commentIndex].likesCount += 1;
    } else {
      commentsList[commentIndex].likesCount -= 1;
    }

    commentsList.refresh();

    try {
      ApiResponse apiResponse =
      await communityRepo.addReactPostToggle(postId: commentId);

      handleTokenExpiration(apiResponse);

    } catch (e) {
      commentsList[commentIndex].isLike = currentLike;
      commentsList.refresh();

      Get.snackbar('Error', 'Reaction failed');
    }
  }




  Future<void> refreshAllArticles() async {
    await getAllArticles();
  }




  /// ============== Token Expiration Handler ==============
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }


}