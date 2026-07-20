
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class SettingsRepo{

  final DioClient dioClient;

  SettingsRepo({required this.dioClient});



  //  getAll Profile
  Future<ApiResponse> getAllProfileInfo() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getProfileUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  // update  profile
  Future<ApiResponse> updateProfile({
    required Map<String, dynamic> data,
    XFile? file,
  }) async {
    try {
      final response = await dioClient.postMultipart(
        AppConstants.baseUrl +AppConstants.upDateProfileUrl,
        data: data,
        file: file,
        fileKey: "avatar",
        options: Options(
          contentType: 'multipart/form-data', // 🔥 THIS LINE
        ),
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }


  /// update password
  Future<ApiResponse> updatePassword(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.changePasswordUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// add member..
  Future<ApiResponse> addMember(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.addMemberUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  // get Access member ship
  Future<ApiResponse> getAccessMemberListInfo() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.accessMemberList,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  Future<ApiResponse> updateMemberAccessLisInfo(var data,{required dynamic userId}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.updateMemberAccessList(userId),
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  // get access list
  Future<ApiResponse> getAccessListInfo(dynamic userId) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.accessList(userId),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  // access delete
  Future<ApiResponse>deleteAccessListById({dynamic userId}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl+AppConstants.accessDelete(userId),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  // notification
  Future<ApiResponse> allNotificationAccess({required dynamic data}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.notificationUrl,
        data: data
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



}














