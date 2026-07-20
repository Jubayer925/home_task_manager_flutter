import 'dart:async';
import 'dart:developer';
import 'package:alexavierhar_flutter/features/dashboard/screens/dashboard_screen.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/controller/subscription_controller.dart';
import 'package:get/get.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../../auth/controller/sign_up_controller.dart';
import '../../auth/presentation/screens/property_info_screen.dart';

class SplashController extends GetxController {


  @override
  void onInit() {

    startTimer();
    super.onInit();
  }

  Future<void> startTimer() async {

    Timer(const Duration(seconds: 2), () async {
      String? token = await SharedPreferencesClass.getValue(AppConstants.token);
      log('check token auth ======> $token');
      Get.find<SubscriptionController>().checkSubscriptionStatus();
      log("asdf:================${Get.find<SubscriptionController>().isBackendSubscribed.value}");
      log("asdf:================${Get.find<SubscriptionController>().isSubscription.value}");

      if (token == null) {
        Get.offAllNamed(AuthInfoScreen.routeName);
        return;
      } else {
        try {
          final signUpRepo = Get.find<SignUpController>().signUpRepo;
          final response = await signUpRepo.getProfile();

          if (response.response != null && response.response!.statusCode == 200) {
            final responseData = response.response!.data;
            
            final Map<String, dynamic> routingData = {};
            final dataPart = responseData['data'];

            if (dataPart is Map<String, dynamic>) {
              if (dataPart['user'] is Map<String, dynamic>) {
                routingData.addAll(Map<String, dynamic>.from(dataPart['user']));
              }
              routingData.addAll(Map<String, dynamic>.from(dataPart));
            } else if (responseData is Map<String, dynamic>) {
              routingData.addAll(Map<String, dynamic>.from(responseData));
            }

            bool emailVerified = false;
            final verifiedKeys = ['email_verified', 'is_verified', 'is_email_verified', 'verified'];
            dynamic ev;
            for (var key in verifiedKeys) {
              if (routingData[key] != null) {
                ev = routingData[key];
                break;
              }
            }
            if (routingData['email_verified_at'] != null) {
              emailVerified = true;
            } else if (ev != null) {
              if (ev == true || ev == 1 || ev == "1" || ev == "true") {
                emailVerified = true;
              }
            } else {
              bool? localIsVerified = await SharedPreferencesClass.getBoolValue(AppConstants.isVerified);
              if (localIsVerified == true) {
                emailVerified = true;
              }
            }

            bool isProperty = false;
            var ip = routingData["is_property"] ?? routingData["has_address"];
            var homeName = routingData["home_name"];
            if (ip != null || homeName != null) {
              if (ip == true || ip == 1 || ip == "1" || ip == "true" || (homeName != null && homeName.toString().isNotEmpty)) {
                isProperty = true;
              }
            } else {
              bool? localIsProperty = await SharedPreferencesClass.getBoolValue(AppConstants.isPropertyCompleted);
              if (localIsProperty == true) {
                isProperty = true;
              }
            }

            final role = routingData['role']?.toString() ?? 'owner';
            final parentId = routingData['parent_id']?.toString();

            await SharedPreferencesClass.setValue(AppConstants.userRole, role);
            if (parentId != null) {
              await SharedPreferencesClass.setValue(AppConstants.parentId, parentId);
            } else {
              await SharedPreferencesClass.deleteKey(AppConstants.parentId);
            }

            await SharedPreferencesClass.setBoolValue(AppConstants.isPropertyCompleted, isProperty);
            await SharedPreferencesClass.setBoolValue(AppConstants.isVerified, emailVerified);

            if (role == 'sub-user') {
              Get.offAll(() => DashboardScreen());
            } else if (!emailVerified) {
              await SharedPreferencesClass.deleteKey(AppConstants.token);
              Get.offAllNamed(AuthInfoScreen.routeName);
            } else if (emailVerified && !isProperty && role == 'owner') {
              Get.offAll(() => PropertyInfoScreen());
            } else {
              Get.offAll(() => DashboardScreen());
            }
          } else {
            // Token might be invalid or expired
            await SharedPreferencesClass.deleteKey(AppConstants.token);
            Get.offAllNamed(AuthInfoScreen.routeName);
          }
        } catch (e) {
          log("Profile fetch error: $e");
          Get.offAllNamed(AuthInfoScreen.routeName);
        }
      }
    });
  }
}
