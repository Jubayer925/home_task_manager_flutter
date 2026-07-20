import 'dart:developer';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/features/equity_insight/data/repository/equity_inside_repo.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/model/mortage_data_model.dart';
import '../data/model/preview_mortage_respons_model.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';

import '../data/model/property_response_model.dart';

class AddMortgageController extends GetxController {
  DioClient dioClient;
  EquityInsideRepo equityInsideRepo;

  AddMortgageController(
      {required this.dioClient, required this.equityInsideRepo});

  // Variable
  RxString selectedDocumentType = 'Fixed Rate'.obs;
  void selectDocumentType(String type) {
    selectedDocumentType.value = type;
  }

  // isLoading Mortgage
  var isLoadingMortgage = false.obs;

  var isLoadingData = false.obs;
  MortgageDataModel? mortgageDataModel;

  var isLoadingPreview = false.obs;
  PreviewMortageResponseModel? previewMortgageData;

  @override
  void onInit() {
    super.onInit();
    fetchMortgageData();
    fetchPropertySummary();
  }

  // fetch mortgage
  Future<void> fetchMortgageData() async {
    isLoadingData.value = true;
    try {
      ApiResponse apiResponse = await equityInsideRepo.getMortgageData();
      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        mortgageDataModel = MortgageDataModel.fromJson(apiResponse.response!.data);
        if (mortgageDataModel?.data != null) {
           final d = mortgageDataModel!.data!;
           if (d.startDate == null || d.startDate!.isEmpty) {
             d.startDate = await SharedPreferencesClass.getValue('local_mortgage_start_date');
           }
           if (d.loanAmount == null || d.loanAmount == 0) {
             d.loanAmount = double.tryParse(await SharedPreferencesClass.getValue('local_mortgage_loan_amount') ?? '');
           }
           if (d.fixedTerm == null || d.fixedTerm == 0) {
             d.fixedTerm = double.tryParse(await SharedPreferencesClass.getValue('local_mortgage_fixed_term') ?? '');
           }
           if (d.totalTerm == null || d.totalTerm == 0) {
             d.totalTerm = double.tryParse(await SharedPreferencesClass.getValue('local_mortgage_total_term') ?? '');
           }
           if (d.interestRate == null || d.interestRate == 0) {
             d.interestRate = double.tryParse(await SharedPreferencesClass.getValue('local_mortgage_interest_rate') ?? '');
           }
           if (d.postInterestRate == null || d.postInterestRate == 0) {
             d.postInterestRate = double.tryParse(await SharedPreferencesClass.getValue('local_mortgage_post_interest_rate') ?? '');
           }
        }
      } else {
        log('Failed to load mortgage data: ${apiResponse.message}');
      }
    } catch (e, stackTrace) {
      log("Error fetching mortgage data: $e\n$stackTrace");
    } finally {
      isLoadingData.value = false;
    }
  }

  // fetch preview mortgage
  Future<void> fetchPreviewMortgageData() async {
    isLoadingPreview.value = true;
    try {
      ApiResponse apiResponse = await equityInsideRepo.getPreviewMortgageData();
      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        previewMortgageData = PreviewMortageResponseModel.fromJson(apiResponse.response!.data);
      } else {
        log('Failed to load preview data: ${apiResponse.message}');
      }
    } catch (e, stackTrace) {
      log("Error fetching preview mortgage data: $e\n$stackTrace");
    } finally {
      isLoadingPreview.value = false;
    }
  }

  // add mortgage
  Future<bool?> addMortgage({
    required String startDate,
    required dynamic loanAmount,
    required dynamic fixedTerm,
    required dynamic totalTerm,
    required dynamic interestRate,
    required dynamic postInterestRate,
    required dynamic propertyValuation,
  }) async {
    isLoadingMortgage.value = true;
    try {
      final data = {
        "start_date": startDate,
        "loan_amount": loanAmount,
        "fixed_term": fixedTerm,
        "total_term": totalTerm,
        "interest_rate": interestRate,
        "post_interest_rate": postInterestRate,
        "property_valuation": propertyValuation,
      };

      ApiResponse apiResponse = await equityInsideRepo.addMortgage(data);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Fluttertoast.showToast(msg: apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true ||
          responseData["status"] == "success";
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success || code == 200 || code == 201) {
        await SharedPreferencesClass.setValue('local_mortgage_start_date', startDate.toString());
        await SharedPreferencesClass.setValue('local_mortgage_loan_amount', loanAmount.toString());
        await SharedPreferencesClass.setValue('local_mortgage_fixed_term', fixedTerm.toString());
        await SharedPreferencesClass.setValue('local_mortgage_total_term', totalTerm.toString());
        await SharedPreferencesClass.setValue('local_mortgage_interest_rate', interestRate.toString());
        await SharedPreferencesClass.setValue('local_mortgage_post_interest_rate', postInterestRate.toString());
        fetchMortgageData();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Fluttertoast.showToast(msg: displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addMortgage: $e\n$stackTrace");
      Fluttertoast.showToast(msg: 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingMortgage.value = false;
    }
  }

  // update mortgage
  Future<bool?> updateMortgage({
    required int id,
    required String startDate,
    required dynamic loanAmount,
    required dynamic fixedTerm,
    required dynamic totalTerm,
    required dynamic interestRate,
    required dynamic postInterestRate,
    required dynamic propertyValuation,
  }) async {
    isLoadingMortgage.value = true;
    try {
      final data = {
        "start_date": startDate,
        "loan_amount": loanAmount,
        "fixed_term": fixedTerm,
        "total_term": totalTerm,
        "interest_rate": interestRate,
        "post_interest_rate": postInterestRate,
        "property_valuation": propertyValuation,
      };

      ApiResponse apiResponse = await equityInsideRepo.updateMortgage(data, id);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Fluttertoast.showToast(msg: apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true ||
          responseData["status"] == "success";
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success || code == 200 || code == 201) {
        await SharedPreferencesClass.setValue('local_mortgage_start_date', startDate.toString());
        await SharedPreferencesClass.setValue('local_mortgage_loan_amount', loanAmount.toString());
        await SharedPreferencesClass.setValue('local_mortgage_fixed_term', fixedTerm.toString());
        await SharedPreferencesClass.setValue('local_mortgage_total_term', totalTerm.toString());
        await SharedPreferencesClass.setValue('local_mortgage_interest_rate', interestRate.toString());
        await SharedPreferencesClass.setValue('local_mortgage_post_interest_rate', postInterestRate.toString());
        fetchMortgageData();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Fluttertoast.showToast(msg: displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in updateMortgage: $e\n$stackTrace");
      Fluttertoast.showToast(msg: 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingMortgage.value = false;
    }
  }

  // add simulator
  var isSimulatorLoading = false.obs;
  var isMonthlySelected = false.obs;
  var isLumpSumSelected = false.obs;
  final TextEditingController monthlyAmountCntrl = TextEditingController();
  final TextEditingController lumpSumAmountCntrl = TextEditingController();
  final TextEditingController lumpSumDateCntrl = TextEditingController();

  void toggleOverpaymentType(String type) {
    if (type == 'monthly') {
      isMonthlySelected.value = !isMonthlySelected.value;
    } else if (type == 'lump_sum') {
      isLumpSumSelected.value = !isLumpSumSelected.value;
    }
  }

  void clearSimulatorFields() {
    monthlyAmountCntrl.clear();
    lumpSumAmountCntrl.clear();
    lumpSumDateCntrl.clear();
    isMonthlySelected.value = false;
    isLumpSumSelected.value = false;
  }

  Future<void> addSimulatorInfo() async {
    isSimulatorLoading.value = true;
    try {
      List<Map<String, dynamic>> payments = [];

      if (isMonthlySelected.value) {
        final amount = double.tryParse(monthlyAmountCntrl.text) ?? 0.0;
        if (amount > 0) {
          payments.add({
            "type": "monthly",
            "amount": amount,
          });
        }
      }

      if (isLumpSumSelected.value) {
        final amount = double.tryParse(lumpSumAmountCntrl.text) ?? 0.0;
        if (amount > 0) {
          payments.add({
            "type": "lump_sum",
            "amount": amount,
            "payment_date": lumpSumDateCntrl.text,
          });
        }
      }

      if (payments.isEmpty) {
        Fluttertoast.showToast(
            msg: "Please select and enter a valid amount for at least one overpayment type.",
            backgroundColor: Colors.red,
            textColor: Colors.white,
        );
        isSimulatorLoading.value = false;
        return;
      }

      final mortgageId = mortgageDataModel?.data?.mortgageId;
      log("=======================================>Mortgage ID: $mortgageId");
      print("=================================>Mortgage ID: $mortgageId");
      if (mortgageId == null) {
        Fluttertoast.showToast(msg: "Mortgage ID not found.", backgroundColor: Colors.red, textColor: Colors.white);
        isSimulatorLoading.value = false;
        return;
      }

      final Map<String, dynamic> data = {
        "mortgage_id": mortgageId,
        "payments": payments,
      };

      ApiResponse apiResponse = await equityInsideRepo.addSimulator(data);

      if (apiResponse.response != null && (apiResponse.response!.statusCode == 200 || apiResponse.response!.statusCode == 201)) {
        Get.back();
        Fluttertoast.showToast(msg: "Simulator added successfully", backgroundColor: Colors.green, textColor: Colors.white);
        fetchMortgageData();
      } else {
        Fluttertoast.showToast(
            msg: apiResponse.response?.data["message"] ?? apiResponse.message ?? "Failed to add simulator",
            backgroundColor: Colors.red,
            textColor: Colors.white
        );
      }
    } catch (e, stackTrace) {
      log("Error in addSimulatorInfo: $e\n$stackTrace");
      Fluttertoast.showToast(msg: 'An unexpected error occurred.', backgroundColor: Colors.red, textColor: Colors.white);
    } finally {
      isSimulatorLoading.value = false;
    }
  }


  var isLoadingPropertySummary = false.obs;
  PropertySummaryResponseModel? propertySummaryResponseModel;

  Future<void> fetchPropertySummary() async {
    isLoadingPropertySummary.value = true;

    try {
      ApiResponse apiResponse = await equityInsideRepo.getPropertySummary();

      // Handle token expiration
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        propertySummaryResponseModel = PropertySummaryResponseModel.fromJson(
          apiResponse.response!.data,
        );
      } else {
        Fluttertoast.showToast(
          msg: apiResponse.message ?? "Failed to load property summary",
        );
      }
    } catch (e, stackTrace) {
      log("Error fetching property summary: $e\n$stackTrace");

      Fluttertoast.showToast(
        msg: "Something went wrong. Please try again.",
      );
    } finally {
      isLoadingPropertySummary.value = false;
    }
  }



  /// ============== Token Expiration Handler ==============
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }
}
