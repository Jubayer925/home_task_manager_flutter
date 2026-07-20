import 'dart:convert';
import 'dart:developer';

import 'package:alexavierhar_flutter/features/settings/data/repository/settings_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/model/profile_response_model.dart';
import '../data/model/access_memberlist_model.dart';
import '../data/model/access_list_model.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SettingsController extends GetxController {
  final DioClient dioClient;
  final SettingsRepo settingsRepo;

  SettingsController({required this.dioClient, required this.settingsRepo});

  // ================= TEXT CONTROLLERS =================
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController houseController = TextEditingController();
  final TextEditingController houseAddressController = TextEditingController();

  final RxString currentFullName = ''.obs;
  final RxString currentHouseName = ''.obs;
  final RxString currentHouseAddress = ''.obs;

  final TextEditingController currentPassController = TextEditingController();
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();

  final RxString currentPassword = ''.obs;
  final RxString newPassword = ''.obs;
  final RxString confirmPassword = ''.obs;

  RxBool showCurrentPassword = true.obs;
  RxBool showNewPassword = true.obs;
  RxBool showConfirmPassword = true.obs;

  final isCreateMemberLoading = false.obs;

  // notification
  RxBool isLoadingNotification = false.obs;

  // Current user role and access
  RxString currentUserRole = 'owner'.obs;
  RxMap<String, Map<String, bool>> currentUserAccess =
      <String, Map<String, bool>>{}.obs;

  // access member list
  final Rxn<AccessMemberListResponseModel> memberListModel =
      Rxn<AccessMemberListResponseModel>();

  // Autocomplete suggestions
  var addressSuggestions = <Map<String, dynamic>>[].obs;
  RxString fullSelectedAddress = "".obs;
  RxString sessionId = "".obs;

  Future<void> fetchAddressSuggestions(String query) async {
    if (query.length < 3) {
      addressSuggestions.clear();
      return;
    }
    // Assuming settingsRepo has addressAutocomplete, otherwise we may need to add it or use dio directly. Let's check.
    // If not, we'll implement it. I'll use dioClient directly if settingsRepo lacks it, or add it to settingsRepo.
    try {
      final response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.addressAutocomplete}",
        queryParameters: {"location": query},
      );
      if (response.statusCode == 200) {
        addressSuggestions.value =
            List<Map<String, dynamic>>.from(response.data['results']);
        if (response.data['session_id'] != null) {
          sessionId.value = response.data['session_id'].toString();
        }
      }
    } catch (e) {
      log("fetchAddressSuggestions error: $e");
    }
  }

  void selectAddress(Map<String, dynamic> suggestion) {
    String fullLabel = suggestion['label'] ?? "";
    String fullValue = suggestion['value'] ?? "";
    fullSelectedAddress.value = fullValue;

    // Parse the label for immediate filling (e.g., "House Name, Street, City, Postcode")
    List<String> parts = fullLabel.split(',').map((e) => e.trim()).toList();

    if (parts.isNotEmpty) {
      houseAddressController.text = fullLabel;
    }

    addressSuggestions.clear();
  }

  // ================= IMAGE =================
  final avatarUrl = ''.obs;
  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();

  // ================= PICK IMAGE =================
  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;
    }
  }

  void removeAvatar() {
    selectedImage.value = null;
    avatarUrl.value = '';
  }

  bool get hasChanges {
    final originalName = profileModel.value?.data?.user?.name ?? '';
    final originalHouse =
        profileModel.value?.data?.user?.addresses?.homeName ?? '';
    final originalAddress =
        profileModel.value?.data?.user?.addresses?.address ?? '';

    return currentFullName.value != originalName ||
        currentHouseName.value != originalHouse ||
        currentHouseAddress.value != originalAddress ||
        selectedImage.value != null;
  }

  // ================= LOADING =================
  final isProfileLoading = false.obs;
  final isLoadingUpdateProfile = false.obs;
  final isMemberListLoading = false.obs;
  final isAccessListLoading = false.obs;
  final deletingMemberId = Rxn<dynamic>();

  //----------------------------------------------------------------------------
  //              Notification section specially toggle
  //----------------------------------------------------------------------------

  // Main toggles
  var appUpdates = false.obs;
  var familyAccessChanges = false.obs;
  var subscriptionReminders = false.obs;
  var securityAlerts = false.obs;
  var promotionalOffers = false.obs;

  // Expandable section
  var isFeatureExpanded = false.obs;
  var isFeatureEnabled = false.obs;

  // Feature list toggles
  var featureToggles = <String, RxBool>{
    "Family Flow": false.obs,
    "Chore Board": false.obs,
    "Home Scope": false.obs,
    "WattSave": false.obs,
    "Equity Insight": false.obs,
    "The Vault": false.obs,
    "Forum": false.obs,
  }.obs;

  // Toggle main feature switch
  void toggleFeatureAll(bool value) {
    isFeatureEnabled.value = value;

    // optional: all child toggle sync
    featureToggles.forEach((key, val) {
      val.value = value;
    });
    allNotificationPreference();
  }

  // Toggle expand
  void toggleExpand() {
    isFeatureExpanded.value = !isFeatureExpanded.value;
  }

// Toggle individual feature
  void toggleFeature(String key, bool value) {
    featureToggles[key]?.value = value;
    // ONLY when all ON → parent ON
    bool allOn = featureToggles.values.every((e) => e.value == true);

    isFeatureEnabled.value = allOn;
    allNotificationPreference();
  }

  @override
  void onInit() {
    super.onInit();
    getProfile();
    loadCurrentUserRoleAndAccess();

    fullNameController.addListener(() {
      currentFullName.value = fullNameController.text;
    });
    houseController.addListener(() {
      currentHouseName.value = houseController.text;
    });
    houseAddressController.addListener(() {
      currentHouseAddress.value = houseAddressController.text;
    });

    currentPassController.addListener(() {
      currentPassword.value = currentPassController.text;
    });
    newPassController.addListener(() {
      newPassword.value = newPassController.text;
    });
    confirmPassController.addListener(() {
      confirmPassword.value = confirmPassController.text;
    });
  }

  /// get All Profile Information
  final Rxn<ProfileResponseModel> profileModel = Rxn<ProfileResponseModel>();

  // update password
  var isLoadingUpdatePassword = false.obs;

  // ================= GET PROFILE =================
  Future<void> getProfile() async {
    isProfileLoading.value = true;
    try {
      final ApiResponse apiResponse = await settingsRepo.getAllProfileInfo();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200) {
        final model = ProfileResponseModel.fromJson(apiResponse.response!.data);
        profileModel.value = model;
        final user = model.data?.user;
        if (user != null) {
          if (user.parentId != null) {
            await SharedPreferencesClass.setValue(
              AppConstants.parentId,
              user.parentId.toString(),
            );
          } else {
            await SharedPreferencesClass.deleteKey(AppConstants.parentId);
          }

          if (isClosed) return;
          fullNameController.text = user.name ?? '';
          currentFullName.value = fullNameController.text;

          emailController.text = user.email ?? '';

          houseController.text = user.addresses?.homeName ?? '';
          currentHouseName.value = houseController.text;

          houseAddressController.text = user.addresses?.address ?? '';
          currentHouseAddress.value = houseAddressController.text;

          if (user.avatar != null && user.avatar!.isNotEmpty) {
            String fullAvatarUrl = user.avatar!;
            if (!fullAvatarUrl.startsWith('http')) {
              fullAvatarUrl = AppConstants.baseUrl + fullAvatarUrl;
            }
            avatarUrl.value = user.avatar != null && user.avatar!.isNotEmpty
                ? "/${user.avatar}?v=${DateTime.now().millisecondsSinceEpoch}"
                : '';

            if (kDebugMode) {
              print("Avatar URL: ${avatarUrl.value}");
            }
          } else {
            avatarUrl.value = '';
          }
        }
      } else {
        // Get.snackbar("Error", "Failed to load profile");
        log("Error, Failed to load profile");
      }
    } catch (e, s) {
      log("getProfile error: $e\n$s");
      Get.snackbar("Error", "Something went wrong 5");
    } finally {
      isProfileLoading.value = false;
    }
  }

  void resetFields() {
    final user = profileModel.value?.data?.user;
    if (user != null) {
      fullNameController.text = user.name ?? '';
      currentFullName.value = fullNameController.text;

      emailController.text = user.email ?? '';

      houseController.text = user.addresses?.homeName ?? '';
      currentHouseName.value = houseController.text;

      houseAddressController.text = user.addresses?.address ?? '';
      currentHouseAddress.value = houseAddressController.text;

      selectedImage.value = null;
    }
  }

  Future<void> refreshAllChorestList() async {
    await getProfile();
  }

  // ================= UPDATE PROFILE =================
  Future<bool> updateProfile() async {
    isLoadingUpdateProfile.value = true;
    try {
      final data = {
        "name": fullNameController.text.trim(),
        "house_name": houseController.text.trim(),
        "houseaddress": houseAddressController.text.trim(),
        "address": houseAddressController.text.trim(),
        "session_id": sessionId.value,
      };

      final ApiResponse apiResponse = await settingsRepo.updateProfile(
        data: data,
        file: selectedImage.value,
      );

      if (apiResponse.response?.statusCode == 200) {
        Fluttertoast.showToast(
            msg: "Profile updated successfully",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0);

        // Get.snackbar("Success", "Profile updated successfully");

        selectedImage.value = null; // preview reset
        await getProfile(); // fetch fresh avatar

        return true;
      } else {
        Fluttertoast.showToast(
            msg: apiResponse.message ?? "Update failed",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
        // Get.snackbar("Error", apiResponse.message ?? "Update failed");
        return false;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return false;
    } finally {
      isLoadingUpdateProfile.value = false;
    }
  }

  Future<bool> updatePassword() async {
    if (currentPassController.text.isEmpty ||
        newPassController.text.isEmpty ||
        confirmPassController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: "All fields are required",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      // Get.snackbar("Error", "All fields are required");
      return false;
    }

    if (newPassController.text != confirmPassController.text) {
      Fluttertoast.showToast(
        msg: "Passwords do not match",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      // Get.snackbar("Error", "Passwords do not match");
      return false;
    }

    isLoadingUpdatePassword.value = true;

    try {
      final data = {
        "old_password": currentPassController.text.trim(),
        "password": newPassController.text.trim(),
        "password_confirmation": confirmPassController.text.trim(),
      };

      final ApiResponse apiResponse = await settingsRepo.updatePassword(data);

      if (apiResponse.response?.statusCode == 200) {
        Fluttertoast.showToast(
          msg: "Password updated successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        //  clear fields
        currentPassController.clear();
        newPassController.clear();
        confirmPassController.clear();

        return true;
      } else {
        Fluttertoast.showToast(
          msg: apiResponse.message ?? "Failed to update password",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        // Get.snackbar(
        //   "Error",
        //   apiResponse.message ?? "Failed to update password",
        // );
        return false;
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      // Get.snackbar("Error", e.toString());
      return false;
    } finally {
      isLoadingUpdatePassword.value = false;
    }
  }

  // create member api
  Future<bool> createMember({
    required String name,
    required String email,
    required String password,
    required Map<String, Map<String, bool>> accessLevels,
  }) async {
    try {
      if (isCreateMemberLoading.value) return false;
      isCreateMemberLoading.value = true;

      final List<Map<String, dynamic>> accessList = [];

      accessLevels.forEach((key, value) {
        accessList.add({
          "module_name": convertKeyToApiName(key),
          "can_view": value["viewing"] ?? false,
          "can_add": value["adding"] ?? false,
          "can_edit": value["editing"] ?? false,
        });
      });

      final body = {
        "name": name,
        "email": email,
        "password": password,
        "access": accessList,
      };

      final response = await settingsRepo.addMember(body);

      if (response.response?.statusCode == 200 ||
          response.response?.statusCode == 201) {
        return true;
      } else {
        Fluttertoast.showToast(
          msg: response.message ?? "Failed to add member",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return false;
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      // Get.snackbar("Error", e.toString());
      return false;
    } finally {
      isCreateMemberLoading.value = false;
    }
  }

  String convertKeyToApiName(String key) {
    switch (key) {
      case "Chore Board":
        return "chores";
      case "Family Flow":
        return "family_flow";
      case "Home Scope":
        return "home_scop";
      case "WattSave":
        return "wattsaves";
      case "Equity Insight":
        return "equlity_insight";
      case "The Vault":
        return "the_vault";
      case "Forum":
        return "forum";
      default:
        return key.toLowerCase().replaceAll(" ", "_");
    }
  }

  // access member list
  Future<void> getAccessMemberList() async {
    isMemberListLoading.value = true;
    try {
      final ApiResponse apiResponse =
          await settingsRepo.getAccessMemberListInfo();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200) {
        memberListModel.value =
            AccessMemberListResponseModel.fromJson(apiResponse.response!.data);
      } else {
        log("Failed to load member list: ${apiResponse.message}");
      }
    } catch (e, s) {
      log("getAccessMemberList error: $e\n$s");
    } finally {
      isMemberListLoading.value = false;
    }
  }

  Future<void> deleteAccessMemberList({required dynamic id}) async {
    deletingMemberId.value = id;
    try {
      final ApiResponse apiResponse =
          await settingsRepo.deleteAccessListById(userId: id);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200) {
        Fluttertoast.showToast(
          msg: "Member access removed successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );
        // Get.snackbar("Success", "Member access removed successfully");
        await getAccessMemberList();
      } else {
        log("Failed to delete member: ${apiResponse.message}");
        Fluttertoast.showToast(
          msg: apiResponse.message ?? "Failed to delete member",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );

        // Get.snackbar("Error", apiResponse.message ?? "Failed to delete member");
      }
    } catch (e, s) {
      log("getAccessMemberList error: $e\n$s");
    } finally {
      deletingMemberId.value = null;
    }
  }

  final isUpdateMemberLoading = false.obs;
  Future<bool> updateMemberAccessLisInfo({
    required int userId,
    required Map<String, Map<String, bool>> accessLevels,
    bool showLoading = true,
  }) async {
    try {
      // If we are already showing a loading state (user clicked save), don't allow more requests
      if (showLoading && isUpdateMemberLoading.value) return false;

      if (showLoading) isUpdateMemberLoading.value = true;

      final List<Map<String, dynamic>> accessList = [];

      accessLevels.forEach((key, value) {
        accessList.add({
          "module_name": convertKeyToApiName(key),
          "can_view": value["viewing"] ?? false,
          "can_add": value["adding"] ?? false,
          "can_edit": value["editing"] ?? false,
        });
      });

      final body = {
        "user_id": userId,
        "access": accessList,
      };

      print("DEBUG: Updating Access for User ID: $userId");
      print("DEBUG: Access List: ${jsonEncode(accessList)}");

      final response =
          await settingsRepo.updateMemberAccessLisInfo(body, userId: userId);

      if (response.response?.statusCode == 200 ||
          response.response?.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      if (showLoading) Get.snackbar("Error", e.toString());
      return false;
    } finally {
      if (showLoading) isUpdateMemberLoading.value = false;
    }
  }

  // member specific access list
  final Rxn<AccessListResponseModel> accessListModel =
      Rxn<AccessListResponseModel>();

  Future<void> getAccessList(dynamic userId) async {
    isAccessListLoading.value = true;
    try {
      print("PERM DEBUG: Calling API for userId: $userId");
      print(
          "PERM DEBUG: URL: ${AppConstants.baseUrl}${AppConstants.accessList(userId)}");

      final ApiResponse apiResponse =
          await settingsRepo.getAccessListInfo(userId);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200) {
        print(
            "PERM DEBUG: Access List Raw Response Data: ${apiResponse.response!.data}");
        accessListModel.value =
            AccessListResponseModel.fromJson(apiResponse.response!.data);
      } else {
        print(
            "PERM DEBUG: Failed to load access list! Status: ${apiResponse.response?.statusCode}, Message: ${apiResponse.message}");
      }
    } catch (e, s) {
      log("getAccessList error: $e\n$s");
    } finally {
      isAccessListLoading.value = false;
    }
  }

  // --- Current User Access Logic ---

  Future<void> loadCurrentUserRoleAndAccess() async {
    String? role = await SharedPreferencesClass.getValue(AppConstants.userRole);
    currentUserRole.value = role?.toLowerCase() ?? 'owner';
    log("PERM DEBUG: Loaded User Role: ${currentUserRole.value}");

    if (currentUserRole.value == 'sub-user' ||
        currentUserRole.value == 'sub user') {
      String? userId =
          await SharedPreferencesClass.getValue(AppConstants.userId);
      print("PERM DEBUG: Sub-user detected. Skipping member list API.");
      print("PERM DEBUG: Sub-user ID: $userId");
      if (userId != null) {
        await getAccessList(userId);
        if (accessListModel.value != null) {
          print(
              "PERM DEBUG: Found access list for user $userId. Populating map...");
          _populateCurrentUserAccess(accessListModel.value!);
        } else {
          print("PERM DEBUG: Access list model is null after fetching!");
        }
      }
    } else {
      print("PERM DEBUG: Owner detected. Fetching member list...");
      getAccessMemberList();
    }
  }

  void _populateCurrentUserAccess(AccessListResponseModel model) {
    final accessList = model.data?.access ?? [];
    Map<String, Map<String, bool>> accessMap = {};
    for (var access in accessList) {
      final uiName = convertApiNameToKey(access.moduleName ?? "");
      bool isEditing = access.canEdit == 1 || access.canEdit == true;
      bool isViewing = access.canView == 1 || access.canView == true;

      accessMap[uiName] = {
        "viewing": isViewing,
        "adding": isEditing || (access.canAdd == 1 || access.canAdd == true),
        "editing": isEditing,
      };

      print(
          "PERM DEBUG: [$uiName] -> Viewing: ${accessMap[uiName]!["viewing"]}, Adding: ${accessMap[uiName]!["adding"]}, Editing: ${accessMap[uiName]!["editing"]} (API Raw: View=${access.canView}, Add=${access.canAdd}, Edit=${access.canEdit})");
    }
    currentUserAccess.value = accessMap;
    print("PERM DEBUG: Final currentUserAccess Map: $accessMap");
  }

  String convertApiNameToKey(String apiName) {
    switch (apiName) {
      case "chores":
        return "Chore Board";
      case "family_flow":
        return "Family Flow";
      case "home_scop":
        return "Home Scope";
      case "wattsaves":
        return "WattSave";
      case "equlity_insight":
        return "Equity Insight";
      case "the_vault":
        return "The Vault";
      case "forum":
        return "Forum";
      default:
        return apiName;
    }
  }

  bool hasAddAccess(String module) {
    if (currentUserRole.value == 'owner') return true;
    final access = currentUserAccess[module];
    bool canAdd = (access?["adding"] ?? false) || (access?["editing"] ?? false);
    log("PERM DEBUG: Check Add Access for [$module] -> Result: $canAdd (Access Map: $access)");
    return canAdd;
  }

  bool hasEditAccess(String module) {
    if (currentUserRole.value == 'owner') return true;
    bool canEdit = currentUserAccess[module]?["editing"] ?? false;
    log("PERM DEBUG: Check Edit Access for [$module] -> Result: $canEdit");
    return canEdit;
  }

  // --- Professional Error Messages ---
  void showAddDeniedMessage() {
    Fluttertoast.showToast(
      msg: "You don't have permission to add new items.",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.white,
      textColor: Colors.black,
      fontSize: 16,
    );
  }

  void showEditDeniedMessage() {
    Fluttertoast.showToast(
      msg: "You don't have permission to edit this feature.",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.white,
      textColor: Colors.black,
      fontSize: 16,
    );
  }

  // notification

  Future<bool> allNotificationPreference() async {
    isLoadingNotification.value = true;
    try {
      final Map<String, dynamic> data = {
        "app_updates": appUpdates.value ? 1 : 0,
        "family_access_changes": familyAccessChanges.value ? 1 : 0,
        "subscription_reminders": subscriptionReminders.value ? 1 : 0,
        "security_alerts": securityAlerts.value ? 1 : 0,
        "promotional_offers": promotionalOffers.value ? 1 : 0,
        "feature_notifications": isFeatureEnabled.value ? 1 : 0,
        "family_flow": featureToggles["Family Flow"]?.value == true ? 1 : 0,
        "chore_board": featureToggles["Chore Board"]?.value == true ? 1 : 0,
        "home_scope": featureToggles["Home Scope"]?.value == true ? 1 : 0,
        "wattsave": featureToggles["WattSave"]?.value == true ? 1 : 0,
        "equity_insight":
            featureToggles["Equity Insight"]?.value == true ? 1 : 0,
        "vault": featureToggles["The Vault"]?.value == true ? 1 : 0,
        "forum": featureToggles["Forum"]?.value == true ? 1 : 0,
      };

      print("Sending Notification Preferences: $data");

      final ApiResponse apiResponse =
          await settingsRepo.allNotificationAccess(data: data);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          (apiResponse.response!.statusCode == 200 ||
              apiResponse.response!.statusCode == 201)) {
        log("Notification preferences updated successfully");
        return true;
      } else {
        Fluttertoast.showToast(
          msg: apiResponse.message ??
              "Failed to update notification preferences",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.white,
          textColor: Colors.black,
          fontSize: 16.0,
        );
        return false;
      }
    } catch (e) {
      log("allNotificationPreference error: $e");
      Fluttertoast.showToast(
        msg: "Something went wrong while updating preferences",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return false;
    } finally {
      isLoadingNotification.value = false;
    }
  }

  @override
  void onClose() {
    currentPassController.removeListener(
        () => currentPassword.value = currentPassController.text);
    newPassController
        .removeListener(() => newPassword.value = newPassController.text);
    confirmPassController.removeListener(
        () => confirmPassword.value = confirmPassController.text);

    fullNameController.dispose();
    emailController.dispose();
    houseController.dispose();
    currentPassController.dispose();
    newPassController.dispose();
    confirmPassController.dispose();
    super.onClose();
  }

  //============================================================================
  // Token Expiration
  //============================================================================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }
}
