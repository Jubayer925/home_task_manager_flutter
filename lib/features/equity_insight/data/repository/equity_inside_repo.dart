import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class EquityInsideRepo {
  DioClient dioClient;
  EquityInsideRepo({required this.dioClient});

  /// add Mort age
  Future<ApiResponse> addMortgage(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.addMortgageUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// update Mort age
  Future<ApiResponse> updateMortgage(var data, int id) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.updateMortgageUrl + id.toString(),
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get Mortgage Data
  Future<ApiResponse> getMortgageData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getMortgageUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get Preview Mortgage Data
  Future<ApiResponse> getPreviewMortgageData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getPreviewMortgageUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  Future<ApiResponse> getPropertySummary() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getPropertySummary,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }




  /// add  simulator
  Future<ApiResponse> addSimulator(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.addSimulatorUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



}
