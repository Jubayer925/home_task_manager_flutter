

import 'package:image_picker/image_picker.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';

class SupportRepo {
  DioClient dioClient;

  SupportRepo({required this.dioClient});

  Future<ApiResponse> addSupportInfo({
    required Map<String, dynamic> data,
    XFile? file,
  }) async {
    try {
      final response = await dioClient.postMultipart(
        AppConstants.addSupportUrl,   // already = /api/v1/support/store
        data: data,
        file: file,
        fileKey: "attachment",
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(
        ApiErrorHandler.getErrorResponse(error: e),
      );
    }
  }
}
