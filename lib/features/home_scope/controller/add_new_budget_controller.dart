
import 'dart:developer';

import 'package:alexavierhar_flutter/features/home_scope/data/model/budget_overview_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../../the_vault/data/model/budget_response_model.dart';
import '../data/repository/budget_repo.dart';


class AddNewBudgetController extends GetxController {
  final BudgetRepo budgetRepo;
  final DioClient dioClient;

  AddNewBudgetController({
    required this.budgetRepo,
    required this.dioClient,
  });

  void _showToast(String title, String message) {
    final isError = title.toLowerCase().contains('error');
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 3,
      backgroundColor: isError ? Colors.redAccent : Colors.green,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  /// ------------------ State ------------------
  RxBool isLoading = false.obs;

  //RxString selectedMonth = 'one'.obs;
  RxString selectedMonth = ''.obs;
  RxString selectedDate = ''.obs;

  /// ------------------ Errors ------------------
  var budgetDescriptionError = ''.obs;
  var currentSavingError = ''.obs;
  var targetAmountError = ''.obs;
  var targetDateError = ''.obs;

  /// ------------------ Controllers ------------------
  final descriptionController = TextEditingController();
  final currentSavingController = TextEditingController();
  final targetAmountController = TextEditingController();
  final dateController = TextEditingController();

  /// ------------------ Lifecycle ------------------
  @override
  void onInit() {
    super.onInit();
    getAllBudgetAndGoals();
    getBudgetOverView();
    // _updateTargetDateByMonth(1);
  }

  /// ------------------ Month Selection ------------------
  void selectDocumentType(String type) {
    selectedMonth.value = type;

    switch (type) {
      case 'one':
        _updateTargetDateByMonth(1);
        break;
      case 'two':
        _updateTargetDateByMonth(2);
        break;
      case 'three':
        _updateTargetDateByMonth(3);
        break;
      case 'four':
        _updateTargetDateByMonth(4);
        break;
    }
  }

  /// ------------------ Auto Date Calculation ------------------
  void _updateTargetDateByMonth(int months) {
    final DateTime today = DateTime.now();

    final DateTime targetDate = DateTime(
      today.year,
      today.month + months,
      today.day,
    );

    final formatted =
        "${targetDate.day.toString().padLeft(2, '0')}/"
        "${targetDate.month.toString().padLeft(2, '0')}/"
        "${targetDate.year}";

    selectedDate.value = formatted;
    dateController.text = formatted;
    targetDateError.value = "";
  }

  String _formatDateForApi(String uiDate) {
    // uiDate = DD/MM/YYYY
    final parts = uiDate.split('/');

    if (parts.length != 3) return "";

    final day = parts[0].padLeft(2, '0');
    final month = parts[1].padLeft(2, '0');
    final year = parts[2];

    return "$year-$month-$day"; // YYYY-MM-DD
  }



  /// ------------------ Manual Date Picker ------------------
  Future<void> pickStartDate(BuildContext context) async {
    final DateTime today = DateTime.now();

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: today,
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      final formatted =
          "${pickedDate.day.toString().padLeft(2, '0')}/"
          "${pickedDate.month.toString().padLeft(2, '0')}/"
          "${pickedDate.year}";

      selectedDate.value = formatted;
      dateController.text = formatted;
      targetDateError.value = "";
    }
  }


  bool validateForm() {
    bool isValid = true;

    if (descriptionController.text.trim().isEmpty) {
      budgetDescriptionError.value = "Goal description is required";
      isValid = false;
    } else {
      budgetDescriptionError.value = "";
    }

    if (currentSavingController.text.trim().isEmpty) {
      currentSavingError.value = "Current saving is required";
      isValid = false;
    } else {
      currentSavingError.value = "";
    }

    if (targetAmountController.text.trim().isEmpty) {
      targetAmountError.value = "Target amount is required";
      isValid = false;
    } else {
      targetAmountError.value = "";
    }

    if (dateController.text.trim().isEmpty) {
      targetDateError.value = "Target date is required";
      isValid = false;
    } else {
      targetDateError.value = "";
    }

    return isValid;
  }


  /// ------------------ Create Goal ------------------

  Future<bool> createGoal({
    required String goal,
    required String saving,
    required String target,
    required String targetDate,
  }) async {
    if (isLoading.value) return false;

    isLoading.value = true;

    try {
      final data = {
        "goal": goal,
        "savings": saving,
        "target": target,
        "target_date": _formatDateForApi(targetDate)
      };

      final ApiResponse apiResponse =
      await budgetRepo.addBudgetGoalData(data);

      if (apiResponse.response == null) {
        _showToast('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        _showToast('Success', responseData["message"] ?? "Budget goal created successfully",
        );
        reset();
        getAllBudgetAndGoals();
        getBudgetOverView();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        _showToast('Error', displayMessage);
        return false;
      }
    } catch (e) {
      _showToast(
        'Error',
        'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }



  // Budget

  final isAllBudgetLoading = false.obs;
  final allBudgetList = <Budget>[].obs;
  Future<void> getAllBudgetAndGoals() async {
    isAllBudgetLoading.value = true;

    try {
      final apiResponse = await budgetRepo.getAllBudgetInfo();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        final res = apiResponse.response!.data;

        final model = BudgetResponseModel.fromJson(res);

        final budgets = model.data?.budget ?? [];

        allBudgetList.assignAll(budgets);

      } else {

         log('=================== Failed to load budget data');

        // _showToast('Error', 'Failed to load budget data');
      }
    } catch (e, stackTrace) {
      log("getAllBudgetAndGoals error: $e\n$stackTrace");
      _showToast('Error', 'Something went wrong');
    } finally {
      isAllBudgetLoading.value = false;
    }
  }


  Future<bool> updateGoal({
    required int id,
    required String goal,
    required String saving,
    required String target,
    required String targetDate,
  }) async {
    if (isLoading.value) return false;

    isLoading.value = true;

    try {
      final data = {
        "goal": goal,
        "savings": saving,
        "target": target,
        "target_date": _formatDateForApi(targetDate)
      };

      final apiResponse = await budgetRepo.updateBudgetInfo(data, id: id);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        _showToast('Error', apiResponse.message ?? 'Server error');
        return false;
      }

      final res = apiResponse.response!.data;

      final bool success = res["success"] == true;
      final int code =
          res["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        _showToast("Success", res["message"] ?? "Budget updated");
        getAllBudgetAndGoals();
        getBudgetOverView();
        return true;
      } else {
        final msg = res["message"];
        final displayMessage =
        msg is List ? msg.join(", ") : msg.toString();

        _showToast("Error", displayMessage);
        return false;
      }
    } catch (e) {
      _showToast("Error", "Something went wrong");
      return false;
    } finally {
      isLoading.value = false;
    }
  }



  // budget overview
  final isBudgetOverviewLoading = false.obs;
  final Rxn<BudgetOverviewModel> budgetOverviewModel = Rxn<BudgetOverviewModel>();
  Future<void> getBudgetOverView() async {
    isBudgetOverviewLoading.value = true;
    try {
      final apiResponse = await budgetRepo.getBudgetOverviewInfo();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {

        final res = apiResponse.response!.data;
        final model = BudgetOverviewModel.fromJson(res);

        budgetOverviewModel.value = model;

      } else {
        // _showToast('Error', 'Failed to load budget overview');
        log("============== Failed to load budget overview");
      }
    } catch (e, stackTrace) {
      log("getBudgetOverview error: $e\n$stackTrace");
      _showToast('Error', 'Something went wrong');
    } finally {
      isBudgetOverviewLoading.value = false;
    }
  }




  //delete budget
  var isLoadingDeleteBudget = false.obs;

  Future<void> deleteBudgetGoal({
    required dynamic id,
  }) async {
    isLoadingDeleteBudget.value = true;

    try {
      ApiResponse apiResponse = await budgetRepo.deleteBudgetInfo(id: id);
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await getAllBudgetAndGoals();
        await getBudgetOverView();
        _showToast(
          'Success',
          apiResponse.response!.data['message'] ??
              'Budget deleted successfully',
        );
      }
    } catch (e) {
      _showToast(
        'Error',
        'Failed to delete budget',
      );

      debugPrint("Error: $e");
    } finally {
      isLoadingDeleteBudget.value = false;
    }
  }






  /// ------------------ Reset ------------------
  void reset() {
    descriptionController.clear();
    currentSavingController.clear();
    targetAmountController.clear();
    dateController.clear();
    selectedMonth.value = '';
  }


  /// ============== Token Expiration Handler ==============
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }
}




