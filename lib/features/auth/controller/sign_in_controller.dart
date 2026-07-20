import 'dart:developer';

import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/features/auth/data/repository/sign_in_repo.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:alexavierhar_flutter/util/helper/notification_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../settings/controller/settings_controller.dart';
import '../../subscription_screen/controller/subscription_controller.dart';
import '../presentation/screens/otp_verify_screen.dart';
import '../presentation/screens/property_info_screen.dart';
import '../../dashboard/screens/dashboard_screen.dart';

class SignInController extends GetxController {
  DioClient dioClient;
  SignInRepo signInRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  SignInController({
    required this.signInRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  final PageController pageController = PageController();

  RxInt currentPage = 0.obs;
  RxBool isPasswordObscured = true.obs;
  RxBool isRememberMe = false.obs;
  var isLoading = false.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  RxString savedName = "".obs;
  RxString savedRole = "".obs;
  RxString savedAvatar = "".obs;

  void _showSnackbar(String title, String message) {
    final isError = title.toLowerCase().contains('error');
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 3,
      backgroundColor: isError ? Colors.redAccent : Colors.red,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  //  Password visibility toggle
  void togglePasswordVisibility() {
    isPasswordObscured.value = !isPasswordObscured.value;
  }

  //  Remember me toggle
  void toggleRememberMe() async {
    isRememberMe.value = !isRememberMe.value;

    if (isRememberMe.value) {
      // Save credentials
      await SharedPreferencesClass.setValue(
          'saved_email', emailController.text);
      await SharedPreferencesClass.setValue(
          'saved_password', passwordController.text);
      await SharedPreferencesClass.setBoolValue('remember_me', true);
    } else {
      // Clear saved data
      await SharedPreferencesClass.deleteKey('saved_email');
      await SharedPreferencesClass.deleteKey('saved_password');
      await SharedPreferencesClass.deleteKey('saved_name');
      await SharedPreferencesClass.deleteKey('saved_role');
      await SharedPreferencesClass.deleteKey('saved_avatar');
      await SharedPreferencesClass.setBoolValue('remember_me', false);
    }
  }

  //  Load saved data at startup
  Future<void> loadSavedCredentials() async {
    final remember =
        await SharedPreferencesClass.getBoolValue('remember_me') ?? false;
    isRememberMe.value = remember;

    if (remember) {
      emailController.text =
          await SharedPreferencesClass.getValue('saved_email') ?? '';
      passwordController.text =
          await SharedPreferencesClass.getValue('saved_password') ?? '';
      savedName.value = await SharedPreferencesClass.getValue('saved_name') ?? '';
      savedRole.value = await SharedPreferencesClass.getValue('saved_role') ?? '';
      savedAvatar.value = await SharedPreferencesClass.getValue('saved_avatar') ?? '';
    }
  }


  Future<bool> signInInfo({
    required String loginController,
    required String passWordController,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "email": loginController,
        "password": passWordController,
      };

      final apiResponse = await signInRepo.signInData(data);

      // Response null
      if (apiResponse.response == null) {
        _showSnackbar(
          'Error',
          apiResponse.message ?? 'Server connection failed',
        );
        return false;
      }

      final response = apiResponse.response!;
      final responseData = response.data;
      final statusCode = response.statusCode;

      log("LOGIN STATUS CODE: $statusCode");
      log("LOGIN RESPONSE: $responseData");

      // ================= SUCCESS =================
      if (statusCode == 200 && responseData["success"] == true) {
        final token = responseData["data"]?["token"]?["original"]
        ?["access_token"]
            ?.toString() ??
            responseData["data"]?["token"]?.toString();

        final userId = responseData["data"]?["user"]?["id"]?.toString() ??
            responseData["data"]?["user_id"]?.toString();

        final hasSubscription =
            responseData["data"]?["has_subscription"] ??
                responseData["data"]?["subscription"] ??
                false;

        final role =
            responseData["data"]?["role"]?.toString() ?? "owner";

        final parentId = responseData["data"]?["user"]?["parent_id"]?.toString() ??
            responseData["data"]?["parent_id"]?.toString();

        // Save auth data
        if (token != null) {
          await SharedPreferencesClass.setValue(
            AppConstants.token,
            token,
          );
        }

        if (userId != null) {
          await SharedPreferencesClass.setValue(
            AppConstants.userId,
            userId,
          );
        }

        await SharedPreferencesClass.setValue(
          AppConstants.userRole,
          role,
        );

        if (parentId != null) {
          await SharedPreferencesClass.setValue(
            AppConstants.parentId,
            parentId,
          );
        } else {
          await SharedPreferencesClass.deleteKey(AppConstants.parentId);
        }

        await SharedPreferencesClass.setBoolValue(
          "subscription",
          hasSubscription,
        );

        // Remember me
        if (isRememberMe.value) {
          await SharedPreferencesClass.setValue(
            'saved_email',
            loginController,
          );

          await SharedPreferencesClass.setValue(
            'saved_password',
            passWordController,
          );

          final name = responseData["data"]?["user"]?["name"]
              ?.toString() ??
              "";

          final avatar = responseData["data"]?["user"]?["avatar"]
              ?.toString() ??
              "";

          await SharedPreferencesClass.setValue(
            'saved_name',
            name,
          );

          await SharedPreferencesClass.setValue(
            'saved_role',
            role,
          );

          await SharedPreferencesClass.setValue(
            'saved_avatar',
            avatar,
          );

          savedName.value = name;
          savedRole.value = role;
          savedAvatar.value = avatar;

          await SharedPreferencesClass.setBoolValue(
            'remember_me',
            true,
          );
        }

        await dioClient.updateHeader();

        // Send FCM token to server
        NotificationService().sendFcmTokenToServer();

        // RevenueCat identify
        await Get.find<SubscriptionController>().identifyUser();

        // Refresh permissions
        if (Get.isRegistered<SettingsController>()) {
          await Get.find<SettingsController>()
              .loadCurrentUserRoleAndAccess();
        }

        bool emailVerified = false;
        var ev = responseData["data"]?["email_verified"];
        if (ev == true || ev == 1 || ev == "1" || ev == "true") {
          emailVerified = true;
        }

        bool isProperty = false;
        var ip = responseData["data"]?["is_property"] ?? responseData["data"]?["has_address"];
        if (ip == true || ip == 1 || ip == "1" || ip == "true") {
          isProperty = true;
        }
        var homeName = responseData["data"]?["profile"]?["home_name"] ?? responseData["data"]?["user"]?["home_name"];
        if (homeName != null && homeName.toString().isNotEmpty) {
          isProperty = true;
        }

        await SharedPreferencesClass.setBoolValue(AppConstants.isPropertyCompleted, isProperty);
        await SharedPreferencesClass.setBoolValue(AppConstants.isVerified, emailVerified);

        if (role == 'sub-user') {
          Get.offAll(() => DashboardScreen());
        } else if (!emailVerified) {
          Get.to(
            () => VerifyOtpScreen(),
            arguments: loginController,
          );
        } else if (emailVerified && !isProperty && role == 'owner') {
          Get.to(() => PropertyInfoScreen());
        } else {
          Get.offAll(() => DashboardScreen());
        }

        return true;
      }

      // ================= 401 =================
      if (statusCode == 401) {
        final errorMessage =
            responseData["message"]?.toString() ??
                "Unauthorized access";

        String? role;

        if (responseData["data"]
        is Map<String, dynamic>) {
          role = responseData["data"]["role"]
              ?.toString();
        }

        role ??=
            responseData["role"]?.toString();

        // Owner email verification flow
        if (errorMessage
            .toLowerCase()
            .contains("verify your email") &&
            role == 'owner') {
          log(
            "🚀 Unverified Owner detected. Navigating to OTP verification.",
          );

          Get.toNamed(
            VerifyOtpScreen.routeName,
            arguments: loginController,
          );

          return false;
        }

        // Show exact API message
        _showSnackbar(
          'Notice',
          errorMessage,
        );

        return false;
      }

      // ================= OTHER ERRORS =================
      final errorMessage =
          responseData["message"]?.toString() ??
              apiResponse.message ??
              "Login failed";

      _showSnackbar(
        'Error',
        errorMessage,
      );

      return false;
    }

    // ================= DIO ERROR =================
    on DioException catch (e, stackTrace) {
      log("Dio Login Error: $e");
      log("StackTrace: $stackTrace");

      final responseData = e.response?.data;

      String errorMessage = "Something went wrong";

      if (responseData is Map<String, dynamic>) {
        errorMessage =
            responseData["message"]?.toString() ??
                errorMessage;
      } else if (responseData is String) {
        errorMessage = responseData;
      }

      _showSnackbar(
        'Error',
        errorMessage,
      );

      return false;
    }

    // ================= UNKNOWN ERROR =================
    catch (e, stackTrace) {
      log("Unknown Login Error: $e");
      log("StackTrace: $stackTrace");

      _showSnackbar(
        'Error',
        e.toString(),
      );

      return false;
    }

    // ================= FINALLY =================
    finally {
      isLoading.value = false;
    }
  }



  // Future<bool> signInInfo({
  //   required String loginController,
  //   required String passWordController,
  // }) async {
  //   isLoading.value = true;
  //
  //   try {
  //     final data = {"email": loginController, "password": passWordController};
  //
  //     final apiResponse = await signInRepo.signInData(data);
  //     log("API Response: ${apiResponse.message}");
  //
  //     if (apiResponse.response == null) {
  //       _showSnackbar(
  //           'Error', apiResponse.message ?? 'Server connection failed');
  //       return false;
  //     }
  //
  //     final responseData = apiResponse.response!.data;
  //     if (apiResponse.response!.statusCode == 200 && responseData["success"] == true) {
  //       final token = responseData["data"]?["token"]?["original"]
  //                   ?["access_token"]
  //               ?.toString() ??
  //           responseData["data"]?["token"]?.toString();
  //
  //       final userId = responseData["data"]?["user"]?["id"]?.toString() ??
  //           responseData["data"]?["user_id"]?.toString();
  //
  //       final hasSubscription = responseData["data"]?["has_subscription"] ??
  //           responseData["data"]?["subscription"] ??
  //           false;
  //
  //       if (token != null) {
  //         await SharedPreferencesClass.setValue(AppConstants.token, token);
  //       }
  //       if (userId != null) {
  //         await SharedPreferencesClass.setValue(AppConstants.userId, userId);
  //       }
  //
  //       final role = responseData["data"]?["role"]?.toString() ?? "owner";
  //       log("LOGIN DEBUG: User ID: $userId, Role: $role");
  //       await SharedPreferencesClass.setValue(AppConstants.userRole, role);
  //
  //       await SharedPreferencesClass.setBoolValue(
  //           "subscription", hasSubscription);
  //
  //       // Save email/password if Remember Me checked
  //       if (isRememberMe.value) {
  //         await SharedPreferencesClass.setValue('saved_email', loginController);
  //         await SharedPreferencesClass.setValue(
  //             'saved_password', passWordController);
  //
  //         final name = responseData["data"]?["user"]?["name"]?.toString() ?? "";
  //         final avatar = responseData["data"]?["user"]?["avatar"]?.toString() ?? "";
  //
  //         await SharedPreferencesClass.setValue('saved_name', name);
  //         await SharedPreferencesClass.setValue('saved_role', role);
  //         await SharedPreferencesClass.setValue('saved_avatar', avatar);
  //
  //         savedName.value = name;
  //         savedRole.value = role;
  //         savedAvatar.value = avatar;
  //
  //         await SharedPreferencesClass.setBoolValue('remember_me', true);
  //       }
  //
  //       await dioClient.updateHeader();
  //
  //       // Identify user in RevenueCat
  //       await Get.find<SubscriptionController>().identifyUser();
  //
  //       // Unified routing data: Merge user object and top-level data flags
  //       final Map<String, dynamic> routingData = {};
  //       if (responseData["data"]?["user"] is Map<String, dynamic>) {
  //         routingData
  //             .addAll(Map<String, dynamic>.from(responseData["data"]["user"]));
  //       }
  //       if (responseData["data"] is Map<String, dynamic>) {
  //         routingData.addAll(Map<String, dynamic>.from(responseData["data"]));
  //       }
  //
  //       final signUpController = Get.find<SignUpController>();
  //       signUpController.emailController.text = loginController;
  //       // Refresh permissions in SettingsController
  //       if (Get.isRegistered<SettingsController>()) {
  //         log("LOGIN DEBUG: Refreshing SettingsController permissions...");
  //         await Get.find<SettingsController>().loadCurrentUserRoleAndAccess();
  //       }
  //
  //       signUpController.routeBasedOnState(routingData);
  //       return true;
  //     }
  //
  //     else if (apiResponse.response!.statusCode == 401) {
  //       final errorMessage = responseData["message"] ?? "Unauthorized access";
  //       if (errorMessage.toLowerCase().contains("verify your email")) {
  //         // If the role is owner, we allow them to go to OTP screen to verify
  //         final role = responseData["data"]?["role"]?.toString() ?? responseData["role"]?.toString();
  //
  //         if (role == 'owner') {
  //           log("🚀 Unverified Owner detected. Navigating to OTP verification.");
  //           Get.toNamed(
  //             VerifyOtpScreen.routeName,
  //             arguments: loginController,
  //           );
  //         } else {
  //           _showSnackbar('Notice', errorMessage);
  //         }
  //         return false;
  //       }
  //     }
  //     final errorMessage = responseData["message"] ?? "Login failed";
  //     _showSnackbar('Error', errorMessage);
  //     return false;
  //   } catch (e, stackTrace) {
  //     log("Login Error: $e\n$stackTrace");
  //     _showSnackbar('Error', 'An unexpected error occurred. Please try again.');
  //     return false;
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  final resetEmailController = TextEditingController();
  final verificationCodeController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  var isResetLoading = false.obs;

  final forgetEmailController = TextEditingController();
  var isForgetLoading = false.obs;
  RxString forgetOtp = "".obs;

  Future<bool> forgetPassword() async {
    isForgetLoading.value = true;
    try {
      final data = {"email": forgetEmailController.text.trim()};
      final apiResponse = await signInRepo.forgetPassword(data);
      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        // Store email for reset step
        resetEmailController.text = forgetEmailController.text.trim();
        _showSnackbar('Success', 'Verification code sent to your email');
        return true;
      } else {
        final errorMessage = apiResponse.response?.data["message"] ?? apiResponse.message ?? "Failed to send code";
        _showSnackbar('Error', errorMessage);
        return false;
      }
    } catch (e) {
      _showSnackbar('Error', 'An unexpected error occurred');
      return false;
    } finally {
      isForgetLoading.value = false;
    }
  }

  // This is a dummy verify method because the actual reset API needs the code.
  // We just save it and move to next screen.
  bool verifyForgetPasswordOtp(String otpCode) {
    if (otpCode.length < 6) {
      _showSnackbar("Error", "Please enter 6-digit code");
      return false;
    }
    verificationCodeController.text = otpCode;
    return true;
  }

  Future<bool> resetPassword() async {
    isResetLoading.value = true;
    try {
      final data = {
        "email": resetEmailController.text.trim(),
        "verification_code": verificationCodeController.text.trim(),
        "password": newPasswordController.text.trim(),
        "password_confirmation": confirmPasswordController.text.trim(),
      };

      final apiResponse = await signInRepo.resetPassword(data);
      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        _showSnackbar('Success', 'Password reset successfully');
        return true;
      } else {
        final errorMessage = apiResponse.response?.data["message"] ?? apiResponse.message ?? "Reset failed";
        _showSnackbar('Error', errorMessage);
        return false;
      }
    } catch (e) {
      _showSnackbar('Error', 'An unexpected error occurred');
      return false;
    } finally {
      isResetLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadSavedCredentials();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
