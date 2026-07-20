import 'dart:convert';
import 'dart:developer';

import 'package:alexavierhar_flutter/common/widgets/custom_snackber.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/model/home_scope_allproject_model.dart' hide Task, Material;
import 'package:alexavierhar_flutter/features/home_scope/data/model/key_task_model.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/model/milestone_model.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/repository/home_scope_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' hide Material;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/model/home_scope_project_details_model.dart';
import '../data/model/materials_model.dart';
import 'add_new_budget_controller.dart';


class HomeScopeCreateNewController extends GetxController {

  final DioClient dioClient;
  final HomeScopeRepo homeScopeRepo;
  HomeScopeCreateNewController({required this.dioClient,required this.homeScopeRepo});


  RxString selectedDocumentType = 'Key Task'.obs;
  RxString checkType = 'no'.obs;
  RxString materialsCheckType = 'no'.obs;
  RxString selectedDate = ''.obs;
  RxString selectedEndDate = ''.obs;

  var projectNameError = ''.obs;
  var budgetError = ''.obs;
  var milestoneDescriptionError = ''.obs;
  var startTimeError = "".obs;
  var endTimeError = "".obs;


  @override
  void onInit() {
    getAllProjectInfo();
    super.onInit();
  }


  void selectDocumentType(String type) {
    selectedDocumentType.value = type;
  }

  void checkdType(String type) {
    checkType.value = type;
  }

  void materialType(String type) {
    materialsCheckType.value = type;
  }



  /// ==========================================================================
  ///   Create a new project , add mile stone
  /// ==========================================================================

  // create new controller
  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController startCreateDateController = TextEditingController();
  final TextEditingController endCreateDateController = TextEditingController();
  RxList<MileStoneUIModel> milesStones = <MileStoneUIModel>[].obs;
  RxInt editingMilestoneIndex = (-1).obs;


  Future<void> pickStartDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      String formatted = "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";

      selectedDate.value = formatted;
      startCreateDateController.text = formatted;
      startTimeError.value = "";
    }
  }

  Future<void> pickEndDate(BuildContext context) async {
    DateTime? pickedEndDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedEndDate != null) {
      String formatted = "${pickedEndDate.year}-${pickedEndDate.month.toString().padLeft(2, '0')}-${pickedEndDate.day.toString().padLeft(2, '0')}";

      selectedEndDate.value = formatted;
      endCreateDateController.text = formatted;
      endTimeError.value = "";
    }
  }



  // ================ Mile stone for edit ======================================
  void addMilestone() {
    bool isValid = true;

    // Validate description
    if (descriptionController.text.trim().isEmpty) {
      milestoneDescriptionError.value = "Milestone title is required";
      isValid = false;
    } else {
      milestoneDescriptionError.value = "";
    }

    // Validate start date
    if (startCreateDateController.text.trim().isEmpty) {
      startTimeError.value = "Time is required";
      isValid = false;
    } else {
      startTimeError.value = "";
    }



    // Check if validation failed
    if (!isValid) return;


    try {
      // Parse dates
      DateTime startDate = DateTime.parse(startCreateDateController.text);



      // Add milestone
      milesStones.add(
        MileStoneUIModel(
          id: milesStones.length + 1,
          milestoneDescription: descriptionController.text,
          startDate: startDate,
          // endDate: endDate,
        ),
      );

      // Reset
      descriptionController.clear();
      selectedDate.value = "";
      selectedEndDate.value = "";
      startCreateDateController.clear();
      // endCreateDateController.clear();

      Get.snackbar(
        "Success",
        "Milestone added successfully",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withValues(alpha: 0.8),
        colorText: Colors.white,
        margin: EdgeInsets.all(12),
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Invalid date format",
        backgroundColor: Colors.red.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.all(12),
      );
    }
  }

  void setMilestoneForEdit(int index) {
    final item = milesStones[index];

    descriptionController.text = item.milestoneDescription;

    startCreateDateController.text =
        _formatDate(item.startDate);

    editingMilestoneIndex.value = index;
  }

  void updateMilestone() {
    if (editingMilestoneIndex.value == -1) return;

    milesStones[editingMilestoneIndex.value] =
        MileStoneUIModel(
          id: milesStones[editingMilestoneIndex.value].id,
          milestoneDescription:
          descriptionController.text.trim(),
          startDate: DateTime.parse(
            startCreateDateController.text.trim(),
          ),
        );

    milesStones.refresh();

    descriptionController.clear();
    startCreateDateController.clear();

    editingMilestoneIndex.value = -1;

    Get.snackbar(
      "Success",
      "Milestone updated successfully",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  // ================ Mile stone for end  ======================================



  void removeMilestone(int index){
    milesStones.removeAt(index);
  }

  void removeAllMilestone(){
    milesStones.clear();

  }

  bool validateFields() {
    bool isValid = true;

    if (projectNameController.text.trim().isEmpty) {
      projectNameError.value = "Project Name is required";
      isValid = false;
    } else {
      projectNameError.value = "";
    }

    if (budgetController.text.trim().isEmpty) {
      budgetError.value = "Budget is required";
      isValid = false;
    } else {
      budgetError.value = "";
    }

    // Check if exactly ONE milestone exists (as per API requirement)
    if (milesStones.isEmpty) {
      Get.snackbar(
        "Milestone Required",
        "Please add one milestone",
        backgroundColor: Colors.red.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }

    // if (milesStones.length > 1) {
    //   Get.snackbar(
    //     "Too Many Milestones",
    //     "Only one milestone is allowed. Please remove extra milestones.",
    //     backgroundColor: Colors.red.withOpacity(0.8),
    //     colorText: Colors.white,
    //     snackPosition: SnackPosition.BOTTOM,
    //   );
    //   return false;
    // }

    return isValid;
  }



  /// ============================================================================
  //--------------------------Key task--------------------
  /// ============================================================================

  final TextEditingController taskTitleController = TextEditingController();
  final TextEditingController taskDescriptionController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  final TextEditingController costController = TextEditingController();

  var taskTitleError = ''.obs;
  var taskDescriptionError = ''.obs;
  var taskStartDateError = ''.obs;
  var taskEndTimeError = "".obs;
  var taskCostError = "".obs;
  RxList<KeyTaskModel> keyTaskList = <KeyTaskModel>[].obs;
  RxInt editingTaskIndex = (-1).obs;

  void addTask() {
    bool isTaskValid = true;

    // title
    if (taskTitleController.text.trim().isEmpty) {
      taskTitleError.value = "Task title is required";
      isTaskValid = false;
    } else {
      taskTitleError.value = "";
    }

    // description
    if (taskDescriptionController.text.trim().isEmpty) {
      taskDescriptionError.value = "Description is required";
      isTaskValid = false;
    } else {
      taskDescriptionError.value = "";
    }

    // Start Date
    if (startDateController.text.trim().isEmpty) {
      taskStartDateError.value = "Start time is required";
      isTaskValid = false;
    } else {
      taskStartDateError.value = "";
    }

    // End Date
    if (endDateController.text.trim().isEmpty) {
      taskEndTimeError.value = "End time is required";
      isTaskValid = false;
    } else {
      taskEndTimeError.value = "";
    }

    // Cost validation
    if (checkType.value == "yes") {
      if (costController.text.trim().isEmpty) {
        taskCostError.value = "Cost is required";
        isTaskValid = false;
      } else {
        taskCostError.value = "";
      }
    } else {
      taskCostError.value = "";
    }

    if (!isTaskValid) return;

    // --- CREATE TASK MODEL ---
    KeyTaskModel newTask = KeyTaskModel(
      id: keyTaskList.length + 1,
      taskTitle: taskTitleController.text.trim(),
      description: taskDescriptionController.text.trim(),
      type: "Key Task",
      // type: selectedDocumentType.value,
      startDate: DateTime.parse(startDateController.text.trim()),
      endDate: DateTime.parse(endDateController.text.trim()),
      cost: checkType.value == "yes"
          ? double.tryParse(costController.text.trim().replaceAll(",", "")) ?? 0.0
          : 0.0,
    );

    keyTaskList.add(newTask);

    taskTitleController.clear();
    taskDescriptionController.clear();
    costController.clear();
    startDateController.clear();
    endDateController.clear();

    selectedDocumentType.value = "";
    checkType.value = "no";

    update();
  }

  void setTaskForEdit(int index) {
    final task = keyTaskList[index];

    taskTitleController.text = task.taskTitle;
    taskDescriptionController.text = task.description;

    startDateController.text =
        _formatDate(task.startDate);

    endDateController.text =
        _formatDate(task.endDate);

    costController.text =
        task.cost?.toString() ?? "";

    checkType.value =
    (task.cost ?? 0) > 0 ? "yes" : "no";

    editingTaskIndex.value = index;
  }

  void updateTask() {
    if (editingTaskIndex.value == -1) return;

    keyTaskList[editingTaskIndex.value] =
        KeyTaskModel(
          id: keyTaskList[editingTaskIndex.value].id,
          taskTitle: taskTitleController.text.trim(),
          description:
          taskDescriptionController.text.trim(),
          type: "Key Task",
          startDate:
          DateTime.parse(startDateController.text),
          endDate:
          DateTime.parse(endDateController.text),
          cost: checkType.value == "yes"
              ? double.tryParse(
              costController.text
                  .replaceAll(",", ""))
              ?? 0
              : 0,
        );

    keyTaskList.refresh();

    taskTitleController.clear();
    taskDescriptionController.clear();
    startDateController.clear();
    endDateController.clear();
    costController.clear();

    checkType.value = "no";

    editingTaskIndex.value = -1;

    update();
  }




  void removeTaskByIndex(int index){
    keyTaskList.removeAt(index);
    update();
  }

  void clearTask(){
    keyTaskList.clear();
  }

  double get totalTaskCost {
    double total = 0.0;
    for (var task in keyTaskList) {
      total += (task.cost ?? 0.0);
    }
    return total;
  }



  /// ============================================================================
   //--------------------------Materials--------------------
  /// ============================================================================

  final TextEditingController materialsNameController = TextEditingController();
  final TextEditingController materialsDescriptionController = TextEditingController();
  final TextEditingController materialsNCostController = TextEditingController();

  var materialsNameError = ''.obs;
  var materialDescriptionError = ''.obs;
  var materialsCostError = ''.obs;

  RxList<MaterialsModel> materialsList = <MaterialsModel>[].obs;
  RxInt editingMaterialIndex = (-1).obs;

  void addMaterials() {
    bool isMaterialValid = true;

    // Name
    if (materialsNameController.text.trim().isEmpty) {
      materialsNameError.value = "Material Name is required";
      isMaterialValid = false;
    } else {
      materialsNameError.value = "";
    }

    // description
    if (materialsDescriptionController.text.trim().isEmpty) {
      materialDescriptionError.value = "Description is required";
      isMaterialValid = false;
    } else {
      materialDescriptionError.value = "";
    }

    // Cost validation
    if (materialsCheckType.value == "yes") {
      if (materialsNCostController.text.trim().isEmpty) {
        materialsCostError.value = "Cost is required";
        isMaterialValid = false;
      } else {
        materialsCostError.value = "";
      }
    } else {
      materialsCostError.value = "";
    }

    if (!isMaterialValid) return;

    // --- CREATE MATERIAL MODEL ---
    MaterialsModel materials = MaterialsModel(
      id: materialsList.length + 1,
      materialsName: materialsNameController.text.trim(),
      materialsDescription: materialsDescriptionController.text.trim(),
      materialsCost: materialsCheckType.value == "yes"
          ? double.tryParse(materialsNCostController.text.trim().replaceAll(",", "")) ?? 0.0
          : 0.0,
    );

    materialsList.add(materials);
    log(" =============Home scope create project 01: Task is created successfully");

    // showCustomSnackbar2(
    //     message: 'Task is Created Successfully',
    //     title: 'Success'
    // );

    // CLEAR MATERIAL FIELDS (CORRECTED)
    materialsNameController.clear();
    materialsDescriptionController.clear();
    materialsNCostController.clear();

    // Reset materials selection state
    materialsCheckType.value = "no";

    update();
  }
  void setMaterialForEdit(int index) {
    final material = materialsList[index];

    materialsNameController.text =
        material.materialsName;

    materialsDescriptionController.text =
        material.materialsDescription;

    materialsNCostController.text =
        material.materialsCost.toString();

    materialsCheckType.value =
    (material.materialsCost ?? 0) > 0
        ? "yes"
        : "no";

    editingMaterialIndex.value = index;
  }

  void updateMaterial() {
    if (editingMaterialIndex.value == -1) return;

    materialsList[editingMaterialIndex.value] =
        MaterialsModel(
          id: materialsList[editingMaterialIndex.value].id,
          materialsName:
          materialsNameController.text.trim(),
          materialsDescription:
          materialsDescriptionController.text.trim(),
          materialsCost:
          materialsCheckType.value == "yes"
              ? double.tryParse(
              materialsNCostController.text
                  .replaceAll(",", ""))
              ?? 0
              : 0,
        );

    materialsList.refresh();

    materialsNameController.clear();
    materialsDescriptionController.clear();
    materialsNCostController.clear();

    materialsCheckType.value = "no";

    editingMaterialIndex.value = -1;

    update();
  }





  void removeMaterialByIndex(int index){
    materialsList.removeAt(index);
    update();
  }


  void clearMaterial(){
    materialsList.clear();
  }

  double get totalMaterialCost {
    double total = 0.0;
    for (var task in  materialsList) {
      total += (task.materialsCost ?? 0.0);
    }
    return total;
  }






  ///============================= api call for generate plan ===================
  var isLoadingProjectPlan = false.obs;
  Future<bool?> addProjectPlanInfo() async {
    if (!validateFields()) {
      return false;
    }

    isLoadingProjectPlan.value = true;

    try {
      // --- Prepare materials list ---
      List<Map<String, dynamic>> materialsData = materialsList.map((material) {
        return {
          "material_name": material.materialsName,
          "description": material.materialsDescription,
          "cost": material.materialsCost ?? 0.0,
        };
      }).toList();

      // --- Prepare tasks list ---
      List<Map<String, dynamic>> tasksData = keyTaskList.map((task) {
        return {
          "task_name": task.taskTitle,
          "description": task.description,
          "start_date": _formatDate(task.startDate),
          "end_date": _formatDate(task.endDate),
          "cost": task.cost ?? 0.0,
        };
      }).toList();

      // --- Prepare milestone data ---
      List<Map<String, dynamic>> milestoneData =
      milesStones.map((m) {
        return {
          "description": m.milestoneDescription,
          "date": _formatDate(m.startDate),
        };
      }).toList();




      // --- Compute total costs ---
      double totalTaskCost = keyTaskList.fold(0.0, (sum, t) => sum + (t.cost ?? 0.0));
      double totalMaterialCost = materialsList.fold(0.0, (sum, m) => sum + (m.materialsCost ?? 0.0));
      double totalCost = totalTaskCost + totalMaterialCost;
      double budget = double.tryParse(budgetController.text.replaceAll(",", "").trim()) ?? 0.0;


      // --- Prepare final request data ---
      final data = {
        "home_name": projectNameController.text.trim(),
        "budget": budget,
        "milestone": milestoneData,
        "materials": materialsData,
        "tasks": tasksData,
      };

      // --- Debug prints ---
      if (kDebugMode) {
        print("========== ADD PROJECT PLAN DATA ==========");
        print("Project Name: ${projectNameController.text.trim()}");
        print("Budget: $budget");
        print("Total Task Cost: $totalTaskCost");
        print("Total Material Cost: $totalMaterialCost");
        print("Combined Cost: $totalCost");
        print("Milestone Data: $milestoneData");
        print("Tasks Data: ${const JsonEncoder.withIndent('  ').convert(tasksData)}");
        print("Materials Data: ${const JsonEncoder.withIndent('  ').convert(materialsData)}");
        print("===========================================");
      }

      // --- API Call ---
      ApiResponse apiResponse = await homeScopeRepo.addProjectPlanData(data);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        log("Error Response: ${apiResponse.message}");
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 201) {
        await refreshAllProjectList();
        clearAllData();
        Get.find<AddNewBudgetController>().getBudgetOverView();

        Get.snackbar(
          'Success',
          responseData["message"] ?? "Project plan created successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        return true;
      } else {
        // Use apiResponse.message first (already extracted by ApiErrorHandler for 422/4xx errors)
        // fallback to responseData["message"] for other cases
        final msg = apiResponse.message?.isNotEmpty == true
            ? apiResponse.message!
            : (responseData["message"] is List
                ? (responseData["message"] as List).join(", ")
                : responseData["message"]?.toString() ?? 'Something went wrong');
        Fluttertoast.showToast(
          msg: msg,
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.redAccent,
          textColor: Colors.white,
          fontSize: 14.0,
        );
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addProjectPlanInfo: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingProjectPlan.value = false;
    }
  }


  String _formatDate(DateTime? date) {
    if (date == null) return "";
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  // Add this method to clear all form data
  void clearAllData() {
    // Clear project data
    projectNameController.clear();
    budgetController.clear();
    descriptionController.clear();
    milesStones.clear();
    endDateController.clear();
    startDateController.clear();


    // selectedDate.value = "";
    // selectedEndDate.value = "";

    // Clear task data
    taskTitleController.clear();
    taskDescriptionController.clear();
    startDateController.clear();
    endDateController.clear();
    costController.clear();
    keyTaskList.clear();

    // Clear materials data
    materialsNameController.clear();
    materialsDescriptionController.clear();
    materialsNCostController.clear();
    materialsList.clear();

    // Reset selection states
    selectedDocumentType.value = 'Key Task';
    checkType.value = 'no';
    materialsCheckType.value = 'no';

    // Clear error states
    projectNameError.value = '';
    budgetError.value = '';
    milestoneDescriptionError.value = '';
    startTimeError.value = '';
    endTimeError.value = '';
    taskTitleError.value = '';
    taskDescriptionError.value = '';
    taskStartDateError.value = '';
    taskEndTimeError.value = '';
    taskCostError.value = '';
    materialsNameError.value = '';
    materialDescriptionError.value = '';
    materialsCostError.value = '';
  }





  ///============================= get All Project  ===========================

  var isLoadingAllProject = false.obs;
  HomeScopeAllProjectModel? homeScopeAllProjectModel;
  var allProjectList = <AllProjectData>[].obs;
  Future<void> getAllProjectInfo({bool showLoading = true}) async {
    if (showLoading) isLoadingAllProject.value = true;
    try {
      ApiResponse apiResponse = await homeScopeRepo.getHomeScopeAllProject();
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 && apiResponse.response!.data['success'] == true) { // check 'success'

        homeScopeAllProjectModel = HomeScopeAllProjectModel.fromJson(apiResponse.response!.data);
        allProjectList.clear();

        if (homeScopeAllProjectModel?.data != null) {
          allProjectList.addAll(homeScopeAllProjectModel!.data!);
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load room icons');
      debugPrint("Error: $e");
    } finally {
      if (showLoading) isLoadingAllProject.value = false;
    }
  }



  // delete project info
  var isLoadingDeleteAllProject = false.obs;
  Future<void> deleteHomeScopeInfoIdWise({required dynamic id}) async {
    isLoadingDeleteAllProject.value = true;
    try {
      ApiResponse apiResponse = await homeScopeRepo.deleteHomeScopeAllProject(id: id);
      debugPrint("===================== ${apiResponse.response}");
      handleTokenExpiration(apiResponse);
      if (apiResponse.response!.statusCode == 200 && apiResponse.response!.data['success'] == true) { // check 'success'
        refreshAllProjectList();
        Get.find<AddNewBudgetController>().getBudgetOverView();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load room icons');
      debugPrint("Error: $e");
    } finally {
      isLoadingDeleteAllProject.value = false;
    }
  }




  Future<void> refreshAllProjectList({bool showLoading = true}) async {
    await getAllProjectInfo(showLoading: showLoading);
  }


  ///============================= Update Project  ===========================

  var isLoadingEditProject = false.obs;

  Future<bool?> updateProjectData({
    required int projectId,
    required String title,
    required int budget,
    required List<MileStoneUIModel> milestones,
    required List<KeyTaskModel> tasks,
    required List<MaterialsModel> materials,
  }) async {
    isLoadingEditProject.value = true;
    try {
      final milestoneData = milestones.map((m) => {
        "description": m.milestoneDescription,
        "date": _formatDate(m.startDate),
      }).toList();

      final tasksData = tasks.map((t) => {
        "task_name": t.taskTitle,
        "description": t.description,
        "start_date": _formatDate(t.startDate),
        "end_date": _formatDate(t.endDate),
        "cost": t.cost ?? 0.0,
      }).toList();

      final materialsData = materials.map((m) => {
        "material_name": m.materialsName,
        "description": m.materialsDescription,
        "cost": m.materialsCost ?? 0.0,
      }).toList();

      final data = {
        "home_name": title,
        "budget": budget,
        "milestone": milestoneData,
        "tasks": tasksData,
        "materials": materialsData,
      };

      ApiResponse apiResponse = await homeScopeRepo.updateHomeScopeProject(id: projectId, data: data);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && (code == 200 || code == 201)) {
        await refreshAllProjectList();
        await getAllProjectDetailsInfo(id: projectId);
        Get.find<AddNewBudgetController>().getBudgetOverView();
        Get.snackbar(
          'Success',
          responseData["message"] ?? "Project updated successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in updateProjectData: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingEditProject.value = false;
    }
  }




  ///============================= get All Project Details  ====================
  var isLoadingProjectDetails = false.obs;
  HomeScopeProjectDetailsModel? homeScopeProjectDetailsModel;
  var projectDetails = Rxn<ProjectData>();

  Future<void> getAllProjectDetailsInfo({required int id, bool showLoading = true}) async {
    if (showLoading) isLoadingProjectDetails.value = true;
    try {
      ApiResponse apiResponse = await homeScopeRepo.getHomeScopeDetailsProject(id);
      debugPrint("===================== Details: ${apiResponse.response}");
      handleTokenExpiration(apiResponse);

      if (apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {

        homeScopeProjectDetailsModel = HomeScopeProjectDetailsModel.fromJson(
          apiResponse.response!.data,
        );

        projectDetails.value = homeScopeProjectDetailsModel?.data;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load project details');
      debugPrint("Error: $e");
    } finally {
      if (showLoading) isLoadingProjectDetails.value = false;
    }
  }


  ///===========================================================================
  ///==========================================================================
  ///--------Home scope, all task , material, project Edit section -------------
  ///===========================================================================
  ///==========================================================================

  var isLoadingEditTask = false.obs;
  Future<bool?> editHomeScopeTaskData({
    required dynamic taskId,
    required dynamic homeId,
    required String taskName,
    required String taskDescription,
    required String startDate,
    required String endDate,
    required dynamic cost,
    required String status,

  }) async {
    isLoadingEditTask .value = true;
    try {
      final data = {
        "id": taskId,
        "home_id": homeId,
        "task_name": taskName,
        "description": taskDescription,
        "start_date": startDate,
        "end_date": endDate,
        "cost": cost,
        "status": status,
      };

      // ApiResponse apiResponse = await homeScopeRepo.taskUpdateInfo(data);
      ApiResponse apiResponse = await homeScopeRepo.taskUpdateInfo(data);



      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        await refreshAllProjectList();
        Get.find<AddNewBudgetController>().getBudgetOverView();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addDocument: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingEditTask.value = false;
    }
  }

  /// Add a brand-new task to an existing project
  var isLoadingAddTask = false.obs;
  Future<bool?> addHomeScopeTaskData({
    required int projectId,
    required String taskName,
    required String taskDescription,
    required String startDate,
    required String endDate,
    required dynamic cost,
  }) async {
    isLoadingAddTask.value = true;
    try {
      final data = {
        "home_id": projectId,
        "task_name": taskName,
        "description": taskDescription,
        "start_date": startDate,
        "end_date": endDate,
        "cost": cost,
        "status": "pending",
      };

      ApiResponse apiResponse = await homeScopeRepo.taskStoreInfo(data);

      if (kDebugMode) {
        print("Add Task Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && (code == 200 || code == 201)) {
        await getAllProjectDetailsInfo(id: projectId);
        Get.find<AddNewBudgetController>().getBudgetOverView();
        Get.snackbar(
          'Success',
          responseData["message"] ?? "Task added successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addHomeScopeTaskData: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingAddTask.value = false;
    }
  }



  void updateTaskLocally(Task updatedTask) {
    final project = projectDetails.value;
    if (project == null || project.tasks == null) return;

    final updatedTasks = project.tasks!.map((t) {
      return t.id == updatedTask.id ? updatedTask : t;
    }).toList();

    projectDetails.value = project.copyWith(
      tasks: updatedTasks,
    );
  }





  var isLoadingMaterialEdit = false.obs;
  Future<bool?> editMaterialData({
    required dynamic id,
    required String materialName,
    required String materialDescription,
    required dynamic cost,
    required String status,

  }) async {
    isLoadingMaterialEdit.value = true;
    try {
      final data = {
        "id": id,
        "material_name": materialName,
        "description": materialDescription,
        "cost": cost,
        "status": status,
      };

      ApiResponse apiResponse = await homeScopeRepo.materialUpdateInfo(data);

      if (kDebugMode) {
        print("API Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && code == 200) {
        // Get.snackbar('Success', responseData["message"] ?? "Document added successfully");
        await refreshAllProjectList();
        Get.find<AddNewBudgetController>().getBudgetOverView();
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addDocument: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingMaterialEdit.value = false;
    }
  }

  /// Add a brand-new material to an existing project
  var isLoadingAddMaterial = false.obs;
  Future<bool?> addHomeScopeMaterialData({
    required int projectId,
    required String materialName,
    required String materialDescription,
    required dynamic cost,
  }) async {
    isLoadingAddMaterial.value = true;
    try {
      final data = {
        "home_id": projectId,
        "material_name": materialName,
        "description": materialDescription,
        "cost": cost,
        "status": "pending",
      };

      ApiResponse apiResponse = await homeScopeRepo.materialStoreInfo(data);

      if (kDebugMode) {
        print("Add Material Response ::::::::::::::::::: ${apiResponse.response?.data}");
      }

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      final bool success = responseData["success"] == true;
      final int code = responseData["code"] ?? apiResponse.response!.statusCode ?? 0;

      if (success && (code == 200 || code == 201)) {
        await getAllProjectDetailsInfo(id: projectId);
        Get.find<AddNewBudgetController>().getBudgetOverView();
        Get.snackbar(
          'Success',
          responseData["message"] ?? "Material added successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      } else {
        final msg = responseData["message"];
        final displayMessage = msg is List ? msg.join(", ") : msg.toString();
        Get.snackbar('Error', displayMessage);
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addHomeScopeMaterialData: $e\n$stackTrace");
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isLoadingAddMaterial.value = false;
    }
  }



  void updateMaterialLocally(Material updatedMaterial) {
    final project = projectDetails.value;
    if (project == null || project.materials == null) return;

    final updatedMaterials = project.materials!.map((m) {
      return m.id == updatedMaterial.id ? updatedMaterial : m;
    }).toList();

    projectDetails.value = project.copyWith(
      materials: updatedMaterials,
    );
  }



  var isLoadingStatusToggle = false.obs;

  Future<void> toggleStatus({
    required int id,
    required String type, // 'task' or 'material'
  }) async {
    if (isLoadingStatusToggle.value) return;

    final project = projectDetails.value;
    if (project == null) return;

    isLoadingStatusToggle.value = true;

    if (type == 'task') {
      if (project.tasks == null) {
        isLoadingStatusToggle.value = false;
        return;
      }

      final index = project.tasks!.indexWhere((t) => t.id == id);
      if (index == -1) {
        isLoadingStatusToggle.value = false;
        return;
      }

      final oldItem = project.tasks![index];
      final newStatus =
      oldItem.status == 'completed' ? 'pending' : 'completed';

      final updatedItem = oldItem.copyWith(status: newStatus);

      // 🔥 optimistic update
      final updatedList = project.tasks!.toList();
      updatedList[index] = updatedItem;
      projectDetails.value = project.copyWith(tasks: updatedList);

      final res = await homeScopeRepo.homeScopeStatusInfo(
        id: id,
        type: type,
      );

      // ❌ rollback if failed
      if (res.response == null || res.response!.statusCode != 200) {
        updatedList[index] = oldItem;
        projectDetails.value = project.copyWith(tasks: updatedList);

        Get.snackbar(
          'Error',
          'Failed to update task status',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        // 🔥 success, fetch details quietly to update budget and other metrics
        if (project.id != null) {
          await getAllProjectDetailsInfo(id: project.id!, showLoading: false);
          await refreshAllProjectList(showLoading: false);
          Get.find<AddNewBudgetController>().getBudgetOverView();
        }
      }
    }

    else if (type == 'material') {
      if (project.materials == null) {
        isLoadingStatusToggle.value = false;
        return;
      }

      final index =
      project.materials!.indexWhere((m) => m.id == id);
      if (index == -1) {
        isLoadingStatusToggle.value = false;
        return;
      }

      final oldItem = project.materials![index];
      final newStatus =
      oldItem.status == 'delivered'
          ? 'pending'
          : 'delivered';
      // final newStatus =
      // oldItem.status == 'completed' ? 'pending' : 'completed';

      final updatedItem = oldItem.copyWith(status: newStatus);

      final updatedList = project.materials!.toList();
      updatedList[index] = updatedItem;
      projectDetails.value =
          project.copyWith(materials: updatedList);

      final res = await homeScopeRepo.homeScopeStatusInfo(
        id: id,
        type: type,
      );

      if (res.response == null || res.response!.statusCode != 200) {
        updatedList[index] = oldItem;
        projectDetails.value =
            project.copyWith(materials: updatedList);

        Get.snackbar(
          'Error',
          'Failed to update material status',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } else {
        // 🔥 success, fetch details quietly to update budget and other metrics
        if (project.id != null) {
          await getAllProjectDetailsInfo(id: project.id!, showLoading: false);
          await refreshAllProjectList(showLoading: false);
          Get.find<AddNewBudgetController>().getBudgetOverView();
        }
      }
    }

    isLoadingStatusToggle.value = false;
  }




  //========================== Token Expiration Handler ========================
  void handleTokenExpiration(ApiResponse apiResponse) {
    if (apiResponse.response?.statusCode == 401 &&
        apiResponse.response?.data['status'] == "Token is Expired") {
      Get.offAllNamed(AuthInfoScreen.routeName);
    }
  }

  var isLoadingDeleteTask = false.obs;
  Future<bool> deleteHomeScopeTask({required dynamic taskId, required int projectId}) async {
    isLoadingDeleteTask.value = true;
    try {
      ApiResponse apiResponse = await homeScopeRepo.deleteHomeScopeTask(id: taskId);
      handleTokenExpiration(apiResponse);
      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await getAllProjectDetailsInfo(id: projectId);
        Get.find<AddNewBudgetController>().getBudgetOverView();
        Get.snackbar(
          'Success',
          apiResponse.response!.data['message'] ?? 'Task deleted successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      } else {
        Get.snackbar(
          'Error',
          apiResponse.message ?? 'Failed to delete task',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Error deleting task: $e");
    } finally {
      isLoadingDeleteTask.value = false;
    }
    return false;
  }

  var isLoadingDeleteMaterial = false.obs;
  Future<bool> deleteHomeScopeMaterial({required dynamic materialId, required int projectId}) async {
    isLoadingDeleteMaterial.value = true;
    try {
      ApiResponse apiResponse = await homeScopeRepo.deleteHomeScopeMaterial(id: materialId);
      handleTokenExpiration(apiResponse);
      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200 &&
          apiResponse.response!.data['success'] == true) {
        await getAllProjectDetailsInfo(id: projectId);
        Get.find<AddNewBudgetController>().getBudgetOverView();
        Get.snackbar(
          'Success',
          apiResponse.response!.data['message'] ?? 'Material deleted successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      } else {
        Get.snackbar(
          'Error',
          apiResponse.message ?? 'Failed to delete material',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Error deleting material: $e");
    } finally {
      isLoadingDeleteMaterial.value = false;
    }
    return false;
  }

}



















