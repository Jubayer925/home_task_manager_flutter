

import 'dart:developer';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/data/model/today_task_model.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/data/repository/family_flow_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/model/family_flow_category_model.dart';
import '../data/model/family_flow_task_model.dart';
import '../data/model/upcoming_task_model.dart';
import '../model/event_model.dart';

class FamilyFlowController extends GetxController{
  final DioClient dioClient;
  final FamilyFlowRepo familyFlowRepo;
  FamilyFlowController({required this.dioClient,required this.familyFlowRepo});

  @override
  void onInit()async{
    getAllCategoriesInfo();
    // TODO: implement onInit
    super.onInit();
  }

  final RxList<CalendarEvent> events = <CalendarEvent>[].obs;
  final Rx<DateTime> selectedDay = DateTime.now().obs;


  List<CalendarEvent> getEventsForDay(DateTime day) {
    return events.where((event) {
      return isSameDay(event.startTime, day) ||
          (event.startTime.isBefore(day) && event.endTime.isAfter(day));
    }).toList();
  }

  void addEvent(CalendarEvent event) {
    events.add(event);
  }




  //======================get family category list =============================
  var isCategoryLoading = false.obs;
  FamilyFlowCategoryModel? familyFlowCategoryModel;
  var categoryList = <CategoryListData>[].obs;
  Future<void> getAllCategoriesInfo() async {
    isCategoryLoading.value = true;
    try {
      ApiResponse apiResponse = await familyFlowRepo.getAllFamilyFlowCategories();
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'

        familyFlowCategoryModel =FamilyFlowCategoryModel.fromJson(apiResponse.response!.data);
        categoryList.clear();

        if (familyFlowCategoryModel?.data != null) {
          categoryList.addAll(familyFlowCategoryModel!.data!);
        }
      }
    } catch (e) {
      debugPrint("Failed to load room icons: $e");
    } finally {
      isCategoryLoading.value = false;
    }
  }









//==================== Add Room Info ===========================================
  var isAddTaskLoading = false.obs;
  Future<bool?> adFamilyFlowTaskInfo({
    required String type,
    required String title,
    required String date,
    required String startTime,
    required String endTime,
    required dynamic categoryId,
    required dynamic assignedId,
    required String colorCode,
    required int highPriority,
  }) async {
    isAddTaskLoading.value = true;

    try {
      final data = {
        "type": type,
        "title": title,
        "date": date,
        "start_time": startTime,
        "end_time": endTime,
        "category": categoryId,
        "assigned_by": assignedId,
        "color_code": colorCode,
        "hight_priority": highPriority
      };

      ApiResponse apiResponse = await familyFlowRepo.addTaskForFamilyFlowData(data);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }
      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        log("Error Response: ${apiResponse.message}");
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        await getAllFamilyFlowTaskInfo();
        await getAllTodayTaskInfo();
        await getAllUpcomingTaskInfo();
        return true;
      } else {
        final msg = responseData["message"];
        String displayMessage = "";
        if (msg is Map) {
          displayMessage = msg.values.map((e) => e is List ? e.join(", ") : e.toString()).join("\n");
        } else if (msg is List) {
          displayMessage = msg.join(", ");
        } else {
          displayMessage = msg.toString();
        }
        Fluttertoast.showToast(msg: displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      Fluttertoast.showToast(msg: 'Error in addNewRoomInfo: $e\n$stackTrace');
      log("Error in addNewRoomInfo: $e\n$stackTrace");
      return false;
    } finally {
      isAddTaskLoading.value = false;
    }
  }



  // family Flow get task
  var isFamilyFlowLoading = false.obs;
  FamilyFlowTaskModel? familyFlowTaskModel;
  var familyTaskList = <String, List<Datum>>{}.obs;

  Future<void> getAllFamilyFlowTaskInfo({dynamic date, dynamic categoryId, dynamic taskStatus}) async {
    isFamilyFlowLoading.value = true;
    try {
      ApiResponse apiResponse = await familyFlowRepo.getAllFamilyFlowTaskData(date, categoryId, taskStatus);
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'

        familyFlowTaskModel =FamilyFlowTaskModel.fromJson(apiResponse.response!.data);
        familyTaskList.clear();

        if (familyFlowTaskModel?.data != null) {
          familyTaskList.addAll(familyFlowTaskModel!.data);
        }
      }
    } catch (e) {
      debugPrint("Failed to family flow task: $e");
    } finally {
      isFamilyFlowLoading.value = false;
    }
  }


  // today task
  var isTodayTaskLoading = false.obs;
  TodayTaskModel? todayTaskModel;
  var todayTaskList = <TaskData>[].obs;
  Future<void>  getAllTodayTaskInfo() async {
    isTodayTaskLoading.value = true;
    try {
      ApiResponse apiResponse = await familyFlowRepo.getAllTodayTaskData();
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);
 
      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) { // check 'success'
 
        todayTaskModel =TodayTaskModel.fromJson(apiResponse.response!.data);
        todayTaskList.clear();
 
        if ( todayTaskModel?.data != null) {
          todayTaskList.addAll(todayTaskModel!.data!);
        }
      }
    } catch (e) {
      debugPrint("Failed to family flow task: $e");
    } finally {
      isTodayTaskLoading.value= false;
    }
  }


  // upcoming task
  var isUpComingTaskLoading = false.obs;

  UpcomingTaskModel? upcomingTaskModel;

  var upcomingTaskList = <DayData>[].obs;

  Future<void> getAllUpcomingTaskInfo() async {
    isUpComingTaskLoading.value = true;

    try {
      ApiResponse apiResponse =
      await familyFlowRepo.getUpComingTaskData();

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {

        upcomingTaskModel = UpcomingTaskModel.fromJson(apiResponse.response!.data);

        upcomingTaskList.clear();

        final months = upcomingTaskModel?.data?.months;

        if (months != null) {
          months.forEach((monthName, daysList) {
            debugPrint("Month: $monthName"); // optional debug
            upcomingTaskList.addAll(daysList);
          });
        }
      }

    } catch (e) {
      debugPrint("Failed to load upcoming tasks: $e");
    } finally {
      isUpComingTaskLoading.value = false;
    }
  }





  //========================== Token Expiration Handler ========================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }



  //==================== Update Task Info ===========================================
  var isUpdateTaskLoading = false.obs;
  Future<bool?> updateFamilyFlowTaskInfo({
    required int id,
    required String type,
    required String title,
    required String date,
    required String startTime,
    required String endTime,
    required dynamic categoryId,
    required dynamic assignedId,
    required String colorCode,
    required int highPriority,
    required String status,
  }) async {
    isUpdateTaskLoading.value = true;
    try {
      final data = {
        "type": type,
        "title": title,
        "date": date,
        "start_time": startTime,
        "end_time": endTime,
        "category": categoryId,
        "assigned_by": assignedId,
        "color_code": colorCode,
        "hight_priority": highPriority,
        "status": status,
      };

      ApiResponse apiResponse = await familyFlowRepo.updateFamilyFlowTask(id, data);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }
      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        log("Error Response: ${apiResponse.message}");
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        await getAllFamilyFlowTaskInfo();
        await getAllTodayTaskInfo();
        await getAllUpcomingTaskInfo();
        return true;
      } else {
        final msg = responseData["message"];
        String displayMessage = "";
        if (msg is Map) {
          displayMessage = msg.values.map((e) => e is List ? e.join(", ") : e.toString()).join("\n");
        } else if (msg is List) {
          displayMessage = msg.join(", ");
        } else {
          displayMessage = msg.toString();
        }
        Fluttertoast.showToast(msg: displayMessage);
        log("Error updating task: $displayMessage");
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in updateFamilyFlowTaskInfo: $e\n$stackTrace");
    } finally {
      isUpdateTaskLoading.value = false;
    }
    return false;
  }

  //==================== Delete Task Info ===========================================
  var isDeleteTaskLoading = false.obs;
  Future<bool> deleteFamilyFlowTask(dynamic id) async {
    isDeleteTaskLoading.value = true;
    try {
      ApiResponse apiResponse = await familyFlowRepo.deleteFamilyFlowTask(id);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await getAllFamilyFlowTaskInfo();
        await getAllTodayTaskInfo();
        await getAllUpcomingTaskInfo();
        return true;
      } else {
        log("Error deleting task: ${apiResponse.message}");
      }
    } catch (e) {
      debugPrint("Failed to delete task: $e");
    } finally {
      isDeleteTaskLoading.value = false;
    }
    return false;
  }

  //==================== Complete/Toggle Task Info ===========================================
  var isToggleTaskLoading = false.obs;
  Future<bool> completeFamilyFlowTask(dynamic id) async {
    isToggleTaskLoading.value = true;
    try {
      ApiResponse apiResponse = await familyFlowRepo.toggleFamilyFlowTaskStatus(id);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await getAllFamilyFlowTaskInfo();
        await getAllTodayTaskInfo();
        await getAllUpcomingTaskInfo();
        return true;
      } else {
        log("Error toggling task status: ${apiResponse.message}");
      }
    } catch (e) {
      debugPrint("Failed to toggle task status: $e");
    } finally {
      isToggleTaskLoading.value = false;
    }
    return false;
  }

}