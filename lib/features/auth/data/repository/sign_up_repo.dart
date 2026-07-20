
import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/core/network/remote/exception/api_error_handler.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:dio/dio.dart';

class SignUpRepo {
  final DioClient dioClient;
  SignUpRepo({required this.dioClient});

  Future<ApiResponse> register(Map<String, dynamic> data) async {
    try {
      Response response = await dioClient.post(
       AppConstants.register,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  Future<ApiResponse> verifyOtp(Map<String, dynamic> data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.verifyOtp,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
  
  Future<ApiResponse> resendOtp(Map<String, dynamic> data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.resendOtp,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  Future<ApiResponse> addressAutocomplete(String location) async {
    try {
      Response response = await dioClient.get(
        AppConstants.addressAutocomplete,
        queryParameters: {
          "location": location,
        },
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }

  Future<ApiResponse> getAddressDetails(String address, {String? sessionId}) async {
    try {
      Response response = await dioClient.get(
        AppConstants.addressDetails,
        queryParameters: {
          "address": address,
          if (sessionId != null && sessionId.isNotEmpty) "session_id": sessionId,
        },
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }



  Future<ApiResponse> savePropertyInfo(String address, String houseName, {String? sessionId}) async {
    try {
      Response response = await dioClient.get(
        AppConstants.addressDetails,
        queryParameters: {
          "address": address,
          "house_name": houseName,
          if (sessionId != null && sessionId.isNotEmpty) "session_id": sessionId,
        }
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
  
  Future<ApiResponse> getProfile() async {
    try {
      Response response = await dioClient.get(AppConstants.getProfileUrl);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
}
