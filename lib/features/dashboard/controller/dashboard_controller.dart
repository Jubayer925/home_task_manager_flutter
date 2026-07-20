import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../../subscription_screen/controller/subscription_controller.dart';
import '../../settings/controller/settings_controller.dart';
import '../data/model/project_progress_model.dart';
import '../data/model/goals_model.dart';

class DashboardItem {
  final String id;
  final bool isFullWidth;

  DashboardItem({required this.id, this.isFullWidth = false});

  Map<String, dynamic> toJson() => {
        'id': id,
        'isFullWidth': isFullWidth,
      };

  factory DashboardItem.fromJson(Map<String, dynamic> json) => DashboardItem(
        id: json['id'],
        isFullWidth: json['isFullWidth'] ?? false,
      );
}

class DashboardController extends GetxController {
  static const String _storageKey = 'dashboard_config';

  var activeItems = <DashboardItem>[].obs;
  var inactiveItems = <DashboardItem>[].obs;

  // Temporary lists for customization
  var tempActiveItems = <DashboardItem>[].obs;
  var tempInactiveItems = <DashboardItem>[].obs;

  var projectList = <ProjectProgressModel>[
    ProjectProgressModel(
      title: "Bathroom Refurb",
      status: "In Progress",
      daysLeft: 34,
      progress: .35,
    ),
    ProjectProgressModel(
      title: "Kitchen Renovation",
      status: "Planning",
      daysLeft: 72,
      progress: .25,
    ),
  ].obs;

  var goalsList = <GoalsModel>[
    GoalsModel(
      title: "Save £500 for holiday",
      percent: 84,
      remaining: "£120",
      dueDate: "04 Oct",
      progressColor: const Color(0xffB07A59),
    ),
  ].obs;

  static const Map<String, String> itemToModule = {
    "cleanliness": "Chore Board",
    "roomCleanliness": "Chore Board",
    "tasks": "Family Flow",
    "upcomingTasks": "Family Flow",
    "projectProgress": "Home Scope",
    "refurbishmentTimeline": "Home Scope",
    "energy": "WattSave",
    "energyUsage": "WattSave",
    "monthlyTarget": "WattSave",
    "mortgage": "Equity Insight",
    "budget": "Equity Insight",
    "property": "Equity Insight",
    "goals": "Equity Insight",
    "currentGoals": "Equity Insight",
  };

  @override
  void onInit() {
    super.onInit();
    loadSavedConfig();

    // Refresh permissions on dashboard entry
    if (Get.isRegistered<SettingsController>()) {
      Get.find<SettingsController>().loadCurrentUserRoleAndAccess();
    }
    
    // Refresh subscription status on dashboard entry
    if (Get.isRegistered<SubscriptionController>()) {
      Get.find<SubscriptionController>().checkSubscriptionStatus();
    }
  }

  bool isItemVisible(String id) {
    // Only filter if SettingsController is available
    if (Get.isRegistered<SettingsController>()) {
      final settingsController = Get.find<SettingsController>();
      final module = itemToModule[id];
      // For dashboard visibility, we only care if they have ANY access (viewing, adding, or editing)
      if (module != null) {
        if (settingsController.currentUserRole.value == 'owner') return true;
        final access = settingsController.currentUserAccess[module];
        if (access == null) return false;
        return (access['viewing'] ?? false) ||
            (access['adding'] ?? false) ||
            (access['editing'] ?? false);
      }
    }
    return true;
  }

  void prepareCustomization() {
    tempActiveItems.value = List.from(activeItems);
    tempInactiveItems.value = List.from(inactiveItems);
  }

  Future<void> loadSavedConfig() async {
    final prefs = await SharedPreferences.getInstance();
    final String? configJson = prefs.getString(_storageKey);

    if (configJson != null) {
      try {
        final Map<String, dynamic> config = jsonDecode(configJson);
        activeItems.value = (config['active'] as List)
            .map((e) => DashboardItem.fromJson(e))
            .toList();
        inactiveItems.value = (config['inactive'] as List)
            .map((e) => DashboardItem.fromJson(e))
            .toList();
        return;
      } catch (e) {
        debugPrint('Error loading dashboard config: $e');
      }
    }

    // Default configuration if nothing is saved
    _setDefaultConfig();
  }

  void _setDefaultConfig() {
    activeItems.clear();
    inactiveItems.clear();
    activeItems.addAll([
      DashboardItem(id: "cleanliness"), // Half width
      DashboardItem(id: "tasks"), // Half width
      DashboardItem(id: "budget"), // Half width
      DashboardItem(id: "energy"), // Half width
      DashboardItem(id: "property", isFullWidth: true),
      DashboardItem(id: "energyUsage", isFullWidth: true),
      DashboardItem(id: "refurbishmentTimeline", isFullWidth: true),
      DashboardItem(id: "currentGoals", isFullWidth: true),
      DashboardItem(id: "mortgage", isFullWidth: true),
    ]);

    inactiveItems.addAll([
      DashboardItem(id: "roomCleanliness", isFullWidth: true),
      DashboardItem(id: "monthlyTarget", isFullWidth: true),
      DashboardItem(id: "projectProgress", isFullWidth: true),
      DashboardItem(id: "upcomingTasks", isFullWidth: true),
      DashboardItem(id: "goals", isFullWidth: true),
    ]);
  }

  Future<void> saveConfig() async {
    activeItems.value = List.from(tempActiveItems);
    inactiveItems.value = List.from(tempInactiveItems);

    final prefs = await SharedPreferences.getInstance();
    final config = {
      'active': activeItems.map((e) => e.toJson()).toList(),
      'inactive': inactiveItems.map((e) => e.toJson()).toList(),
    };
    await prefs.setString(_storageKey, jsonEncode(config));
  }

  void removeItem(DashboardItem item) {
    tempActiveItems.removeWhere((element) => element.id == item.id);
    if (!tempInactiveItems.any((element) => element.id == item.id)) {
      tempInactiveItems.add(item);
    }
  }

  void addItem(DashboardItem item) {
    tempInactiveItems.removeWhere((element) => element.id == item.id);
    if (!tempActiveItems.any((element) => element.id == item.id)) {
      tempActiveItems.add(item);
    }
  }
}
