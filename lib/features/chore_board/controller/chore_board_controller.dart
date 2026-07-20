import 'dart:convert';
import 'dart:developer';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/features/auth/data/model/room_name_response_model.dart';
import 'package:alexavierhar_flutter/features/chore_board/data/models/assign_person_model.dart';
import 'package:alexavierhar_flutter/features/chore_board/data/models/chores_response_model.dart';
import 'package:alexavierhar_flutter/features/chore_board/data/models/chores_task_view_model.dart';
import 'package:alexavierhar_flutter/features/chore_board/data/repository/chore_board_repo.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../core/base_response/api_response.dart';
import '../../auth/presentation/screens/auth_info_screen.dart';
import '../data/models/local_task_model.dart';
import '../data/models/room_icon_response_model.dart';

class ChoreBoardController extends GetxController {
  final DioClient dioClient;
  final ChoreBoardRepo choreRepo;

  ChoreBoardController({
    required this.dioClient,
    required this.choreRepo,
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

  @override
  void onInit() {
    getListOfRoomIconInfo();
    log("==========================================person info ====================");
    getAllPersonInfo();
    getAllChoresInfo();
    super.onInit();
  }

  //============================================================================
  // Room Color
  //============================================================================
  final roomColors = [
    const Color(0xFF45C6BC),
    const Color(0xFF3B82F6),
    const Color(0xFFF59E0B),
    const Color(0xFFEF4444),
    const Color(0xFF8B5CF6),
    const Color(0xFF10B981),
  ];

  Color getRoomColor(int index) {
    return roomColors[index % roomColors.length];
  }

  //============================================================================
  // Room Input
  //============================================================================
  final TextEditingController roomNameController = TextEditingController();
  final selectedRoomIndex = (-1).obs;
  final showRoomNameWarning = false.obs;
  final showRoomIconWarning = false.obs;

  //============================================================================
  // Room Icon (API)
  //============================================================================
  final isRoomIconLoading = false.obs;
  final roomDataList = <Chore>[].obs;

  Future<void> getListOfRoomIconInfo() async {
    isRoomIconLoading.value = true;
    try {
      final apiResponse = await choreRepo.getAllRoomIconData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200 &&
          apiResponse.response?.data['success'] == true) {
        final model =
            RoomIconResponseModel.fromJson(apiResponse.response!.data);
        roomDataList.assignAll(model.data?.chores ?? []);
      }
    } catch (e) {
      _showToast('Error', 'Failed to load room icons');
    } finally {
      isRoomIconLoading.value = false;
    }
  }

  //============================================================================
  // LOCAL Room List (NO API FETCH)
  //============================================================================
  final roomNameList = <RoomDataModel>[].obs;

  //============================================================================
  // Add Room (API + LOCAL ADD)
  //============================================================================
  final isRoomAdding = false.obs;
  Future<RoomDataModel> addNewRoomInfo({
    required int iconId,
    required String roomName,
  }) async {
    // no loading, no api

    final newRoom = RoomDataModel(
      id: DateTime.now().millisecondsSinceEpoch,
      choresIconId: iconId,
      roomName: roomName,
      status: "active",
    );

    roomNameList.add(newRoom);

    return newRoom;
  }

  //============================================================================
  // Delete Room (LOCAL ONLY)
  //============================================================================
  void deleteRoomLocal(int roomId) {
    roomNameList.removeWhere((room) => room.id == roomId);
  }

  //============================================================================
  // Selected Room (For Step 2)
  //============================================================================
  final selectedRoomId = 0.obs;

  String get selectedRoomName {
    final index = roomNameList.indexWhere(
      (r) => r.id == selectedRoomId.value,
    );
    return index == -1 ? "" : roomNameList[index].roomName ?? "";
  }

  //============================================================================
  // Add Task
  //============================================================================

  final taskList = <LocalTaskModel>[].obs;
  Future<void> addTaskLocal({
    required int roomId,
    required String taskName,
    required String frequency,
    // required String date,
    required String lastCleanedDate,
    required String assignedPersonId,
    required double score,
  }) async {
    final task = LocalTaskModel(
      id: DateTime.now().millisecondsSinceEpoch,
      roomId: roomId,
      taskName: taskName,
      frequency: frequency,
      // date: date,
      lastCleaned: lastCleanedDate,
      assignedTo: assignedPersonId,
      score: score,
    );

    taskList.add(task);
  }

  //============================================================================
  // Assign Person
  //============================================================================
  final isAssignPersonLoading = false.obs;
  final assignPersonList = <PersonData>[].obs;
  Future<void> getAllPersonInfo() async {
    isAssignPersonLoading.value = true;
    try {
      final apiResponse = await choreRepo.getAllAssignPersonData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200 &&
          apiResponse.response?.data['success'] == true) {
        final model = AssignPersonModel.fromJson(apiResponse.response!.data);
        assignPersonList.assignAll(model.data ?? []);
      }
    } catch (e) {
      _showToast('Error', 'Failed to load persons');
    } finally {
      isAssignPersonLoading.value = false;
    }
  }

  //============================================================================
  // Store chore boar
  //============================================================================

  final isChoreBoardStoreLoading = false.obs;

  Future<bool?> addChoreBoardStore({
    required dynamic choresIconId,
    required String roomName,
    required String description,
    required String status,
    required String activationDate,
    required String expirationDate,
  }) async {
    isChoreBoardStoreLoading.value = true;

    try {
      final tasks = taskList.map((task) {
        return {
          "task_name": task.taskName,
          "frequency": task.frequency.toLowerCase(),
          // "date": task.date,
          "last_cleaned": task.lastCleaned,
          "assigned_by": (task.assignedTo.toLowerCase() == "anyone" || task.assignedTo.isEmpty)
              ? "anyone"
              : int.tryParse(task.assignedTo),
          "score": task.score.toInt(),
          "impact": true,
          "status": "active",
        };
      }).toList();

      // ================= FINAL PAYLOAD =================
      final payload = {
        "chore_boards": [
          {
            "chores_icon_id": choresIconId,
            "room_name": roomName,
            "description": description,
            "status": status,
            "tasks": tasks,
          }
        ]
      };

      // ================= DEBUG PRINT =================
      log("========== FINAL CHORE BOARD PAYLOAD ==========");
      log(const JsonEncoder.withIndent('  ').convert(payload));

      ApiResponse apiResponse = await choreRepo.addChoreStoreData(payload);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response == null) {
        _showToast('Error', 'Server connection failed');
        return false;
      }

      final res = apiResponse.response!.data;

      if (res["success"] == true) {
        await refreshAllChorestList();
        return true;
      } else {
        _showToast('Error', res["message"].toString());
        return false;
      }
    } catch (e, stackTrace) {
      log("Error in addChoreBoardStore: $e\n$stackTrace");
      _showToast('Error', 'Something went wrong');
      return false;
    } finally {
      isChoreBoardStoreLoading.value = false;
    }
  }

  /// get all chores
  final isAllChoresLoading = false.obs;
  final allChoresList = <ChoreModel>[].obs;
  final overviewData = <String, dynamic>{}.obs;

  Future<void> getAllChoresInfo({bool silent = false}) async {
    if (!silent) isAllChoresLoading.value = true;
    try {
      final apiResponse = await choreRepo.getAllChoresData();
      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        final res = apiResponse.response!.data;

        //SAVE OVERVIEW FROM API
        overviewData.value = res['overview'] ?? {};

        final model = ChoresResponseModel.fromJson(res);
        final chores = model.chores ?? [];

        originalChoresList.assignAll(chores);
        allChoresList.assignAll(chores);
      } else {
        // _showToast('Error', 'Failed to load chores');
        log('===================Failed to load chores');
      }
    } catch (e, stackTrace) {
      log("getAllChoresInfo error: $e\n$stackTrace");
      _showToast('Error', 'Something went wrong');
    } finally {
      if (!silent) isAllChoresLoading.value = false;
    }
  }

  /// delete room data
  final isDeleteRoomDataLoading = false.obs;
  Future<void> deleteRoomDataInfo({required dynamic roomId}) async {
    isDeleteRoomDataLoading.value = true;
    try {
      final apiResponse = await choreRepo.deleteRoomData(id: roomId);
      handleTokenExpiration(apiResponse);
      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        if (apiResponse.response!.data['success'] == true) {
          await refreshAllChorestList();
        }
      } else {
        log('===================Failed to delete room');
      }
    } catch (e, stackTrace) {
      log("deleteRoomDataInfo error: $e\n$stackTrace");
      //_showToast('Error', 'Something went wrong');
    } finally {
      isDeleteRoomDataLoading.value = false;
    }
  }

  Future<void> refreshAllChorestList({bool silent = false}) async {
    await getAllChoresInfo(silent: silent);
  }

  Future<void> refreshAllTaskInfo({bool silent = false}) async {
    if (currentTaskRoomId.value != null) {
      await getAllTaskViewInfo(
        roomId: currentTaskRoomId.value!,
        silent: silent,
      );
    }
  }

  /// get all task
  final isAllChoresTaskLoading = false.obs;
  final taskData = TaskData().obs;
  final currentTaskRoomId = RxnInt();

  Future<void> getAllTaskViewInfo({required dynamic roomId, bool silent = false}) async {
    if (!silent) isAllChoresTaskLoading.value = true;
    currentTaskRoomId.value = roomId;
    try {
      final apiResponse = await choreRepo.getAllChoresTaskView(id: roomId);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        final responseData = apiResponse.response!.data;
        final Map<String, dynamic> jsonData = responseData is String
            ? jsonDecode(responseData)
            : responseData as Map<String, dynamic>;

        final model = ChoresTaskViewResponseModel.fromJson(jsonData);

        if (model.success == true && model.data != null) {
          taskData.value = model.data!;
        } else {
          _showToast('Error', model.message ?? 'No task found');
        }
      } else {
        _showToast('Error', 'Failed to load tasks');
      }
    } catch (e, stackTrace) {
      log("getAllTaskViewInfo error: $e\n$stackTrace");
      _showToast('Error', 'Something went wrong');
    } finally {
      if (!silent) isAllChoresTaskLoading.value = false;
    }
  }

  /// update room task
  var isLoadingUpdateTask = false.obs;
  Future<bool?> updateChoreRoomTask({
    required int taskId,
    required String taskName,
    required String frequency,
    required String lastCleaned,
    required dynamic assignedBy,
    required double score,
    required bool impact,
    required String status,
  }) async {
    isLoadingUpdateTask.value = true;

    try {
      final data = {
        "task_name": taskName,
        "frequency": frequency.toLowerCase(),
        "last_cleaned": lastCleaned,
        "assigned_by": assignedBy,
        "score": score.toInt(),
        "impact": impact,
        "status": status,
      };
      ApiResponse apiResponse = await choreRepo.updateTaskUrl(data, taskId);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.data["success"] == true) {
        await refreshAllTaskInfo();
        await refreshAllChorestList(silent: true);
        _showToast("Success", "Task updated successfully");
        return true;
      } else {
        _showToast("Error", apiResponse.response?.data["message"] ?? "");
        return false;
      }
    } catch (e, s) {
      log("updateChoreRoomTask error: $e\n$s");
      _showToast("Error", "Something went wrong");
      return false;
    } finally {
      isLoadingUpdateTask.value = false;
    }
  }

  // updateAnd Add Task
  var isLoadingUpdateAndAddTask = false.obs;
  Future<bool?> updateAndAddChoreRoomTask({
    int? taskId,
    required dynamic choreId,
    required String taskName,
    required String frequency,
    required String lastCleaned,
    required dynamic assignedBy,
    required double score,
    required bool impact,
    required String status,
  }) async {
    isLoadingUpdateTask.value = true;

    try {
      final data = {
        "chore_board_id": choreId,
        "task_name": taskName,
        "frequency": frequency.toLowerCase(),
        "last_cleaned": lastCleaned,
        "assigned_by": assignedBy,
        "score": score.toInt(),
        "impact": impact,
        "status": status,
      };
      ApiResponse apiResponse =
          await choreRepo.updateAndAddTaskUrl(data, taskId);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.data["success"] == true) {
        //await refreshAllTaskInfo();
        //_showToast("Success", "Task updated successfully");
        return true;
      } else {
        final message = apiResponse.response?.data["message"];

        String errorMessage = "Something went wrong";

        if (message is String) {
          errorMessage = message;
        } else if (message is List) {
          errorMessage = message.toString();
        }

        //  _showToast("Error", errorMessage);
        return false;

        // _showToast("Error", apiResponse.response?.data["message"] ?? "");
        // return false;
      }
    } catch (e, s) {
      log("updateChoreRoomTask error: $e\n$s");
      //_showToast("Error", "Something went wrong");
      return false;
    } finally {
      isLoadingUpdateTask.value = false;
    }
  }

  /// toggle complete/incomplete chore task
  Future<bool?> toggleChoreTaskCompletion({
    required int taskId,
  }) async {
    try {
      final tasks = taskData.value.tasks ?? [];

      final index = tasks.indexWhere((e) => e.id == taskId);

      if (index == -1) return false;

      final task = tasks[index];
      final previousType = task.taskType; // Save for rollback
      final previousStatus = task.status; // Save for rollback
      final previousCleanScore = task.cleanlinessScore; // Save for rollback
      final previousDaysPassed = task.daysPassed; // Save for rollback
      final currentType = (task.taskType ?? '').toLowerCase();
      final currentStatus = (task.status ?? '').toLowerCase();
      
      double currentScore = 0;
      if (task.cleanlinessScore != null) {
        if (task.cleanlinessScore is num) {
          currentScore = (task.cleanlinessScore as num).toDouble();
        } else if (task.cleanlinessScore is String) {
          currentScore = double.tryParse(task.cleanlinessScore) ?? 0.0;
        }
      }

      // Optimistic update - change UI immediately
      if (currentStatus == "completed" || currentStatus == "complete" ||
          currentType == "clean" ||
          currentType == "completed" || currentType == "complete" ||
          currentType == "shiny clean" ||
          currentType == "shiny work" || 
          currentScore >= 100) {
        task.taskType = "Needs Work";
        task.status = "pending";
        task.cleanlinessScore = 0;
        task.daysPassed = task.frequency ?? 1; // Set to frequency so remaining is 0 (0% width)
      } else {
        task.taskType = "Clean";
        task.status = "complete";
        task.cleanlinessScore = 100;
        task.daysPassed = 0; // Set to 0 so remaining is total (100% width)
      }

      taskData.refresh();

      // Call API to persist the change
      final apiResponse = await choreRepo.choresCompletedToggleTask(id: taskId);

      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200 &&
          apiResponse.response?.data['success'] == true) {
        // Success - fetch new data so the room score and all task states are updated correctly
        await refreshAllTaskInfo(silent: true);
        await refreshAllChorestList(silent: true);
        return true;
      } else {
        // API failed - revert the change
        task.taskType = previousType;
        task.status = previousStatus;
        task.cleanlinessScore = previousCleanScore;
        task.daysPassed = previousDaysPassed;
        taskData.refresh();
        _showToast('Error',
            apiResponse.response?.data['message'] ?? 'Failed to update task');
        return false;
      }
    } catch (e, s) {
      log("toggleChoreTaskCompletion error: $e\n$s");
      _showToast('Error', 'Something went wrong');
      return false;
    }
  }
  // var isLoadingToggleTask = false.obs;
  // Future<bool?> toggleChoreTaskCompletion({required int taskId}) async {
  //   isLoadingToggleTask.value = true;
  //
  //   try {
  //     final apiResponse =
  //     await choreRepo.choresCompletedToggleTask(id: taskId);
  //
  //     handleTokenExpiration(apiResponse);
  //
  //     if (apiResponse.response?.statusCode == 200 &&
  //         apiResponse.response?.data['success'] == true) {
  //        await refreshAllTaskInfo();
  //       return true;
  //     } else {
  //       _showToast(
  //         'Error',
  //         apiResponse.response?.data['message'] ??
  //             'Failed to update task status',
  //       );
  //       return false;
  //     }
  //   } catch (e, s) {
  //     log("toggleChoreTaskCompletion error: $e\n$s");
  //     _showToast('Error', 'Something went wrong');
  //     return false;
  //   } finally {
  //     isLoadingToggleTask.value = false;
  //   }
  // }

  /// delete a single chore task by id
  var isLoadingDeleteTask = false.obs;
  Future<bool?> deleteChoreTask({required int taskId}) async {
    isLoadingDeleteTask.value = true;
    try {
      final apiResponse = await choreRepo.deleteTaskData(taskId: taskId);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.statusCode == 200 &&
          apiResponse.response?.data['success'] == true) {
        await refreshAllTaskInfo();
        await refreshAllChorestList(silent: true);
        return true;
      } else {
        _showToast('Error',
            apiResponse.response?.data['message'] ?? 'Failed to delete task');
        return false;
      }
    } catch (e, s) {
      log("deleteChoreTask error: $e\n$s");
      _showToast('Error', 'Something went wrong');
      return false;
    } finally {
      isLoadingDeleteTask.value = false;
    }
  }

  /// add new tasks to an existing chore board room
  var isLoadingAddTask = false.obs;
  Future<bool?> addTaskToExistingBoard({
    required int choreBoardId,
    required List<Map<String, dynamic>> tasks,
  }) async {
    isLoadingAddTask.value = true;
    try {
      final payload = {
        "chore_board_id": choreBoardId,
        "tasks": tasks,
      };

      log("========== ADD TASK PAYLOAD ==========");
      log(const JsonEncoder.withIndent('  ').convert(payload));

      final apiResponse = await choreRepo.addTaskToBoard(payload);
      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.data['success'] == true) {
        await refreshAllTaskInfo();
        await refreshAllChorestList(silent: true);
        _showToast(
            'Success',
            apiResponse.response?.data['message'] ??
                'Tasks added successfully');
        return true;
      } else {
        _showToast('Error',
            apiResponse.response?.data['message'] ?? 'Failed to add tasks');
        return false;
      }
    } catch (e, s) {
      log("addTaskToExistingBoard error: $e\n$s");
      _showToast('Error', 'Something went wrong');
      return false;
    } finally {
      isLoadingAddTask.value = false;
    }
  }

  // update room data
  var isLoadingUpdateRoom = false.obs;

  Future<bool?> updateChoreRoomData({
    required dynamic choresId,
    required String roomName,
    required int selectedRoomIconId,
  }) async {
    isLoadingUpdateRoom.value = true;
    try {
      final data = {
        "chores_icon_id": selectedRoomIconId,
        "room_name": roomName,
        "status": "active"
      };

      ApiResponse apiResponse = await choreRepo.updateRoomData(
        data,
        id: choresId, //
      );

      handleTokenExpiration(apiResponse);

      if (apiResponse.response?.data["success"] == true) {
        await refreshAllChorestList();
        if (Get.context != null) {
          Navigator.of(Get.context!).pop();
        }
        _showToast("Success", "Room updated successfully");
        return true;
      } else {
        _showToast(
          "Error",
          apiResponse.response?.data["message"] ?? "",
        );
        return false;
      }
    } catch (e, s) {
      log("updateChoreRoomTask error: $e\n$s");
      _showToast("Error", "Something went wrong");
      return false;
    } finally {
      isLoadingUpdateRoom.value = false;
    }
  }

  final isAscending = true.obs;
  final originalChoresList = <ChoreModel>[].obs;
  
  // Sort for Room Tasks
  final isTaskAscending = true.obs;
  final originalTasksList = <Task>[].obs;

  void sortTasksByName() {
    final tasks = taskData.value.tasks;
    if (tasks == null || tasks.isEmpty) return;

    // Save original order if first time
    if (originalTasksList.isEmpty) {
      originalTasksList.assignAll(tasks);
    }

    if (isTaskAscending.value) {
      tasks.sort((a, b) {
        final nameA = (a.title ?? '').toLowerCase();
        final nameB = (b.title ?? '').toLowerCase();
        return nameA.compareTo(nameB);
      });
    } else {
      // Revert to original order
      tasks.assignAll(originalTasksList);
      originalTasksList.clear(); // Clear so it will save a new original order later if needed
    }

    isTaskAscending.toggle();
    taskData.refresh();
  }

  void sortRoomsByName() {
    if (isAscending.value) {
      ///  A → Z
      allChoresList.sort((a, b) {
        final nameA = (a.roomName ?? '').toLowerCase();
        final nameB = (b.roomName ?? '').toLowerCase();
        return nameA.compareTo(nameB);
      });
    } else {
      /// Back to API order (SAFE)
      if (originalChoresList.isNotEmpty) {
        allChoresList.assignAll(originalChoresList);
      }
    }

    isAscending.toggle();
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
