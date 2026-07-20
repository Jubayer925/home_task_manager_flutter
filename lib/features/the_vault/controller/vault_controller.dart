import 'dart:developer';
import 'dart:io';
import 'package:alexavierhar_flutter/features/the_vault/data/model/vault_notification_model.dart';
import 'package:alexavierhar_flutter/features/the_vault/data/model/vault_response_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/repository/valut_repo.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:background_downloader/background_downloader.dart';
enum ReminderType { thirtyDays, custom }

class VaultController extends GetxController {
  final DioClient dioClient;
  final VaultRepo vaultRepo;

  VaultController({required this.dioClient, required this.vaultRepo});

  // Single source of truth for reminder
  Rx<ReminderType?> selectedReminderType = Rx<ReminderType?>(null);
  final selectedValue = 7.obs;

  // Key: document ID, Value: download progress (0.0 to 1.0)
  var downloadProgress = <int, double>{}.obs;
  // Key: document ID, Value: boolean indicating if downloading
  var downloadingStates = <int, bool>{}.obs;



  @override
  void onInit() {
    toggleFilter('All');
    getAllVaultNotificationInfo();
    super.onInit();
  }



// Refresh indicator state
  final isRefreshing = false.obs;

  /// ===== Refresh Data Method =====
  Future<void> refreshAllData() async {
    isRefreshing.value = true;
    try {
      // Refresh both data sources simultaneously
      await Future.wait([
        getAllVaultInfo(getCurrentFilterParams()),
        getAllVaultNotificationInfo(),
      ]);
    } catch (e) {
      //Get.snackbar('Error', 'Failed to refresh data');
      debugPrint("Refresh error: $e");
    } finally {
      isRefreshing.value = false;
    }
  }


  /// ===== Get current filter parameters =====
  Map<String, dynamic> getCurrentFilterParams() {
    Map<String, dynamic> params = {};
    if (selectedFilter.value != 'All') {
      params['category_name'] = selectedFilter.value.toLowerCase();
    }
    return params;
  }

  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();

  RxString selectedDocumentType = ''.obs;
  var isAddDocumentLoading = false.obs;
  RxString selectedFilter = 'All'.obs;

  /// ===== Image Picker =====
  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;
    }
  }

  void selectDocumentType(String type) {
    selectedDocumentType.value = type;
  }

  /// ===== Reminder Selection =====
  RxBool isThirtyChecked = false.obs;
  RxBool isCustomChecked = false.obs;

  void selectReminder(ReminderType type) {
    selectedReminderType.value = type;

    // update the RxBool values
    isThirtyChecked.value = type == ReminderType.thirtyDays;
    isCustomChecked.value = type == ReminderType.custom;
  }



  /// Toggle the current filter

  void toggleFilter(String filter) {
    selectedFilter.value = filter;

    // Prepare API params
    Map<String, dynamic> params = {};
    if (filter != 'All') {
      params['category_name'] = filter.toLowerCase();
    }

    // Call API
    getAllVaultInfo(params);
  }




  int getReminderDays() {
    if (selectedReminderType.value == ReminderType.thirtyDays) return 30;
    return selectedValue.value;
  }


  Future<void> refreshDocumentList() async {
    Map<String, dynamic> params = {};
    if (selectedFilter.value != 'All') {
      params['category_name'] = selectedFilter.value.toLowerCase();
    }
    await getAllVaultInfo(params);
    await getAllVaultNotificationInfo();
  }

  /// ===== Add Document =====
  Future<bool?> add({
    XFile? file,
    List<XFile>? files,
    required String name,
    required String type,
    required String activationDate,
    required String expirationDate,
    required String coverage,
  }) async {
    isAddDocumentLoading.value = true;

    try {
      final data = {
        "name": name,
        "type": type.toLowerCase(),
        "activation_date": activationDate,
        "expiration_date": expirationDate,
        "remaining_days": getReminderDays(),
        "coverage": coverage,
      };

      ApiResponse apiResponse = await vaultRepo.addDocumentData(
        data: data,
        file: file,
        files: files,
        fileKey: 'file',
      );

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Fluttertoast.showToast(
          msg: apiResponse.message ?? 'Server connection failed',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        // Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        // Refresh the document list after successful addition
        await refreshDocumentList();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Fluttertoast.showToast(
          msg: displayMessage,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.black87,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addDocument: $e\n$stackTrace");
      Fluttertoast.showToast(
        msg: 'An unexpected error occurred. Please try again.',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return false;
    } finally {
      isAddDocumentLoading.value = false;
    }
  }

  var isUpdateDocumentLoading = false.obs;

  Future<bool?> updateDocument({
    required dynamic id,
    XFile? file,
    List<XFile>? files,
    required String name,
    required String type,
    required String activationDate,
    required String expirationDate,
    required String coverage,
  }) async {
    isUpdateDocumentLoading.value = true;

    try {
      final data = {
        "name": name,
        "type": type.toLowerCase(),
        "activation_date": activationDate,
        "expiration_date": expirationDate,
        "remaining_days": getReminderDays(),
        "coverage": coverage,
      };

      ApiResponse apiResponse = await vaultRepo.updateDocumentData(
        id: id,
        data: data,
        file: file,
        files: files,
        fileKey: 'file',
      );

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Fluttertoast.showToast(
          msg: apiResponse.message ?? 'Server connection failed',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        // Refresh the document list after successful update
        await refreshDocumentList();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Fluttertoast.showToast(
          msg: displayMessage,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in updateDocument: $e\n$stackTrace");
      Fluttertoast.showToast(
        msg: 'An unexpected error occurred. Please try again.',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return false;
    } finally {
      isUpdateDocumentLoading.value = false;
    }
  }

  var isLoadingEditDocument = false.obs;
  Future<DocumentationModel?> getEditDocument(dynamic id) async {
    isLoadingEditDocument.value = true;
    try {
      ApiResponse apiResponse = await vaultRepo.getEditVaultDocument(id: id);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        
        final data = apiResponse.response!.data['data'];
        if (data != null) {
          return DocumentationModel.fromJson(data);
        }
      }
      return null;
    } catch (e, stackTrace) {
      log("Error in getEditDocument: $e\n$stackTrace");
      return null;
    } finally {
      isLoadingEditDocument.value = false;
    }
  }





  //==========================get vault documentation data======================
  var isLoadingVaultData = false.obs;
  VaultResponseModel? vaultResponseModel;
  var documentationList = <DocumentationModel>[].obs;


  Future<void> getAllVaultInfo(dynamic params) async {
    isLoadingVaultData.value = true;
    try {
      ApiResponse apiResponse = await vaultRepo.getVaultData(params);
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'

        vaultResponseModel = VaultResponseModel.fromJson(apiResponse.response!.data);
        documentationList.clear();

        if (vaultResponseModel?.data != null) {
          documentationList.addAll(vaultResponseModel!.data!);
        }
      }
    } catch (e) {
      // Get.snackbar('Error', 'Failed to load room icons');
      log('================= Failed to load room icons');

      debugPrint("Error: $e");
    } finally {
      isLoadingVaultData .value = false;
    }
  }



  var isLoadingSearchData = false.obs;

  Future<void> searchVaultInfo({String? categoryName, String? search}) async {
    isLoadingSearchData.value = true;
    try {
      // Prepare query parameters
      Map<String, dynamic> queryParams = {};

      // Only add category_name if it's not null and not empty
      if (categoryName != null && categoryName.isNotEmpty && categoryName != 'all') {
        queryParams['category_name'] = categoryName;
      }

      // Only add search if it's not null and not empty
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      print('Search params: $queryParams'); // Debug print

      ApiResponse apiResponse = await vaultRepo.searchVaultData(
        categoryName: queryParams['category_name'],
        search: queryParams['search'],
      );

      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        vaultResponseModel = VaultResponseModel.fromJson(apiResponse.response!.data);
        documentationList.clear();
        if (vaultResponseModel?.data != null) {
          documentationList.addAll(vaultResponseModel!.data!);
        }
      } else {
        documentationList.clear();
      }
    } catch (e) {
      // Get.snackbar('Error', 'Failed to load documents');
      debugPrint("Error: $e");
    } finally {
      isLoadingSearchData.value = false;
    }
  }



  var isLoadingVaultNotificationData = false.obs;
  VaultNotificationModel? vaultNotificationModel;
  var notificationList= <VaultNotifcationData>[].obs;


  Future<void> getAllVaultNotificationInfo() async {
    isLoadingVaultNotificationData.value = true;
    try {
      ApiResponse apiResponse = await vaultRepo.getVaultNotification();
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'

        vaultNotificationModel = VaultNotificationModel.fromJson(apiResponse.response!.data);
        notificationList.clear();

        if (vaultNotificationModel?.data != null) {
          notificationList.addAll(vaultNotificationModel!.data!);
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to load room icons',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      debugPrint("Error: $e");
    } finally {
      isLoadingVaultNotificationData .value = false;
    }
  }

  var isRemovingNotification = false.obs;

  Future<bool> removeNotification({required dynamic id, required BuildContext context}) async {
    isRemovingNotification.value = true;
    try {
      ApiResponse apiResponse = await vaultRepo.removeVaultNotification(id: id);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await getAllVaultNotificationInfo();
        Fluttertoast.showToast(
          msg: apiResponse.response!.data['message'] ?? 'Notification removed successfully',
        );
        return true;
      } else {
        Fluttertoast.showToast(
          msg: apiResponse.message ?? 'Failed to remove notification',
        );
        return false;
      }
    } catch (e) {
      log("Error removing notification: $e");
      Fluttertoast.showToast(
        msg: 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isRemovingNotification.value = false;
    }
  }

  /// ============== Token Expiration Handler ==============
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }


  /// ===== Download Document =====
  Future<void> downloadDocument(DocumentationModel doc, BuildContext context) async {
    final docId = doc.id;
    final fileUrl = doc.path;
    
    if (docId == null || fileUrl == null || fileUrl.isEmpty) {
      log('Invalid document URL');
      return;
    }

    // Determine filename
    String fileName = fileUrl.split('/').last;
    if (fileName.contains('?')) {
      fileName = fileName.split('?').first;
    }
    // If name is clean (e.g. no extension), let's fallback using document type or default
    if (!fileName.contains('.')) {
      String ext = 'pdf';
      if (doc.name != null && doc.name!.toLowerCase().contains('png')) ext = 'png';
      else if (doc.name != null && doc.name!.toLowerCase().contains('jpg')) ext = 'jpg';
      else if (doc.name != null && doc.name!.toLowerCase().contains('jpeg')) ext = 'jpeg';
      fileName = "$fileName.$ext";
    }

    // Copy headers from existing dioClient if authorization is needed
    Map<String, String> headers = {};
    if (dioClient.dio != null && dioClient.dio!.options.headers.containsKey('Authorization')) {
      headers['Authorization'] = dioClient.dio!.options.headers['Authorization'].toString();
    }

    // Create the download task
    final task = DownloadTask(
        url: fileUrl,
        filename: fileName,
        headers: headers,
        directory: 'Orddu',
        baseDirectory: Platform.isIOS ? BaseDirectory.applicationDocuments : BaseDirectory.applicationSupport,
        updates: Updates.statusAndProgress,
        retries: 3,
        allowPause: true,
        metaData: 'Vault Document'
    );

    // Configure notifications for this task
    FileDownloader().configureNotificationForTask(
      task,
      running: const TaskNotification('Downloading file...', '{filename}'),
      complete: const TaskNotification('Download completed', 'Saved in Downloads/Orddu\nTap to open'),
      error: const TaskNotification('Download Failed', '{filename}'),
      paused: const TaskNotification('Download Paused', '{filename}'),
      progressBar: true,
      tapOpensFile: true,
    );

    Fluttertoast.showToast(
      msg: "Downloading file...\nSaving to Downloads/Orddu\nCheck notification for progress",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
    );

    try {
      if (Platform.isAndroid) {
        // Await the download so we can move it to the public Downloads folder upon completion
        final result = await FileDownloader().download(task);
        if (result.status == TaskStatus.complete) {
          try {
            final originalPath = await task.filePath();
            final fileBytes = await File(originalPath).readAsBytes();
            
            // Move the file to Android's public Downloads folder under Orddu/ (Scoped Storage safe)
            await FileDownloader().moveToSharedStorage(task, SharedStorage.downloads, directory: 'Orddu');
            
            // Restore the original file so the notification's 'tapOpensFile' can find and open it
            await File(originalPath).writeAsBytes(fileBytes);
            log("Download complete and saved to Downloads/Orddu: $fileName");
          } catch (e) {
            log("Failed to process shared storage move: $e");
          }
        }
      } else {
        // Enqueue the task natively for iOS (Files app access configured via Info.plist)
        await FileDownloader().enqueue(task);
        log("Download enqueued: $fileName");
      }
    } catch (e) {
      log("Download failed: $e");
    }
  }

  var isDeletingDocument = false.obs;
  Future<bool> deleteDocument({required dynamic id}) async {
    isDeletingDocument.value = true;
    try {
      ApiResponse apiResponse = await vaultRepo.deleteVaultDocument(id: id);
      handleTokenExpiration(apiResponse);
      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await refreshDocumentList();

        Fluttertoast.showToast(msg:"${apiResponse.response!.data['message']}");

        return true;
      } else {

        Fluttertoast.showToast(msg: "${apiResponse.message} ?? 'Failed to delete document");
        return false;
      }
    } catch (e) {
      log("Error deleting document: $e");
      Fluttertoast.showToast(msg: "An unexpected error occurred. Please try again. $e");
      return false;
    } finally {
      isDeletingDocument.value = false;
    }
  }

}


