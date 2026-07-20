
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';



class VaultRepo {
  final DioClient dioClient;

  VaultRepo({required this.dioClient});

  Future<ApiResponse> getVaultData(dynamic params) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getVaultDocumentUrl,
        queryParameters: params
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  // Search

  Future<ApiResponse> searchVaultData({dynamic categoryName, dynamic search}) async {
    try {
      Map<String, dynamic> queryParams = {};

      if (categoryName != null && categoryName != 'all') {
        queryParams['category_name'] = categoryName;
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      Response response = await dioClient.get(
          AppConstants.baseUrl + AppConstants.getVaultDocumentUrl,
          queryParameters: queryParams.isNotEmpty ? queryParams : null
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  // vault expire notification
  Future<ApiResponse> getVaultNotification() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getVaultNotificationUrl,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  Future<ApiResponse> removeVaultNotification({required dynamic id}) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.removeVaultNotificationUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  Future<ApiResponse> getEditVaultDocument({required dynamic id}) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getEditVaultDocumentUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  Future<ApiResponse> addDocumentData({
    required Map<String, dynamic> data,
    XFile? file,
    List<XFile>? files,
    String fileKey = 'file',
  }) async {
    try {
      Response response = await dioClient.postMultipart(
        AppConstants.baseUrl + AppConstants.addVaultDocumentUrl,
        data: data,
        file: file,
        files: files,
        fileKey: fileKey,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }

  Future<ApiResponse> updateDocumentData({
    required dynamic id,
    required Map<String, dynamic> data,
    XFile? file,
    List<XFile>? files,
    String fileKey = 'file',
  }) async {
    try {
      Response response = await dioClient.postMultipart(
        AppConstants.baseUrl + AppConstants.updateVaultDocumentUrl(id),
        data: data,
        file: file,
        files: files,
        fileKey: fileKey,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }

  Future<ApiResponse> deleteVaultDocument({required dynamic id}) async {
    try {
      Response response = await dioClient.delete(
        AppConstants.baseUrl + AppConstants.deleteVaultDocumentUrl(id),
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }

}

