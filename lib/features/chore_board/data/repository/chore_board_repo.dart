


import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class ChoreBoardRepo{
  DioClient dioClient;

  ChoreBoardRepo({required this.dioClient});


  ///get all room Data Icon
  Future<ApiResponse> getAllRoomIconData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getAllRoomIconUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get all assign person
  Future<ApiResponse> getAllAssignPersonData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.assignedPersonUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// chore store
  Future<ApiResponse> addChoreStoreData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addChoreStoreUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// get all chores
  Future<ApiResponse> getAllChoresData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getAllChoresUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  ///  delete all chores
  Future<ApiResponse> deleteRoomData({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl+AppConstants.choreRoomDeleteUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }




  Future<ApiResponse> getAllChoresTaskView({required dynamic id}) async {
    try {
      
      Response response = await dioClient.get(
        "${AppConstants.baseUrl+AppConstants.getAllChoresTaskViewUrl}/$id"
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// update task url
  Future<ApiResponse> updateTaskUrl (var data,dynamic id) async {
    try {
      Response response = await dioClient.post(
        "${AppConstants.baseUrl+AppConstants.choreTaskUpdateUrl}/$id",
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

// update and add Task url

  Future<ApiResponse> updateAndAddTaskUrl(
      dynamic data,
      int? taskId,
      ) async {
    try {
      final url = taskId != null
          ? "${AppConstants.baseUrl}${AppConstants.choreUpdateAndAddTaskUrl}/$taskId"
          : "${AppConstants.baseUrl}${AppConstants.choreUpdateAndAddTaskUrl}";

      Response response = await dioClient.post(
        url,
        data: data,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }


  Future<ApiResponse> choresCompletedToggleTask({
    required dynamic id,
  }) async {
    try {
      Response response = await dioClient.patch(
        AppConstants.baseUrl +
            AppConstants.choresCompletedTaskUrl(id: id),
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }





  /// delete a single task
  Future<ApiResponse> deleteTaskData({required dynamic taskId}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl + AppConstants.choreTaskDeleteUrl(taskId),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// add a new task to an existing chore board room
  Future<ApiResponse> addTaskToBoard(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.choreTaskAddUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }





  /// update room name
  // Future<ApiResponse> updateRoomNameUrl (var data) async {
  //   try {
  //     Response response = await dioClient.post(
  //       AppConstants.baseUrl+AppConstants.choreTaskUpdateUrl,
  //       data: data,
  //     );
  //     return ApiResponse.withSuccess(response);
  //   } catch (e) {
  //     return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
  //   }
  // }


  Future<ApiResponse> updateRoomData (var data, {required int id }) async {
    try {
      Response response = await dioClient.post(
       "${AppConstants.baseUrl+AppConstants.choreRoomUpdateUrl}/$id",
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }

  }






}