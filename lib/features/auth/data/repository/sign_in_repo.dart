


import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/core/network/remote/exception/api_error_handler.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:dio/dio.dart';

import '../../../../util/helper/sharepreference_class.dart';

class SignInRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  SignInRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for sign in repo
  Future<ApiResponse> signInData(var data) async {
    try {
      Response response = await dioClient.post(
      AppConstants.signIn,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
  
  /// for reset password
  Future<ApiResponse> resetPassword(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.resetPassword,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
  
  /// for forget password
  Future<ApiResponse> forgetPassword(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.forgetPassword,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }
}

