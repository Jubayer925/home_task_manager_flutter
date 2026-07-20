import 'dart:developer';
import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:alexavierhar_flutter/features/auth/data/repository/sign_up_repo.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/property_info_screen.dart';
import 'package:alexavierhar_flutter/features/dashboard/screens/dashboard_screen.dart';
import 'package:alexavierhar_flutter/features/subscription_screen/controller/subscription_controller.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../presentation/screens/otp_verify_screen.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SignUpController extends GetxController {
  final SignUpRepo signUpRepo;
  final SharedPreferencesClass sharedPreferencesClass;
  final SubscriptionController subscriptionController;

  SignUpController(
      {required this.signUpRepo,
      required this.sharedPreferencesClass,
      required this.subscriptionController}) {
    countryController.text = "United Kingdom";
    cityController.text = ""; // Default empty
  }

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final houseNameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();
  final propertyValueController = TextEditingController();

  // Reactive states
  RxBool isAgreeChecked = false.obs;
  RxBool isTipsChecked = false.obs;
  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  RxBool isLoading = false.obs;

  // Autocomplete suggestions
  var addressSuggestions = <Map<String, dynamic>>[].obs;
  RxString sessionId = "".obs;

  // Selected plan_id (Stored locally)
  RxString fullSelectedAddress = "".obs;

  // Dropdown lists
  final List<String> countries = [
    "United Kingdom",
  ];
  final RxList<String> cities = [
    "London",
    "Manchester",
    "Birmingham",
    "Glasgow",
    "Liverpool"
  ].obs;

  // Selections
  RxString selectedCountry = "United Kingdom".obs;
  RxString selectedCity = "".obs;

  @override
  void onInit() {
    super.onInit();
  }


  // Address Autocomplete logic
  Future<void> fetchAddressSuggestions(String query) async {
    if (query.length < 3) {
      addressSuggestions.clear();
      return;
    }
    ApiResponse response = await signUpRepo.addressAutocomplete(query);
    if (response.response != null && response.response!.statusCode == 200) {
      addressSuggestions.value =
          List<Map<String, dynamic>>.from(response.response!.data['results']);
      if (response.response!.data['session_id'] != null) {
        sessionId.value = response.response!.data['session_id'].toString();
      }
    }
  }

  void selectAddress(Map<String, dynamic> suggestion) {
    String fullLabel = suggestion['label'] ?? "";
    String fullValue = suggestion['value'] ?? "";
    fullSelectedAddress.value = fullValue;
    
    // Autofill the entire label into the Address field, keeping House Name unchanged
    addressController.text = fullLabel;
    
    // Parse the label for immediate filling (e.g., "House Name, Street, City, Postcode")
    List<String> parts = fullLabel.split(',').map((e) => e.trim()).toList();
    
    // Try to guess City (usually the 2nd or 3rd part from the end in UK addresses)
    if (parts.length >= 3) {
      String guessedCity = parts[parts.length - 2];
      cityController.text = guessedCity;
    } else if (parts.length == 2) {
      String guessedCity = parts[1];
      cityController.text = guessedCity;
    }
    
    // Removed redundant fetchAddressDetails call.
    // Details will be fetched during the save process when the 'Continue' button is clicked.
    
    addressSuggestions.clear();
  }


  // Registration logic
  Future<void> register() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
       Fluttertoast.showToast(
          msg: "Please fill all required fields",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM);

      // Get.snackbar("Error", "Please fill all required fields",
      //     backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }


    if (passwordController.text != confirmPasswordController.text) {
      Fluttertoast.showToast(
          msg: "Passwords do not match",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM);
      // Get.snackbar("Error", "Passwords do not match",
      //     backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    Map<String, dynamic> data = {
      "name": nameController.text,
      "email": emailController.text,
      "phone": phoneController.text,
      "password": passwordController.text,
      "password_confirmation": confirmPasswordController.text,
    };

    ApiResponse response = await signUpRepo.register(data);
    isLoading.value = false;

    if (response.response != null) {
      final responseData = response.response!.data;

      if (response.response!.statusCode == 201 || response.response!.statusCode == 200) {
        final message = responseData["data"]?["message"] ??
            responseData["message"] ??
            "Registration successful";
        if (response.response!.statusCode == 201) {
          // New User
          final userId = responseData["data"]?["user"]?["id"]?.toString() ??
              responseData["data"]?["user_id"]?.toString();

          if (userId != null) {
            await SharedPreferencesClass.setValue(AppConstants.userId, userId);
            // Identify user in RevenueCat
            await subscriptionController.identifyUser();
          }

          Fluttertoast.showToast(
              msg: message,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
          );

        }

        // Unified routing data
        final Map<String, dynamic> routingData = {};
        if (responseData["data"]?["user"] is Map<String, dynamic>) {
          routingData
              .addAll(Map<String, dynamic>.from(responseData["data"]["user"]));
        }
        if (responseData["data"] is Map<String, dynamic>) {
          routingData.addAll(Map<String, dynamic>.from(responseData["data"]));
        }

        if (response.response!.statusCode == 200 || response.response!.statusCode == 201) {
          log("🚀 New user created. Navigating to OTP verification.");
          Get.toNamed(
            VerifyOtpScreen.routeName,
            arguments: emailController.text.trim(),
          );
          return;
        }

        routeBasedOnState(routingData);
      }
    } else {
      Fluttertoast.showToast(
        msg: response.message ,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );

      // Get.snackbar("Error", response.message ?? "Registration failed",
      //     backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  // State-driven routing logic
  void routeBasedOnState(Map<String, dynamic> data) async {
    final setupStatus = data['setup_status'] is Map<String, dynamic>
        ? data['setup_status'] as Map<String, dynamic>
        : {};
    final userPart = data['user'] is Map<String, dynamic>
        ? data['user'] as Map<String, dynamic>
        : {};

    // ================= EMAIL VERIFIED =================
    final verifiedKeys = [
      'email_verified',
      'is_verified',
      'is_email_verified',
      'verified'
    ];

    bool emailVerified = false;

    // Check direct flags in 'data', 'setupStatus', and 'userPart'
    for (var key in verifiedKeys) {
      var val = data[key] ?? setupStatus[key] ?? userPart[key];
      if (val == true || val == 1 || val == "1" || val == "true") {
        emailVerified = true;
        break;
      }
    }

    // Check email_verified_at timestamp
    if (data['email_verified_at'] != null ||
        setupStatus['email_verified_at'] != null ||
        userPart['email_verified_at'] != null) {
      emailVerified = true;
    }

    // If not verified from API, check local storage (optional backup)
    if (!emailVerified) {
      bool? localVerified = await SharedPreferencesClass.getBoolValue(AppConstants.isVerified);
      if (localVerified == true) {
        log("📍 Using local verification status: true");
        emailVerified = true;
      }
    }

    // ================= FLAGS =================
    final role = data['role']?.toString() ?? setupStatus['role']?.toString() ?? userPart['role']?.toString() ?? 'owner';

    bool hasSubscription = data['has_subscription'] ??
        setupStatus['has_subscription'] ??
        data['subscription'] ??
        setupStatus['subscription'] ??
        userPart['subscription'] ??
        false;

    bool hasAddress = data['has_address'] ??
        setupStatus['has_address'] ??
        data['has_property'] ??
        setupStatus['has_property'] ??
        data['has_home'] ??
        setupStatus['has_home'] ??
        data['is_property'] ??
        setupStatus['is_property'] ??
        userPart['has_address'] ??
        userPart['is_property'] ??
        false;

    log("📊 Flow State - Role: $role, Verified: $emailVerified, Address: $hasAddress, Subscribed: $hasSubscription");
    log("PERM DEBUG: routingData role is: $role");

    // ================= ROUTING =================

    if (role == 'sub-user') {
      log("🚀 Sub-user → Dashboard");
      Get.offAllNamed(DashboardScreen.routeName);
      return;
    }

    // 1. Email not verified
    if (!emailVerified) {
      log("🚀 OTP Required");
      Get.toNamed(
        VerifyOtpScreen.routeName,
        arguments:
        emailController.text.isNotEmpty ? emailController.text : null,
      );
      return;
    }

    // 2. Address missing (Only for owners)
    if (!hasAddress && role == 'owner') {
      log("🚀 Go to Property Info");
      Get.toNamed(PropertyInfoScreen.routeName);
      return;
    }

    // 3. Skip Subscription and go to Dashboard
    log("🚀 Setup Complete (Skipping Subscription) → Dashboard");
    Get.offAllNamed(DashboardScreen.routeName);

    // 4. Everything complete
    log("🚀 All Done → Dashboard");
    Get.offAllNamed(DashboardScreen.routeName);
  }

  // Save Property Info for Address Setup Screen (Redirects to Login)
  Future<void> savePropertyInfoAndLogin() async {
    if (houseNameController.text.isEmpty || addressController.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please fill property information",
          toastLength: Toast.LENGTH_SHORT,
         gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
      );

      return;
    }

    isLoading.value = true;
    ApiResponse response = await signUpRepo.savePropertyInfo(
        fullSelectedAddress.value.isNotEmpty
            ? fullSelectedAddress.value
            : addressController.text, 
        houseNameController.text,
        sessionId: sessionId.value);
    isLoading.value = false;

    if (response.response != null && response.response!.statusCode == 231 ||
        response.response!.statusCode == 200) {
      log("📍 Address setup successful via dedicated screen. Redirecting to Login.");

      // Cleanup session and redirect to login as per user request
      await SharedPreferencesClass.deleteKey(AppConstants.token);
      Get.offAllNamed('/sign_in');
    } else if (response.message != null &&
        response.message!.toLowerCase().contains("already exists")) {
      log("📍 Address already exists. Redirecting to Login.");
      await SharedPreferencesClass.deleteKey(AppConstants.token);
      Get.offAllNamed('/sign_in');
    } else {
      Fluttertoast.showToast(
          msg: response.message ?? "Failed to save property info",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );


      // Get.snackbar("Error", response.message ?? "Failed to save property info",
      //     backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  // Check user status from /me API and route
  Future<void> checkUserStatusAndRoute() async {
    isLoading.value = true;
    try {
      ApiResponse response = await signUpRepo.getProfile();
      isLoading.value = false;

      if (response.response != null && response.response!.statusCode == 200) {
        final responseBody = response.response!.data;
        final Map<String, dynamic> routingData = {};
        final dataPart = responseBody['data'];

        if (dataPart is Map<String, dynamic>) {
          if (dataPart['user'] is Map<String, dynamic>) {
            routingData.addAll(Map<String, dynamic>.from(dataPart['user']));
          }
          routingData.addAll(Map<String, dynamic>.from(dataPart));
        } else if (responseBody is Map<String, dynamic>) {
          routingData.addAll(Map<String, dynamic>.from(responseBody));
        }

        if (routingData.isNotEmpty) {
          routeBasedOnState(routingData);
        } else {
          log("⚠️ Profile check: Unexpected data format");
          Get.offAllNamed('/sign_in');
        }
      } else {
        // If profile fails (e.g. 500), go to sign in
        Get.offAllNamed('/sign_in');
      }
    } catch (e) {
      isLoading.value = false;
      // Redirect to sign in on error
      Get.offAllNamed('/sign_in');
    }
  }

  // Save Property Info logic
  Future<void> savePropertyInfo() async {
    if (houseNameController.text.isEmpty || addressController.text.isEmpty) {

      Fluttertoast.showToast(
          msg: "Please fill property information",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

      return;
    }

    // 🔥 STEP 1: Ensure full address exists
    if (fullSelectedAddress.value.isEmpty) {
      Fluttertoast.showToast(
          msg: "Please select a valid address from suggestions",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );


      // Get.snackbar(
      //   "Error",
      //   "Please select a valid address from suggestions",
      //   backgroundColor: Colors.redAccent,
      //   colorText: Colors.white,
      // );
      return;
    }

    isLoading.value = true;

    // 🔥 STEP 2: Now save property via details API
    ApiResponse response = await signUpRepo.savePropertyInfo(
      fullSelectedAddress.value,
      houseNameController.text,
      sessionId: sessionId.value,
    );

    isLoading.value = false;

    if (response.response != null &&
        (response.response!.statusCode == 200 ||
            response.response!.statusCode == 201)) {

      final body = response.response!.data;

      if (body is Map<String, dynamic> &&
          body.containsKey('error') &&
          body['error'].toString().toLowerCase().contains("already exists")) {
        log("📍 Address already exists (HTTP 200 case)");
        await _handlePropertySetupSuccess({});
      } else {
        final responseData = body['data'] ?? body;
        await _handlePropertySetupSuccess(
          responseData is Map<String, dynamic> ? responseData : {},
        );
      }
    } else {
      if (response.message != null &&
          response.message!.toLowerCase().contains("already exists")) {
        log("📍 Address already exists (HTTP Error case)");
        await _handlePropertySetupSuccess({});
      } else {
        Fluttertoast.showToast(
            msg: response.message ?? "Failed to save property info",
            toastLength: Toast.LENGTH_SHORT,
           gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
        );




      }
    }
  }

  // Unified handler for successful property setup (or 'already exists' cases)
  Future<void> _handlePropertySetupSuccess(
      Map<String, dynamic> responseData) async {

    await SharedPreferencesClass.setBoolValue(
        AppConstants.isPropertyCompleted, true);

    if (responseData.isNotEmpty) {
      if (responseData['home_name'] != null) {
        houseNameController.text = responseData['home_name'].toString();
      }

      if (responseData['address'] != null) {
        addressController.text = responseData['address'].toString();
      }

      if (responseData['city'] != null) {
        selectedCity.value = responseData['city'].toString();
        cityController.text = responseData['city'].toString();
      }

      if (responseData['country'] != null) {
        selectedCountry.value = responseData['country'].toString();
        countryController.text = responseData['country'].toString();
      }
    }

    // Go directly to Dashboard, skipping subscription
    log("🚀 Property Setup Success → Dashboard");
    Get.offAllNamed(DashboardScreen.routeName);
  }

  // Fetch structured address details
  Future<void> fetchAddressDetails(String fullAddress) async {
    isLoading.value = true;
    try {
      String encodedAddress = Uri.encodeComponent(fullAddress);
      log("📡 Fetching details for: $fullAddress");

      ApiResponse response = await signUpRepo.getAddressDetails(encodedAddress, sessionId: sessionId.value);
      
      if (response.response != null && response.response!.statusCode == 200) {
        final data = response.response!.data['data'] ?? response.response!.data;
        log("✅ Address data received: $data");

        // Set House Name / Number
        if (data['home_name'] != null && data['home_name'].toString().isNotEmpty) {
          houseNameController.text = data['home_name'].toString();
        }

        // Set Street Address
        if (data['address'] != null) {
          addressController.text = data['address'].toString();
        }

        // Set City
        if (data['city'] != null) {
          String city = data['city'].toString();
          selectedCity.value = city;
          cityController.text = city;
        }

        // Set Country (Ensuring it stays UK or updates if API says otherwise)
        if (data['country'] != null) {
          String country = data['country'].toString();
          selectedCountry.value = country;
          countryController.text = country;
        }

        // Set Property Value
        if (data['property_value'] != null) {
          propertyValueController.text = data['property_value'].toString();
        }
      } else {
        log("❌ Failed to fetch address details: ${response.message}");
      }
    } catch (e) {
      log("❌ Error fetching address details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    houseNameController.dispose();
    addressController.dispose();
    cityController.dispose();
    countryController.dispose();
    propertyValueController.dispose();
    super.onClose();
  }
}
