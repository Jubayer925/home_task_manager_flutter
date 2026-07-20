


import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class HomeScopeRepo{
  DioClient dioClient;

  HomeScopeRepo({required this.dioClient});

  ///  Task Repo
  Future<ApiResponse> addProjectPlanData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addHomeScopeUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get Task
  Future<ApiResponse> getHomeScopeAllProject() async {
    try {
      Response response = await dioClient.get(
          AppConstants.baseUrl+AppConstants.getAllHomeScopeProjectUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// update home scope project
  Future<ApiResponse> updateHomeScopeProject({required dynamic id, required var data}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.homeScopeUpdateUrl(id),
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// delete project id wise
  Future<ApiResponse> deleteHomeScopeAllProject({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl+AppConstants.deleteAllHomeScopeProjectUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// get All home scope details
  Future<ApiResponse> getHomeScopeDetailsProject(int id) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.getAllHomeScopeProjectDetailsUrl}/$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  ///task update url
  Future<ApiResponse> taskUpdateInfo(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.taskUpdateUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  ///task store url (add new task)
  Future<ApiResponse> taskStoreInfo(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.taskStoreUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  ///material update url
  Future<ApiResponse> materialUpdateInfo(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.materialUpdateUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  ///material store url (add new material)
  Future<ApiResponse> materialStoreInfo(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.materialStoreUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// ================= STATUS TOGGLE =================
  Future<ApiResponse> homeScopeStatusInfo({
    required int id,
    required String type, // 'task' or 'material'
  }) async {
    try {
      final url =
          '${AppConstants.baseUrl}${AppConstants.homeScopeStatusToggleUrl}/$id/$type';

      Response response = await dioClient.patch(url);

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }

  /// delete home scope task
  Future<ApiResponse> deleteHomeScopeTask({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl + AppConstants.deleteHomeScopeTaskUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// delete home scope material
  Future<ApiResponse> deleteHomeScopeMaterial({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl + AppConstants.deleteHomeScopeMaterialUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}