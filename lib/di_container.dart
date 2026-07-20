import 'package:alexavierhar_flutter/features/auth/data/repository/logout_repo.dart';
import 'package:alexavierhar_flutter/features/auth/data/repository/sign_in_repo.dart';
import 'package:alexavierhar_flutter/features/chore_board/controller/chore_board_controller.dart';
import 'package:alexavierhar_flutter/features/chore_board/data/repository/chore_board_repo.dart';
import 'package:alexavierhar_flutter/features/dashboard/controller/dashboard_controller.dart';
import 'package:alexavierhar_flutter/features/community/controller/community_controller.dart';
import 'package:alexavierhar_flutter/features/community/data/repository/community_repo.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/controller/family_flow_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/data/repository/family_flow_repo.dart';
import 'package:alexavierhar_flutter/features/home_scope/controller/add_new_budget_controller.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/repository/budget_repo.dart';
import 'package:alexavierhar_flutter/features/home_scope/data/repository/home_scope_repo.dart';
import 'package:alexavierhar_flutter/features/settings/controller/settings_controller.dart';
import 'package:alexavierhar_flutter/features/settings/data/repository/settings_repo.dart';
import 'package:alexavierhar_flutter/features/equity_insight/data/repository/equity_inside_repo.dart';
import 'package:alexavierhar_flutter/features/splash/controller/splash_controller.dart';
import 'package:alexavierhar_flutter/features/support/controller/get_support_controller.dart';
import 'package:alexavierhar_flutter/features/support/data/repository/support_repo.dart';
import 'package:alexavierhar_flutter/features/the_vault/data/repository/valut_repo.dart';
import 'package:alexavierhar_flutter/features/wattsave/controller/watt_save_controller.dart';
import 'package:alexavierhar_flutter/util/app_constants/app_constants.dart';
import 'package:alexavierhar_flutter/util/helper/sharepreference_class.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/remote/dio/dio_client.dart';
import 'core/network/remote/dio/logging_interceptor.dart';
import 'features/auth/controller/sign_in_controller.dart';
import 'features/auth/controller/sign_up_controller.dart';
import 'package:alexavierhar_flutter/features/auth/data/repository/sign_up_repo.dart';
import 'features/auth/controller/logout_controller.dart';
import 'features/auth/controller/verify_otp_controller.dart';
import 'features/equity_insight/controller/add_mortgage_controller.dart';
import 'features/equity_insight/controller/drawer_controller.dart';
import 'features/home_scope/controller/home_scope_create_new_controller.dart';
import 'features/the_vault/controller/vault_controller.dart';
import 'features/subscription_screen/controller/subscription_controller.dart';
import 'features/subscription_screen/data/repository/subscription_repo.dart';
import 'features/wattsave/data/repository/watt_save_repo.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// Core
  sl.registerLazySingleton(() => DioClient(AppConstants.baseUrl, sl(),
      loggingInterceptor: sl(), sharedPreferences: sl()));

  /// Repository
  sl.registerLazySingleton(
      () => SignInRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(
      () => LogoutRepo(dioClient: sl(), sharedPreferencesClass: sl()));
  sl.registerLazySingleton(
      () => SignUpRepo(dioClient: sl()));
  sl.registerLazySingleton(() => ChoreBoardRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => FamilyFlowRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => VaultRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => HomeScopeRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => BudgetRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => CommunityRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => SupportRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => SettingsRepo(
        dioClient: sl(),
      ));
  sl.registerLazySingleton(() => EquityInsideRepo(
        dioClient: sl(),
      ));

  sl.registerLazySingleton(() => WattSaveRepo(
        dioClient: sl(),
      ));

  sl.registerLazySingleton(() => SubscriptionRepo(
        dioClient: sl(),
      ));

  /// Controller
  //splash
  Get.lazyPut(() => SplashController(), fenix: true);

  Get.lazyPut(
      () => SignInController(
          dioClient: sl(), signInRepo: sl(), sharedPreferencesClass: sl()),
      fenix: true);

  // Chore Board
  Get.lazyPut(() => ChoreBoardController(dioClient: sl(), choreRepo: sl()),
      fenix: true);

  //dasboard
  Get.lazyPut(() => DashboardController(), fenix: true);

  Get.lazyPut(() => SubscriptionController(subscriptionRepo: sl()), fenix: true);
  Get.lazyPut(() => SignUpController(signUpRepo: sl(), sharedPreferencesClass: sl(), subscriptionController: Get.find<SubscriptionController>()), fenix: true);
  Get.lazyPut(() => VerifyOtpController(signUpRepo: sl(), sharedPreferencesClass: sl()), fenix: true);
  Get.lazyPut(() => VaultController(dioClient: sl(), vaultRepo: sl()),
      fenix: true);
  Get.lazyPut(() => WattSaveController(dioClient: sl(), wattSaveRepo: sl()),
      fenix: true);
  Get.lazyPut(() => CustomDrawerController(), fenix: true);
  Get.lazyPut(() => LogoutController(logoutRepo: sl()), fenix: true);
  Get.lazyPut(
      () => AddMortgageController(dioClient: sl(), equityInsideRepo: sl()),
      fenix: true);

  //home scope
  Get.lazyPut(
      () => HomeScopeCreateNewController(dioClient: sl(), homeScopeRepo: sl()),
      fenix: true);
  Get.lazyPut(() => AddNewBudgetController(budgetRepo: sl(), dioClient: sl()),
      fenix: true);

  // family flow
  Get.lazyPut(() => FamilyFlowController(dioClient: sl(), familyFlowRepo: sl()),
      fenix: true);

  //Community
  Get.lazyPut(() => CommunityController(dioClient: sl(), communityRepo: sl()),
      fenix: true);

  // Support
  Get.lazyPut(() => GetSupportController(dioClient: sl(), supportRepo: sl()),
      fenix: true);

  // setting
  Get.lazyPut(() => SettingsController(dioClient: sl(), settingsRepo: sl()),
      fenix: true);

  /// External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());

  //register
  sl.registerLazySingleton(() => SharedPreferencesClass());
}
