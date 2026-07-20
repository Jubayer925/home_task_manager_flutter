import 'package:alexavierhar_flutter/core/base_response/api_response.dart';
import 'package:alexavierhar_flutter/core/network/remote/dio/dio_client.dart';
import 'package:alexavierhar_flutter/features/support/data/repository/support_repo.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';


class GetSupportController extends GetxController {
  final DioClient dioClient;
  final SupportRepo supportRepo;

  GetSupportController({
    required this.dioClient,
    required this.supportRepo,
  });


  // category
  RxString selectedFrequency = "Technical Issue".obs;
  RxBool isSubmitted = false.obs;
  final List<String> categories = [
    "Technical Issue",
    "Performance Issue",
    "Features Not Working",
    "Permission Problem",
    "Network Issue",
  ];




  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;
    }
  }

  void updateFrequency(String value) {
    selectedFrequency.value = value;
  }

  var isLoading = false.obs;

  Future<bool> addSupportData({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String category,
  }) async {
    isLoading.value = true;

    try {
      final data = {
        "name": name,
        "email": email,
        "subject": subject,
        "message": message,
        "category": category,
      };

      final ApiResponse apiResponse =
      await supportRepo.addSupportInfo(
        data: data,
        file: selectedImage.value,
      );

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        Get.snackbar("Success", "Support ticket submitted");
        selectedImage.value = null;
        return true;
      } else {
        Get.snackbar("Error",
            apiResponse.message ?? "Failed to submit");
        return false;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}



