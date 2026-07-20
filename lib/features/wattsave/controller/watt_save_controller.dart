import 'dart:developer';

import 'package:alexavierhar_flutter/features/wattsave/data/model/wattsave_dashboard_model.dart';
import 'package:alexavierhar_flutter/features/wattsave/data/model/wattsave_energycard_model.dart';
import 'package:get/get.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/model/energy_forecast_model.dart';
import '../data/model/energy_usage_graph_response_model.dart';
import '../data/model/last_month_energy_target_model.dart';
import '../data/model/next_month_energy_target_model.dart';
import '../data/model/tips_response_model.dart';
import '../data/repository/watt_save_repo.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

class WattSaveController extends GetxController{
  final WattSaveRepo wattSaveRepo;
  final DioClient dioClient;

  WattSaveController({required this.wattSaveRepo,required this.dioClient});


 RxBool isSwitchedElectricity = true.obs;
 RxBool isSwitchedGas = false.obs;

  //ENERGY GRAPH VARIABLE
  var isLoadingGraphData = false.obs;
  Rxn<EnergyGraphResponseModel> energyGraphResponseModel = Rxn<EnergyGraphResponseModel>();

  //NEXT MONTH ENERGY GRAPH VARIABLE
  var isLoadingNextMonthGraphData = false.obs;
  Rxn<NextMonthEnergyTargetModel> nextMonthEnergyTargetModel = Rxn<NextMonthEnergyTargetModel>();

  //LAST MONTH ENERGY GRAPH VARIABLE
  var isLoadingLastMonthData = false.obs;
  Rxn<LastMonthEnergyTargetModel> lastMonthEnergyTargetModel = Rxn<LastMonthEnergyTargetModel>();

  //WATT SAVE DASHBOARD
  var isDashboardLoading = false.obs;
  Rxn<WattSaveDashboardModel> wattSaveDashBordModel = Rxn<WattSaveDashboardModel>();
  var usageScrollProgress = 50.0.obs;


  //ENERGY FORECAST CHAR DATA VARIABLE
  var isLoadingEnergyForeCastData = false.obs;
  Rxn<EnergyForcastModel> energyForecastModel = Rxn<EnergyForcastModel>();


  //TIPS VARIABLE 
  var isLoadingTipsData = false.obs;
  Rxn<TipsResponseModel> tipsResponseData = Rxn<TipsResponseModel>();
  var currentTipPage = 1.obs;
  var currentTipIndex = 0.obs;
  var accumulatedTips = <Datum>[].obs;

  // DISMISS TIPS VARIABLE 
  var isLoadingDismissTipsData = false.obs;


  // energy card
  var isLoadingEnergyCard = false.obs;
  Rxn<EnergyCardModel> energyCardModel = Rxn<EnergyCardModel>();




  @override
  void onInit() {
    super.onInit();
    getEnergyUsageGraph();
    getNextMonthEnergyTarget();
    getLastMonthEnergyTarget();
    getWattSaveDashboardInfo();
    getEnergyForecastTarget();
    _initTips();
    getEnergyCardInfo();
  }

  Future<void> _initTips() async {
    await getTipsData(isInitialLoad: true);
    await fetchNextTips();
  }


  Future<void> refreshAllData() async {
    await Future.wait([
      getWattSaveDashboardInfo(),
      getEnergyUsageGraph(),
      getNextMonthEnergyTarget(),
      getLastMonthEnergyTarget(),
      getEnergyForecastTarget(),
      _initTips(),
      getEnergyCardInfo(),
    ]);
  }




  void toggleElectricity(bool value) {
   isSwitchedElectricity.value = value;
 }

 void toggleGas(bool value) {
   isSwitchedGas.value = value;
 }



 // create watt save function
 var isLoading = false.obs;
  /// ================= CREATE WATT SAVE =================

  Future<bool> createWattSaveInfo({
    required List<Map<String, dynamic>> watt,
  }) async {
    isLoading.value = true;

    try {
      final ApiResponse apiResponse = await wattSaveRepo.addWattSaveData(watt);
      if (apiResponse.response == null) {
        Fluttertoast.showToast(
          msg: apiResponse.message ?? 'Server error',
        );
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = (apiResponse.response!.statusCode == 200 || apiResponse.response!.statusCode == 201) &&
              responseData["status"] == "success";

      if (success) {
        Fluttertoast.showToast(
          msg: responseData["message"] ?? "Reading saved successfully",
        );
        return true;
      } else {
        Fluttertoast.showToast(
          msg: responseData["message"] ?? "Something went wrong",
        );
        return false;
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Unexpected error occurred',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }






  Future<void> getWattSaveDashboardInfo() async {
    isDashboardLoading.value = true;
    try {
      ApiResponse apiResponse = await wattSaveRepo.getWattSaveDashBoard();

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        wattSaveDashBordModel.value = WattSaveDashboardModel.fromJson(apiResponse.response!.data);
      } else {

        log('=============== Issue : ${apiResponse.response?.data["message"]}');

        // Get.snackbar('Error',
        //   apiResponse.response?.data["message"] ?? "Failed to load dashboard data",

      }
    } catch (e, stackTrace) {
      log('getWattSaveDashboardInfo Error: $e\n$stackTrace');
    } finally {
      isDashboardLoading.value = false;
    }
  }



  // ================= ENERGY GRAPH ============================================
  Future<void> getEnergyUsageGraph() async {
    isLoadingGraphData.value = true;
    try {
      ApiResponse apiResponse = await wattSaveRepo.getEnergyUsageGraphData();

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 && apiResponse.response!.data["success"] == true) {
        energyGraphResponseModel.value = EnergyGraphResponseModel.fromJson(apiResponse.response!.data);
      } else {
        log('=============== Issue : ${ apiResponse.response?.data["message"] }');

        // Get.snackbar('Error',
        //   apiResponse.response?.data["message"] ?? "Failed to load graph data",
        // );
      }
    } catch (e, stackTrace) {
      log('getEnergyUsageGraph Error: $e\n$stackTrace');
    } finally {
      isLoadingGraphData.value = false;
    }
  }


  // ================= NEXT MONTH ENERGY TARGET ================================
  Future<void> getNextMonthEnergyTarget() async {
    isLoadingNextMonthGraphData.value = true;
    try {
      ApiResponse apiResponse =
      await wattSaveRepo.getNextMonthEnergyTargetData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        nextMonthEnergyTargetModel.value = NextMonthEnergyTargetModel.fromJson(apiResponse.response!.data);
      } else {

         log("================= Next month energy target: ${apiResponse.response?.data["message"]}");

        // Get.snackbar(
        //   'Error',
        //   apiResponse.response?.data["message"] ??
        //       "Failed to load target data",
        // );
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Next Month Energy Target Failed");
      // Get.snackbar('Error', 'Next Month Energy Target Failed');
    } finally {
      isLoadingNextMonthGraphData.value = false;
    }
  }


  // ================= LAST MONTH ENERGY TARGET ================================
  Future<void> getLastMonthEnergyTarget() async {
    isLoadingLastMonthData.value = true;
    try {
      ApiResponse apiResponse = await wattSaveRepo.getLastMonthEnergyTargetData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 && apiResponse.response!.data["data"] != null) {
        lastMonthEnergyTargetModel.value = LastMonthEnergyTargetModel.fromJson(apiResponse.response!.data);
      } else {
        // Get.snackbar('Error',
        //   apiResponse.response?.data["message"] ?? "Failed to load target data",
        // );
        log("===========last month energy target : ${apiResponse.response?.data["message"]}");


      }
    } catch (e) {
      log('Last month data is empty');
      // Get.snackbar('Error', 'Watt Save last month target error');
    } finally {
      isLoadingLastMonthData.value = false;
    }
  }







  //============== ENERGY FORECAST AND TARGET ==================================

  Future<void> getEnergyForecastTarget() async {
    isLoadingEnergyForeCastData.value = true;
    try {
      final ApiResponse apiResponse = await wattSaveRepo.getEnergyForeCastData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 ) {
        energyForecastModel.value = EnergyForcastModel.fromJson(apiResponse.response!.data);
      } else {
        // Get.snackbar('Error',
        //   apiResponse.response?.data["message"] ?? "Failed to load target data",
        // );

        log("=========get energy forecast target : ${ apiResponse.response?.data["message"]}");
      }
    } catch (e, stackTrace) {
      log('getEnergyForecastTarget Error: $e\n$stackTrace');
    } finally {
      isLoadingEnergyForeCastData.value = false;
    }
  }

  var isAllTipsShown = false.obs;

  Future<void> fetchNextTips() async {
    // Prevent simultaneous calls
    if (isLoadingTipsData.value) return;

    // If we are currently showing the "No more tips" message and user clicks refresh, restart cycle
    if (isAllTipsShown.value) {
      if (accumulatedTips.isEmpty) {
        isAllTipsShown.value = false;
        currentTipPage.value = 1;
        currentTipIndex.value = -1;
        await getTipsData(); // Fetches page 1
      } else {
        // We just showed the last batch of tips. Now show the "No more tips" message.
        accumulatedTips.clear();
        return;
      }
    }

    int count = 5;
    int added = 0;
    int pagesFetchedThisCall = 0;
    
    // Clear accumulated tips so we show a fresh batch of 5, rather than appending
    accumulatedTips.clear();

    while (added < count) {
      final tipsList = tipsResponseData.value?.data?.data ?? [];
      
      if (currentTipIndex.value + 1 < tipsList.length) {
        currentTipIndex.value++;
        final newTip = tipsList[currentTipIndex.value];
        // Ensure no duplicates
        if (!accumulatedTips.any((tip) => tip.id == newTip.id)) {
          accumulatedTips.add(newTip);
          added++;
        }
      } else {
        // Need to load more from next page
        int lastPage = tipsResponseData.value?.data?.lastPage ?? 1;
        
        if (currentTipPage.value < lastPage) {
          currentTipPage.value++;
          await getTipsData();
          pagesFetchedThisCall++;
          
          // If after fetching the page is still empty, stop
          final newTipsList = tipsResponseData.value?.data?.data ?? [];
          if (newTipsList.isEmpty) {
            isAllTipsShown.value = true;
            break;
          }
        } else {
          // Reached the end of the last page
          isAllTipsShown.value = true;
          break;
        }
      }
    }
  }


  //============== TIPS DATA ===================================================
  Future<void> getTipsData({bool isInitialLoad = false}) async {
    if (isInitialLoad) {
      currentTipPage.value = 1;
      accumulatedTips.clear();
      currentTipIndex.value = -1;
    }
    
    isLoadingTipsData.value = true;
    try {
      final ApiResponse apiResponse = await wattSaveRepo.getSimplesTipsData(page: currentTipPage.value);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 ) {
        final newTipsModel = TipsResponseModel.fromJson(apiResponse.response!.data);
        tipsResponseData.value = newTipsModel;
        
        // Reset index for the new page
        currentTipIndex.value = -1;
        
      } else {
        log("Failed to load target data");
      }
    } catch (e) {
      // Get.snackbar('Error', ' Data  tips is empty');
    } finally {
      isLoadingTipsData.value = false;
    }
  }


  //============== DISMISS TIPS DATA ===========================================
  Future<bool> disMissTipsDataInfo({required int id}) async {
    isLoadingDismissTipsData.value = true;

    try {
      final ApiResponse apiResponse =
      await wattSaveRepo.disMissSimplePostData(id: id);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        accumulatedTips.removeWhere((e) => e.id == id);
        tipsResponseData.value?.data?.data?.removeWhere((e) => e.id == id);
        tipsResponseData.refresh();
        return true;
      } else {
        Fluttertoast.showToast(
          msg: apiResponse.response?.data["message"] ?? "Dismiss failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        return false;
      }

    } catch (e) {
      Get.snackbar('Error', 'Dismiss error');
      return false;

    } finally {
      isLoadingDismissTipsData.value = false;
    }
  }




  //============== Energy Card DATA ============================================
  Future<void> getEnergyCardInfo() async {
    isLoadingEnergyCard.value = true;
    try {
      final ApiResponse apiResponse = await wattSaveRepo.getEnergyCardData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200 ) {
        energyCardModel.value = EnergyCardModel.fromJson(apiResponse.response!.data);
      } else {

         log("=============get energy card info : ${ apiResponse.response?.data["message"]} ");
        // Get.snackbar('Error', apiResponse.response?.data["message"] ?? "Failed to load energy usage",
        // );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Unexpected error occurred for energy usage dashboard",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      isLoadingEnergyCard.value = false;
    }
  }

  //============== UPDATE ENERGY GOAL ==========================================
  var isUpdatingGoal = false.obs;
  Future<bool> updateEnergyGoal({
    required String targetMonth,
    required double estimatedGoalKwh,
    required double userSetGoalKwh,
  }) async {
    isUpdatingGoal.value = true;
    try {
      final data = {
        "target_month": targetMonth,
        "custom_goal": userSetGoalKwh,
      };

      final ApiResponse apiResponse = await wattSaveRepo.updateEnergyGoal(data);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        final responseData = apiResponse.response!.data;
        Fluttertoast.showToast(
            msg: responseData["message"] ?? 'Energy goal updated successfully', 
            backgroundColor: Colors.green, 
            textColor: Colors.white
        );
        return true;
      } else {
        Fluttertoast.showToast(
            msg: apiResponse.response?.data["message"] ?? 'Failed to update goal', 
            backgroundColor: Colors.red, 
            textColor: Colors.white
        );
        return false;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Unexpected error occurred', backgroundColor: Colors.red, textColor: Colors.white);
      return false;
    } finally {
      isUpdatingGoal.value = false;
    }
  }

  //============== REVERT ENERGY GOAL ==========================================
  var isRevertingGoal = false.obs;
  Future<double?> revertEnergyGoal({
    required String targetMonth,
  }) async {
    isRevertingGoal.value = true;
    try {
      final data = {
        "target_month": targetMonth,
      };

      final ApiResponse apiResponse = await wattSaveRepo.revertEstimatedGoal(data);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        final responseData = apiResponse.response!.data;
        Fluttertoast.showToast(
            msg: responseData["message"] ?? 'Reverted to system estimation successfully!',
            backgroundColor: Colors.green,
            textColor: Colors.white
        );
        
        final dataMap = responseData["data"];
        if (dataMap != null && dataMap["estimated_goal_kwh"] != null) {
          return double.tryParse(dataMap["estimated_goal_kwh"].toString());
        }
        return 0.0;
      } else {
        Fluttertoast.showToast(
            msg: apiResponse.response?.data["message"] ?? 'Failed to revert goal',
            backgroundColor: Colors.red,
            textColor: Colors.white
        );
        return null;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Unexpected error occurred', backgroundColor: Colors.red, textColor: Colors.white);
      return null;
    } finally {
      isRevertingGoal.value = false;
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