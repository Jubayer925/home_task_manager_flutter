import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:alexavierhar_flutter/features/auth/data/repository/sign_up_repo.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:alexavierhar_flutter/util/helper/notification_service.dart';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_it/get_it.dart';
import 'sign_up_controller.dart';

class VerifyOtpController extends GetxController {
  final SignUpRepo signUpRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  VerifyOtpController(
      {required this.signUpRepo, required this.sharedPreferencesClass});

  final otpControllers = List.generate(6, (_) => TextEditingController());
  final focusNodes = List.generate(6, (_) => FocusNode());
  RxInt focusedIndex = 0.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    for (int i = 0; i < 6; i++) {
      focusNodes[i].addListener(() {
        if (focusNodes[i].hasFocus) {
          focusedIndex.value = i;
        }
      });
    }
  }

  // Helper to get the full OTP string
  String get otp => otpControllers.map((c) => c.text).join();

  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty) {
      if (index < 5) {
        FocusScope.of(Get.context!).requestFocus(focusNodes[index + 1]);
      } else {
        focusNodes[index].unfocus();
      }
    } else {
      if (index > 0) {
        FocusScope.of(Get.context!).requestFocus(focusNodes[index - 1]);
      }
    }
  }

  RxInt resendCooldown = 0.obs;
  
  void startResendTimer() {
    resendCooldown.value = 60;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      resendCooldown.value--;
      return resendCooldown.value > 0;
    });
  }

  Future<void> resendCode() async {
    if (resendCooldown.value > 0) return;

    isLoading.value = true;
    String email = Get.arguments ?? "";
    Map<String, dynamic> data = {"email": email};
    
    ApiResponse response = await signUpRepo.resendOtp(data);
    isLoading.value = false;

    if (response.response != null && response.response!.statusCode == 200) {
      startResendTimer();

      Fluttertoast.showToast(
          msg: "Resend, Verification code resent to your email",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0
      );

    } else {
      Fluttertoast.showToast(
          msg: response.message ?? "Failed to resend code" ,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0
      );
    }
  }

  Future<void> verifyAndContinue() async {
    if (otp.length < 6) {
      Fluttertoast.showToast(
          msg: "Please Enter 6-digit code" ,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

      return;
    }

    isLoading.value = true;
    String email = Get.arguments ?? "";
    Map<String, dynamic> data = {
      "email": email,
      "verification_code": otp,
    };

    ApiResponse response = await signUpRepo.verifyOtp(data);
    isLoading.value = false;

    if (response.response != null &&
        (response.response!.statusCode == 200 ||
            response.response!.statusCode == 201)) {
      final responseData = response.response!.data;

      // Try to extract nested token (matching SignInController pattern)
      String? token;
      try {
        token = responseData["data"]["token"]["original"]["access_token"]
            ?.toString();
      } catch (e) {
        // Fallback for different structures
        token = responseData["token"]?.toString() ??
            responseData["data"]?["token"]?.toString();
      }

      if (token != null) {
        await SharedPreferencesClass.setValue(AppConstants.token, token);
      }

      await SharedPreferencesClass.setBoolValue(AppConstants.isVerified, true);

      // Update headers and send FCM token to server
      final dioClient = GetIt.instance<DioClient>();
      await dioClient.updateHeader();
      NotificationService().sendFcmTokenToServer();
      Fluttertoast.showToast(
          msg: "Success, Email verified successfully.",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0
      );

      // Get.snackbar("Success", "Email verified successfully.", backgroundColor: Colors.green, colorText: Colors.white);
      
      // Unified routing data
      final Map<String, dynamic> routingData = {};
      if (responseData["data"]?["user"] is Map<String, dynamic>) {
        routingData.addAll(Map<String, dynamic>.from(responseData["data"]["user"]));
      }
      if (responseData["data"] is Map<String, dynamic>) {
        routingData.addAll(Map<String, dynamic>.from(responseData["data"]));
      }

      Get.find<SignUpController>().routeBasedOnState(routingData);
    } else {
      Fluttertoast.showToast(
          msg: response.message ?? "Verification failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );


    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
