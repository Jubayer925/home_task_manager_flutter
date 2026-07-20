


import 'package:dio/dio.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class WattSaveRepo {
  DioClient dioClient;

  WattSaveRepo({required this.dioClient});

  ///  add Watt save url
  Future<ApiResponse> addWattSaveData(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.addWattSaveUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get energy usage graph
 Future<ApiResponse> getEnergyUsageGraphData() async{
    try{
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.energyUsageGraphUrl,
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
 }

 /// get watt save dashboard
  Future<ApiResponse> getWattSaveDashBoard() async{
    try{
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.wattSaveDashboardUrl,
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// get next Month Energy target
 Future<ApiResponse> getNextMonthEnergyTargetData() async{
    try{
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.nextMonthEnergyTargetUrl,
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// get last  Month Energy target
  Future<ApiResponse> getLastMonthEnergyTargetData() async{
    try{
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.lastMonthEnergyTargetUrl,
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// last month electricity and gas update
  // Future<ApiResponse> lastMonthElectricityGasUpdate(var data) async {
  //   try {
  //     Response response = await dioClient.post(
  //       AppConstants.baseUrl + AppConstants.lastMonthElectricityAndGasUpdateUrl,
  //       data: data,
  //     );
  //     return ApiResponse.withSuccess(response);
  //   } catch (e) {
  //     return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
  //   }
  // }


  /// get energy forecast repo
  Future<ApiResponse> getEnergyForeCastData() async{
    try{
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.energyUsageChartUrl,
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// get simple tips data
  Future<ApiResponse> getSimplesTipsData({int page = 1}) async{
    try{
      Response response = await dioClient.get(
        '${AppConstants.baseUrl}${AppConstants.simpleTipsUrl}?page=$page',
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// dismiss simple tips data
  Future<ApiResponse> disMissSimplePostData({required int id,}) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.tipsDismissUrl(id),
      );

      return ApiResponse.withSuccess(response);

    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }



  /// energy card
  Future<ApiResponse> getEnergyCardData() async{
    try{
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.energyCardUrl,
      );
      return ApiResponse.withSuccess(response);

    }catch(e){
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// Revert estimated goal
  Future<ApiResponse> revertEstimatedGoal(Map<String, dynamic> data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.revertEstimatedUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }





  /// update energy goal
  Future<ApiResponse> updateEnergyGoal(Map<String, dynamic> data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.updateEnergyGoalUrl,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }




}