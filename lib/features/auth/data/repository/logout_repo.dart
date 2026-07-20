
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class LogoutRepo{
  DioClient dioClient;
  SharedPreferencesClass sharedPreferencesClass;

  LogoutRepo({required this.dioClient,required this.sharedPreferencesClass});


  //
  Future<ApiResponse> logout() async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.logout,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }





}