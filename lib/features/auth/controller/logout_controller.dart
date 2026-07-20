import 'dart:developer';
import 'package:alexavierhar_flutter/features/auth/data/repository/logout_repo.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:get/get.dart';

class LogoutController extends GetxController {
  final LogoutRepo logoutRepo;
  LogoutController({required this.logoutRepo});

  var isLoading = false.obs;

  Future<void> logout() async {
    isLoading.value = true;
    try {
      final response = await logoutRepo.logout();
      if (response.response != null && response.response!.statusCode == 200) {
        log("Logout successful");
      } else {
        log("Logout API failed or returned non-200 status");
      }
    } catch (e) {
      log("Logout Error: $e");
    } finally {
      // Clear token and user data regardless of API success
      await SharedPreferencesClass.deleteKey(AppConstants.token);
      await SharedPreferencesClass.deleteKey(AppConstants.userId);
      await SharedPreferencesClass.deleteKey(AppConstants.userRole);
      await SharedPreferencesClass.deleteKey("subscription");
      await SharedPreferencesClass.deleteKey(AppConstants.fcmToken);
      isLoading.value = false;
      
      // Route to login screen and clear history
      Get.offAllNamed(SignInScreen.routeName);
    }
  }
}
