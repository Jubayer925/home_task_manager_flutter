
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../features/subscription_screen/controller/subscription_controller.dart';
import '../../features/auth/presentation/screens/plan_selection_screen.dart';
import '../../util/text_style/app_text_style.dart';

class LockedFeatureWrapper extends StatelessWidget {
  final Widget child;
  final String featureName;

  LockedFeatureWrapper({
    super.key, 
    required this.child, 
    this.featureName = "this feature"
  });

  final subController = Get.find<SubscriptionController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (subController.isPremium.value) {
        return child;
      }

      return GestureDetector(
        onTap: () => _showUpgradeDialog(),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // The actual feature content (blurred)
            AbsorbPointer(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                child: Opacity(
                  opacity: 0.5,
                  child: child,
                ),
              ),
            ),
            
            // Lock UI
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_rounded, color: Colors.white, size: 16.sp),
                  SizedBox(width: 8.w),
                  Text(
                    "PREMIUM",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  void _showUpgradeDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xffa0b188).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.stars_rounded, color: const Color(0xffa0b188), size: 40.sp),
              ),
              SizedBox(height: 24.h),
              Text(
                "Unlock $featureName",
                textAlign: TextAlign.center,
                style: AppTextStyle.style(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xff121212),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                "Upgrade to a premium plan to access advanced home management tools and insights.",
                textAlign: TextAlign.center,
                style: AppTextStyle.body14(color: Colors.grey[600]!),
              ),
              SizedBox(height: 32.h),
              ElevatedButton(
                onPressed: () {
                  Get.back();
                 // Get.toNamed(PlanSelectionScreen.routeName);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffa0b188),
                  minimumSize: Size(double.infinity, 50.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Text(
                  "View Plans",
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Get.back(),
                child: Text(
                  "Maybe Later",
                  style: AppTextStyle.body14(color: Colors.grey[500]!),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
