



import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class CommunityRepo {
  DioClient dioClient;

  CommunityRepo({required this.dioClient});

  /// get Budget Repo
  Future<ApiResponse> getAllCategoriesInfo() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.categoriesUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// get all comments for post
  Future<ApiResponse> getAllArticleCommentInfo({required dynamic id}) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getAllComments(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }




  /// add post
  Future<ApiResponse> addPost(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.postCommunityUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  ///  post react
  Future<ApiResponse> addReactPostToggle({required dynamic postId}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants. commentReact(postId),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }




  /// add comment
  Future<ApiResponse> addComments(var data,{required dynamic articleId}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addComments(articleId),
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// update comment
  Future<ApiResponse> updateComment(var data, {required dynamic commentId}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.updateComment(commentId),
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// delete comment
  Future<ApiResponse> deleteComment({required dynamic commentId}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl + AppConstants.deleteComment(commentId),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  ///update post
  Future<ApiResponse> updatePost(var data,{required dynamic id}) async {
    try {
      Response response = await dioClient.post(
        "${AppConstants.baseUrl+AppConstants.updatePostUrl}/$id",
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  ///Delete article post
  Future<ApiResponse> deletePost({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        "${AppConstants.baseUrl+AppConstants.deletePostUrl}/$id",

      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// get Article Repo
  Future<ApiResponse> getAllArticlesData([dynamic categoryId]) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getArticlesUrl,
        queryParameters: categoryId != null ? {
          "category_id": categoryId
        } : null,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  Future<ApiResponse> getTopCommunityPostsData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getTopCommunityUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// favourite Toggle
  Future<ApiResponse> articleFavouriteToggle({required int id}) async {
    try {
      Response response = await dioClient.get(
       "${AppConstants.baseUrl+AppConstants.articlesLikeToggleUrl}/$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// Search community articles
  Future<ApiResponse> searchArticles({String? search}) async {

    try {
      final Map<String, dynamic> queryParams = {};

      if (search != null && search.trim().isNotEmpty) {
        queryParams['search'] = search.trim();
      }

      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.searchArticleUrl,
        queryParameters: queryParams.isEmpty ? null : queryParams,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }






}