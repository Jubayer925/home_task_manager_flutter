
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import 'dart:developer';
import '../../auth/presentation/widgets/gradient_container.dart';
import '../../dashboard/screens/dashboard_screen.dart';
import '../controller/subscription_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' show Platform;

class SubscriptionReviewScreen extends StatelessWidget {
  static const String routeName = '/subscription_review';

  SubscriptionReviewScreen({super.key});
 
  final subController = Get.find<SubscriptionController>();

  @override
  Widget build(BuildContext context) {
    final String selectedPlanId = subController.selectedPlanId.value;
    final planDetails = _getPlanDetails(selectedPlanId);
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            const GradientContainer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50.h),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.arrow_back_ios_new_rounded,
                      color: AppColors.whiteColor, size: 24.sp),
                ),
                Center(
                    child: Image.asset(AppImages.logo, height: 60.h, width: 150.w,)
                ),
                SizedBox(height: 210.h),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: label("Review Plan", big: true)),
                      SizedBox(height: 16.h),
                      
                      _reviewRow("Selected Plan", planDetails['name'] ?? "Selected Plan"),
                      _divider(),
                      _reviewRow("Price", "${planDetails['price']}${planDetails['interval']}"),
                      _divider(),
                      _reviewRow("Trial", subController.getPlanTrial(
                        planDetails['rc_id'] ?? ""
                      ).isNotEmpty ? subController.getPlanTrial(
                        planDetails['rc_id'] ?? ""
                      ) : "None"),
                      _divider(),
                      _reviewRow("Billing Starts", subController.getBillingStartDate(
                        planDetails['rc_id'] ?? ""
                      )),
                      SizedBox(height: 40.h),

                      Obx(() => CustomElevatedButton(
                        text: planDetails['cta'] ?? "Continue",
                        textStyle: AppTextStyle.style(fontSize: 15.sp,fontWeight: FontWeight.w600,color: Colors.white),
                        loading: subController.isLoading.value,
                        onPressed: () => _handlePayment(selectedPlanId),
                      )),

                      SizedBox(height: 24.h),

                      // Footer Links

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0.w),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _footerLink(
                                  "Privacy Policy",
                                      () async {
                                    final uri = Uri.parse(
                                      "https://orddu.co.uk/privacy-policy",
                                    );

                                    try {
                                      final launched = await launchUrl(
                                        uri,
                                        mode: LaunchMode.externalApplication,
                                      );

                                      if (!launched) {
                                        showToast("Could not open Privacy Policy.");
                                      }
                                    } catch (e) {
                                      log(e.toString());
                                      showToast("Something went wrong.");
                                    }
                                  },
                                ),

                                // SizedBox(width: 20.w),

                                _footerLink(
                                  "Restore Purchases",
                                      () {
                                    subController.restorePurchases();
                                  },
                                ),


                                // SizedBox(width: 20.w),

                                _footerLink(
                                  "Terms of Usage",
                                      () {
                                    log("Terms of Usage tapped");
                                  },
                                ),


                              ],
                            ),

                            SizedBox(height: 8.h),

                            Center(
                              child: _footerLink(
                                "Cancel Subscription",
                                    () async {
                                  final Uri url = Platform.isIOS
                                      ? Uri.parse(
                                    'https://apps.apple.com/account/subscriptions',
                                  )
                                      : Uri.parse(
                                    'https://play.google.com/store/account/subscriptions',
                                  );

                                  try {
                                    if (await canLaunchUrl(url)) {
                                      await launchUrl(
                                        url,
                                        mode: LaunchMode.externalApplication,
                                      );
                                    } else {
                                      showToast(
                                        "Could not open store. Please check your settings.",
                                      );
                                    }
                                  } catch (e) {
                                    log("Error opening subscription URL: $e");
                                    showToast(
                                      "Subscription management is only available on physical devices.",
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),


                      // Padding(
                      //   padding: const EdgeInsets.only(left: 0),
                      //   child: Wrap(
                      //     alignment: WrapAlignment.center,
                      //     runAlignment: WrapAlignment.center,
                      //     spacing: 24.w,
                      //     runSpacing: 8.h,
                      //     children: [
                      //
                      //       _footerLink("Privacy Policy", () async {
                      //         final uri = Uri.parse("https://orddu.co.uk/privacy-policy");
                      //
                      //         try {
                      //           final launched = await launchUrl(
                      //             uri,
                      //             mode: LaunchMode.externalApplication,
                      //           );
                      //
                      //           if (!launched) {
                      //             showToast("Could not open Privacy Policy.");
                      //           }
                      //         } catch (e) {
                      //           log(e.toString());
                      //           showToast("Something went wrong.");
                      //         }
                      //       }),
                      //
                      //
                      //
                      //       // _footerLink("Privacy Policy", () {
                      //       //
                      //       //   // // TODO: Add Privacy URL
                      //       //   // log("Privacy Policy tapped");
                      //       // }),
                      //       _footerLink("Terms of Usage", () {
                      //         // TODO: Add Terms URL
                      //         log("Terms of Usage tapped");
                      //       }),
                      //       _footerLink("Restore Purchases", () {
                      //         subController.restorePurchases();
                      //       }),
                      //       _footerLink("Cancel Subscription", () async {
                      //         final Uri url = Platform.isIOS
                      //             ? Uri.parse('https://apps.apple.com/account/subscriptions')
                      //             : Uri.parse('https://play.google.com/store/account/subscriptions');
                      //
                      //         try {
                      //           if (await canLaunchUrl(url)) {
                      //             await launchUrl(url, mode: LaunchMode.externalApplication);
                      //           } else {
                      //             showToast("Could not open store. Please check your settings.");
                      //           }
                      //         } catch (e) {
                      //           log("Error opening subscription URL: $e");
                      //           showToast("Subscription management is only available on physical devices.");
                      //         }
                      //       }),
                      //     ],
                      //   ),
                      // ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _footerLink(String text, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: AppTextStyle.style(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: const Color(0xff979797),
        decoration: TextDecoration.underline,
      ),
    ),
  );

  Widget label(String text, {bool big = false}) => Text(
    text,
    style: AppTextStyle.style(
      fontSize: big ? 22.sp : 12.sp,
      fontWeight: big ? FontWeight.w500 : FontWeight.w700,
      color: const Color(0xff121212),
    ),
  );

  Widget _reviewRow(String left, String right) => Padding(
    padding: EdgeInsets.symmetric(vertical: 8.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff979797))),
        Text(right,
            style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff121212))),
      ],
    ),
  );

  Widget _divider() => Container(
    height: 1,
    width: double.infinity,
    color: const Color(0xffd9d9d9),
    margin: EdgeInsets.symmetric(vertical: 8.h),
  );

  List<Widget> _buildFeatureList(List<String> features) {
    return features.map((feature) => Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Icon(Icons.check_circle_rounded, color: const Color(0xff6F913D), size: 20.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              feature,
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff121212),
              ),
            ),
          ),
        ],
      ),
    )).toList();
  }

  Map<String, dynamic> _getPlanDetails(String planId) {
    switch (planId) {
      case "monthly_single_plan":
        return {
          'name': 'Single Monthly',
          'tier': 'BEST FOR INDIVIDUALS',
          'price': subController.getPlanPrice(r'$rc_monthly'),
          'rc_id': r'$rc_monthly',
          'interval': '/month',
          'cta': 'Subscribe Monthly',
          'features': [
            'Full Home Management access',
            'Real-time energy tracking',
            'Community forum access',
            'Priority support',
          ]
        };
      case "monthly_family_plan":
        return {
          'name': 'Family Monthly',
          'tier': 'BEST FOR HOUSEHOLDS',
          'price': subController.getPlanPrice('rc_monthly_family_plan'),
          'rc_id': 'rc_monthly_family_plan',
          'interval': '/month',
          'cta': 'Subscribe Family',
          'features': [
            'Up to 5 Family Members',
            'Shared Chore Board',
            'Family Flow Calendar',
            'Advanced Energy insights',
          ]
        };
      case "yearly_single_plan":
        return {
          'name': 'Single Annual',
          'tier': 'SAVE 20%',
          'price': subController.getPlanPrice('rc_yearly_single_plan'),
          'rc_id': 'rc_yearly_single_plan',
          'interval': '/year',
          'cta': 'Subscribe Yearly',
          'features': [
            'All Single Plan features',
            'Annual savings report',
            'Exclusive beta features',
            '24/7 Premium support',
          ]
        };
      case "yearly_family_plan":
        return {
          'name': 'Family Annual',
          'tier': 'BEST VALUE',
          'price': subController.getPlanPrice(r'$rc_annual'),
          'rc_id': r'$rc_annual',
          'interval': '/year',
          'cta': 'Subscribe Family Yearly',
          'features': [
            'All Family Plan features',
            'Multi-home support',
            'Advanced data exports',
            'Dedicated account manager',
          ]
        };
      case "free_plan":
        return {
          'name': 'Free Access',
          'tier': 'GETTING STARTED',
          'price': '£0',
          'interval': '/forever',
          'cta': 'Start for Free',
          'features': [
            'Basic Home tracking',
            'Community read-only access',
            'Standard support',
          ]
        };
      default:
        return {
          'name': 'Selected Plan',
          'tier': 'PREMIUM',
          'price': '---',
          'interval': '',
          'cta': 'Proceed',
          'features': ['Home management tools']
        };
    }
  }

  Future<void> _handlePayment(String planId) async {
    if (planId == "free_plan") {
      // For free plan, sync with backend and redirect to Dashboard
      await subController.syncSubscriptionWithBackend("free_plan");
      
      log("📍 Free plan setup completed. Redirecting to dashboard.");
      Get.offAllNamed(DashboardScreen.routeName);
    } else {
      final planDetails = _getPlanDetails(planId);
      final String rcId = planDetails['rc_id'] ?? "";
      bool success = await subController.purchaseSubscription(packageId: rcId);
      if (success) {
        // Redirection to Login is handled inside purchaseSubscription
      }
    }
  }
}
