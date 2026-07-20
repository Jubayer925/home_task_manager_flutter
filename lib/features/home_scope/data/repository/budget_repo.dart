


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class BudgetRepo {
  DioClient dioClient;

  BudgetRepo({required this.dioClient});

  /// add Budget Repo
  Future<ApiResponse> addBudgetGoalData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.addBudgetUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// get Budget Repo
  Future<ApiResponse> getAllBudgetInfo() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.allBudgetUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// update Budget Repo
  Future<ApiResponse> updateBudgetInfo(var data, {required dynamic id}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.updateBudgetUrl(id: id),
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }


  Future<ApiResponse> getBudgetOverviewInfo() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.budgetOverViewUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


   /// delete budget by id
  Future<ApiResponse> deleteBudgetInfo({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl+AppConstants.deleteBudgetUrl(id:id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }





}