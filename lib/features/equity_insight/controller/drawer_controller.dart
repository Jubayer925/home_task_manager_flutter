import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:get/get.dart';

class CustomDrawerController extends GetxController {
  RxString selectedScreen = 'Dashboard'.obs;
  RxString userRole = 'owner'.obs;
  
  // Maps UI module name to its access permissions
  RxMap<String, Map<String, bool>> subUserAccess = <String, Map<String, bool>>{}.obs;

  void selectScreenValue(String type) {
    selectedScreen.value = type;
  }

  bool hasAccess(String feature) {
    if (Get.isRegistered<SettingsController>()) {
      final settingsController = Get.find<SettingsController>();
      if (settingsController.currentUserRole.value == 'owner') return true;
      final access = settingsController.currentUserAccess[feature];
      if (access == null) return false;
      return (access['viewing'] ?? false) || 
             (access['adding'] ?? false) || 
             (access['editing'] ?? false);
    }
    return true;
  }
}