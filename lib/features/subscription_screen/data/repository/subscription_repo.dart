import 'dart:developer';
import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/remote/exception/api_error_handler.dart';

class SubscriptionRepo {
  final DioClient dioClient;

  SubscriptionRepo({required this.dioClient});

  Future<ApiResponse> getSubscriptionStatus() async {
    try {
      Response response = await dioClient.get(AppConstants.subscriptionStatusUrl);
      return ApiResponse.withSuccess(response);
    } catch (e) {
      log("Error fetching subscription status: $e");
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e),);
    }
  }
}
