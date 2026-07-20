
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void showCustomSnackbar(String message, [bool isError = true]) {
  try {
    final context = Get.context;
    if (context != null) {
      final overlay = Navigator.maybeOf(context, rootNavigator: true)?.overlay;
      if (overlay == null) {
        debugPrint("No Overlay found, skipping snackbar: $message");
        return;
      }
    }
    Get.snackbar(
      isError ? "Warning" : "Success", // title
      message,   // message
      backgroundColor: isError ? Colors.redAccent : const Color(0xffBF816C),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
      animationDuration: const Duration(milliseconds: 300),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOut,
    );
  } catch (e) {
    debugPrint("Failed to show custom snackbar: $e");
  }
}



void showCustomSnackbar2({required String message, required String title}) {
  Get.snackbar(
    title, // title
    message,   // message
    backgroundColor: Colors.redAccent,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
    margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
    borderRadius: 8,
    duration: Duration(seconds: 2),
    animationDuration: Duration(milliseconds: 300),
    isDismissible: true,
    forwardAnimationCurve: Curves.easeOut,
  );
}
