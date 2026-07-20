


import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class FamilyFlowRepo{

  DioClient dioClient;
  FamilyFlowRepo({required this.dioClient});


  /// add task for family flow
  Future<ApiResponse> addTaskForFamilyFlowData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addFamilyFlowTaskUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


 /// get all family flow categories
  Future<ApiResponse> getAllFamilyFlowCategories() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getAllFamilyFlowCategoriesUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  ///get all room Data Icon
  Future<ApiResponse> getAllFamilyFlowTaskData(dynamic date, dynamic categoryId, dynamic taskStaus) async {
    try {
      Map<String, dynamic> query = {};
      if (date != null) query["date"] = date;
      if (categoryId != null) query["catgory_id"] = categoryId;
      if (taskStaus != null) query["task_status"] = taskStaus;

      // Print the exact parameters being sent to the API for debugging
      debugPrint("FamilyFlow API Query Params: $query");

      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getFamilyFlowTaskUrl,
        queryParameters: query.isNotEmpty ? query : null,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  Future<ApiResponse> getAllTodayTaskData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.todayTaskUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  Future<ApiResponse> getUpComingTaskData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.upcomingTaskUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }








//
  // /// Delete Repo
  // Future<ApiResponse> deleteRoomNames(dynamic id) async {
  //   try {
  //     Response response = await dioClient.delete(
  //         "${AppConstants.baseUrl}${AppConstants.deleteRoomNamesUrl}/$id"
  //     );
  //     return ApiResponse.withSuccess(response);
  //   } catch (e) {
  //     return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
  //   }
  // }
  //
  //
  // /// get all assign person
  // Future<ApiResponse> getAllAssignPersonData() async {
  //   try {
  //     Response response = await dioClient.get(
  //       AppConstants.baseUrl+AppConstants.assignedPersonUrl,
  //     );
  //     return ApiResponse.withSuccess(response);
  //   } catch (e) {
  //     return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
  //   }
  // }
  //
  //
  // /// App Task Repo
  // Future<ApiResponse> addTask(var data) async {
  //   try {
  //     Response response = await dioClient.post(
  //       AppConstants.baseUrl+AppConstants.addTaskUrl,
  //       data: data,
  //     );
  //     return ApiResponse.withSuccess(response);
  //   } catch (e) {
  //     return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
  //   }
  // }


  /// delete task for family flow
  Future<ApiResponse> deleteFamilyFlowTask(dynamic id) async {
    try {
      Response response = await dioClient.delete(
        "${AppConstants.baseUrl}${AppConstants.deleteFamilyFlowTaskUrl}/$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// update task for family flow
  Future<ApiResponse> updateFamilyFlowTask(dynamic id, var data) async {
    try {
      Response response = await dioClient.post(
        "${AppConstants.baseUrl}${AppConstants.updateFamilyFlowTaskUrl}/$id",
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// toggle status of task for family flow
  Future<ApiResponse> toggleFamilyFlowTaskStatus(dynamic id) async {
    try {
      Response response = await dioClient.patch(
        "${AppConstants.baseUrl}${AppConstants.toggleFamilyFlowTaskUrl}/$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}