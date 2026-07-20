import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:intl/intl.dart';

import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../dashboard/screens/dashboard_screen.dart';
import '../data/repository/subscription_repo.dart';
import '../../../core/base_response/api_response.dart';

class SubscriptionController extends GetxController {
  final SubscriptionRepo subscriptionRepo;
  SubscriptionController({required this.subscriptionRepo});

  RxString selected = 'monthly'.obs;
  RxString selectedPlanId = "".obs;
  RxBool isLoading = false.obs;

  void selectedType(String type) {
    selected.value = type;
  }
  RxBool isSubscription = false.obs;
  RxBool isBackendSubscribed = false.obs;

  var purchaserInfo = Rxn<CustomerInfo>();
  var availablePackages = <Package>[].obs;
  var selectedPackage = Rxn<Package>();
  var isPremium = false.obs;
  var restoreIsLoading = false.obs;
  var isTrialAvailable = false.obs;
  var subscriptionStore = Rxn<Store>();

  // Getters for individual plan details
  Package? getPackage(String variant) {
    if (availablePackages.isEmpty) return null;
    
    // Exact match on identifier only
    for (var package in availablePackages) {
      if (package.identifier == variant) {
        log("🎯 MATCH FOUND (Exact) -> variant: $variant matches ID: ${package.identifier}");
        return package;
      }
    }

    log("❌ NO MATCH FOUND for variant: $variant");
    return null;
  }

  String getPlanPrice(String variant) {
    final pkg = getPackage(variant);
    return pkg?.storeProduct.priceString ?? "---";
  }

  String getPlanTrial(String type) {
    try {
      final Package? package = getPackage(type);
      
      // Try to get period from introductory price (common on iOS)
      String? period = package?.storeProduct.introductoryPrice?.period;
      
      // Fallback for Android: check defaultOption's freePhase
      if (period == null) {
        log("🔍 Debugging Android Trial for $type:");
        log("   - subscriptionOptions: ${package?.storeProduct.subscriptionOptions}");
        log("   - defaultOption ID: ${package?.storeProduct.defaultOption?.id}");
        log("   - freePhase: ${package?.storeProduct.defaultOption?.freePhase}");
        
        if (package?.storeProduct.defaultOption?.freePhase != null) {
          period = package?.storeProduct.defaultOption?.freePhase?.billingPeriod?.iso8601;
          log("   - FOUND period in freePhase: $period");
        }
      }

      if (period == null || period.isEmpty) {
        log("❌ NO TRIAL PERIOD found for $type");
        return "";
      }
      log("🎯 TRIAL PERIOD found for $type: $period");

      // Simple parsing for ISO 8601 durations (e.g., P14D, P2M, P1Y)
      if (period.startsWith('P')) {
        final value = int.tryParse(period.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        if (period.contains('D')) return "$value days free trial";
        if (period.contains('W')) return "$value weeks free trial";
        if (period.contains('M')) return "$value month${value > 1 ? 's' : ''} free trial";
        if (period.contains('Y')) return "$value year${value > 1 ? 's' : ''} free trial";
      }

      return "Free trial available";
    } catch (e) {
      log("Error calculating trial: $e");
      return "";
    }
  }

  // Get Billing Start Date (Formatted)
  String getBillingStartDate(String type) {
    try {
      final Package? package = getPackage(type);
      
      // Default: If no trial, billing starts immediately (today)
      DateTime startDate = DateTime.now();

      // Try to get period from introductory price or Android defaultOption
      String? period = package?.storeProduct.introductoryPrice?.period;
      if (period == null && package?.storeProduct.defaultOption?.freePhase != null) {
        period = package?.storeProduct.defaultOption?.freePhase?.billingPeriod?.iso8601;
      }

      if (period != null && period.startsWith('P')) {
        final value = int.tryParse(period.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        if (period.contains('D')) startDate = startDate.add(Duration(days: value));
        if (period.contains('W')) startDate = startDate.add(Duration(days: value * 7));
        if (period.contains('M')) {
          startDate = startDate.add(Duration(days: value * 30));
        }
        if (period.contains('Y')) {
          startDate = startDate.add(Duration(days: value * 365));
        }
      }

      return DateFormat('MMMM dd, yyyy').format(startDate);
    } catch (e) {
      log("Error calculating billing date: $e");
      return DateFormat('MMMM dd, yyyy').format(DateTime.now());
    }
  }

  // Controller init
  @override
  void onInit() {
    super.onInit();
    _loadSelectedPlan();
    _initSubscription();
  }

  Future<void> _initSubscription() async {
    await identifyUser(); // Identify user on startup
    await fetchSubscriptions();
    await checkSubscriptionStatus();
  }

  Future<void> _loadSelectedPlan() async {
    String? planId =
        await SharedPreferencesClass.getValue(AppConstants.selectedPlanId);
    if (planId != null) {
      selectedPlanId.value = planId;
    }
    
    // Load cached subscription status
    bool? cachedSub = await SharedPreferencesClass.getBoolValue(AppConstants.isSubscribed);
    if (cachedSub != null) {
      isPremium.value = cachedSub;
      isSubscription.value = cachedSub;
      isBackendSubscribed.value = cachedSub; // Optimistic
    }
  }

  Future<void> savePlanId(String planId) async {
    selectedPlanId.value = planId;
    await SharedPreferencesClass.setValue(AppConstants.selectedPlanId, planId);
  }

  // Identify user in RevenueCat
  Future<void> identifyUser() async {
    try {
      String? userId = await SharedPreferencesClass.getValue(AppConstants.userId);
      String? role = await SharedPreferencesClass.getValue(AppConstants.userRole);
      String? parentId = await SharedPreferencesClass.getValue(AppConstants.parentId);

      String? identityId = userId;
      if ((role?.toLowerCase() == 'sub-user' || role?.toLowerCase() == 'sub user') &&
          parentId != null && parentId.isNotEmpty) {
        identityId = parentId;
      }

      if (identityId != null && identityId.isNotEmpty) {
        log("Identifying user in RevenueCat: $identityId (Role: $role, Original User: $userId)");
        LogInResult result = await Purchases.logIn(identityId);
        purchaserInfo.value = result.customerInfo;
        log(" User identification successful: ${result.created ? 'New User' : 'Existing User'}");
      } else {
        log("⚠️ No User ID found in SharedPreferences. Staying anonymous.");
      }
    } catch (e) {
      log(" Failed to identify user in RevenueCat: $e");
    }
  }

  // Subscription fetch / offerings
  Future<void> fetchSubscriptions() async {
    try {
      isLoading.value = true;

      final offerings = await Purchases.getOfferings();

      if (offerings.current != null &&
          offerings.current!.availablePackages.isNotEmpty) {
        log("✅ Offerings successfully fetched from Store!");
        for (var pkg in offerings.current!.availablePackages) {
          log("📦 PACKAGE FOUND -> ID: ${pkg.identifier} | Price: ${pkg.storeProduct.priceString} | Type: ${pkg.packageType.name}");
        }
      } else {
        log("⚠️ No offerings found. Check RevenueCat setup.");
      }

      final allPackages = offerings.current?.availablePackages ?? [];
      availablePackages.value = allPackages;

      isTrialAvailable.value =
          getPackage('monthly')?.storeProduct.introductoryPrice != null;
    } on PlatformException catch (e) {
      log("Offer fetch error ${e.message}");
      availablePackages.clear();
    } finally {
      isLoading.value = false;
    }
  }

  // Subscription purchase
  Future<bool> purchaseSubscription({required String packageId}) async {
    try {
      isLoading.value = true;
      
      // Ensure user is identified before purchase
      await identifyUser();

      if (availablePackages.isEmpty) {
        log("No found subscription");
        return false;
      }

      // Find the specific package by identifier
      Package? selected;
      for (var package in availablePackages) {
        if (package.identifier == packageId) {
          selected = package;
          break;
        }
      }

      // Exact match only
      if (selected == null) {
        for (var package in availablePackages) {
          if (package.identifier == packageId) {
            selected = package;
            break;
          }
        }
      }

      if (selected == null) {
        log(" Subscription package ($packageId) not found");
        return false;
      }

      final infoResult = await Purchases.purchasePackage(selected);
      final info = infoResult.customerInfo;
      purchaserInfo.value = info;

      // Premium entitlement check
      EntitlementInfo? proEntitlement = info.entitlements.all['pro'];
      if (proEntitlement?.isActive ?? false) {
        isPremium.value = true;
        isSubscription.value = true;
        subscriptionStore.value = proEntitlement?.store;

        // SharedPreferences
        await SharedPreferencesClass.setBoolValue(
          'subscription',
          true,
        );

        showToast('Subscription successful! You can now access all premium features.');

        // Sync with backend (notify about purchase)
        await syncSubscriptionWithBackend('purchase');
        
        await checkSubscriptionStatus();
        
        // Redirect to Dashboard as per flow requirement
        Get.offAllNamed(DashboardScreen.routeName);
        return true;
      } else {
        log("Purchase was successful, but no premium entitlement was found.");
        return false;
      }
    } on PlatformException catch (e) {
      log("Purchase error: ${e.toString()}");
      return false;
    } catch (error) {
      log("An unknown error occurred: $error");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Restore Purchases
  Future<void> restorePurchases() async {
    try {
      restoreIsLoading.value = true;

      final info = await Purchases.restorePurchases();
      purchaserInfo.value = info;

      bool active = info.entitlements.all['pro']?.isActive ?? false;
      isPremium.value = active;

      // SharedPreferences এ
      await SharedPreferencesClass.setBoolValue(
        'subscription',
        active,
      );

      if (active) {
        showToast('Purchases successfully restored. Premium access granted.');
        await syncSubscriptionWithBackend('restored');
        
        // Go to dashboard after restore
        Get.offAllNamed(DashboardScreen.routeName);
      } else {
        showToast('Restore completed, but no premium access was found.');
      }
    } catch (error) {
      log("Error occurred while restoring: $error");
    } finally {
      restoreIsLoading.value = false;
    }
  }

  // Subscription status check
  Future<void> checkSubscriptionStatus() async {
    try {
      // 1. Check RevenueCat Status (Client Side Source of Truth)
      final info = await Purchases.getCustomerInfo();
      purchaserInfo.value = info;

      EntitlementInfo? proEntitlement = info.entitlements.all['pro'];
      bool activeRC = proEntitlement?.isActive ?? false;
      
      // 2. Check Backend Status (Server Side Source of Truth)
      bool activeBackend = await _fetchBackendSubscriptionStatus();
      isBackendSubscribed.value = activeBackend;

      // 3. Combined Logic: Trust RevenueCat for immediate UX (handles webhook delay)
      // but also trust backend if it says true (handles cases where RC might fail locally)
      bool active = activeRC || activeBackend;
      
      isPremium.value = active;
      isSubscription.value = active;

      if (activeRC) {
        subscriptionStore.value = proEntitlement?.store;
      } else {
        subscriptionStore.value = null;
      }

      log("🔍 Subscription Status - RC: $activeRC, Backend: $activeBackend -> Final: $active");

      // 4. Update SharedPreferences for offline access
      await SharedPreferencesClass.setBoolValue(
        AppConstants.isSubscribed,
        active,
      );
      
      // Compatibility with old key if needed
      await SharedPreferencesClass.setBoolValue(
        'subscription',
        active,
      );
    } catch (e) {
      log("Subscription status check error : $e");
      // Fallback to local cache if check fails
      bool? localSub = await SharedPreferencesClass.getBoolValue(AppConstants.isSubscribed);
      if (localSub != null) {
        isPremium.value = localSub;
        isSubscription.value = localSub;
      }
    }
  }

  Future<bool> _fetchBackendSubscriptionStatus() async {
    try {
      ApiResponse response = await subscriptionRepo.getSubscriptionStatus();
      if (response.response != null && response.response!.statusCode == 200) {
        final data = response.response!.data;
        // Adjust based on actual API response structure
        if (data['subscribed'] != null) {
          return data['subscribed'] == true;
        }
        if (data['data'] != null && data['data']['subscribed'] != null) {
           return data['data']['subscribed'] == true;
        }
      }
    } catch (e) {
      log("Error fetching backend subscription status: $e");
    }
    return false;
  }

  // Free trial eligibility check
  Future<void> checkFreeTrialEligibility() async {
    try {
      final offerings = await Purchases.getOfferings();
      final currentOffering = offerings.current;

      if (currentOffering != null) {
        final monthlyPackage = currentOffering.monthly;
        isTrialAvailable.value =
            monthlyPackage?.storeProduct.introductoryPrice != null;
      } else {
        isTrialAvailable.value = false;
      }
    } catch (error) {
      log("Free trial eligibility check ত্রুটি: $error");
      isTrialAvailable.value = false;
    }
  }

  // Sync subscription (Local logging only, backend handles sync via webhooks)
  Future<void> syncSubscriptionWithBackend(String type) async {
    log("✅ Subscription type $type successfully activated via RevenueCat. Backend will sync via webhook.");
    await checkSubscriptionStatus(); // Refresh status locally to reflect RC success
  }

  // Store Name Helper
  String getStoreName() {
    if (subscriptionStore.value == Store.appStore) return "Apple App Store";
    if (subscriptionStore.value == Store.playStore) return "Google Play Store";
    if (subscriptionStore.value == Store.stripe) return "Stripe";
    if (subscriptionStore.value == Store.amazon) return "Amazon";
    if (subscriptionStore.value == Store.promotional) return "Promotional";
    return "Unknown Store";
  }
}

void showToast(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    fontSize: 16.0,
  );
}
