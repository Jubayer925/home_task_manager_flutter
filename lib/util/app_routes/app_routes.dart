
import 'package:alexavierhar_flutter/features/auth/presentation/screens/otp_verify_screen.dart';
import 'package:alexavierhar_flutter/features/auth/presentation/screens/property_info_screen.dart';
import 'package:alexavierhar_flutter/features/community/presentation/community_screen.dart';
import 'package:alexavierhar_flutter/features/community/presentation/read_more_screen.dart';
import 'package:alexavierhar_flutter/features/dashboard/screens/dashboard_screen.dart';
import 'package:alexavierhar_flutter/features/equity_insight/screen/equity_insight_screen.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/screens/family_flow_calender_screen.dart';
import 'package:alexavierhar_flutter/features/settings/presentation/settings_screen.dart';
import 'package:alexavierhar_flutter/features/support/presentation/get_support_screen.dart';
import 'package:alexavierhar_flutter/features/the_vault/presentation/screens/the_vault_screen.dart';
import 'package:alexavierhar_flutter/features/wattsave/screen/wattsave_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../features/auth/presentation/screens/auth_info_screen.dart';
import '../../features/auth/presentation/screens/sign_in_screen.dart';
import '../../features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/chore_board/presentation/screens/chore_board_screen.dart';
import '../../features/home_scope/presentation/home_scope_project_details.dart';
import '../../features/home_scope/presentation/home_scope_screen.dart';
import '../../features/chore_board/presentation/screens/room_tasks_screen.dart';
import '../../features/splash/presentation/screen/splash_screen.dart';
import '../../features/subscription_screen/presentation/subscription_review_screen.dart';
import '../../features/subscription_screen/presentation/subscription_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/auth/presentation/screens/forget_password_screen.dart';
import '../../features/auth/presentation/screens/forget_password_otp_screen.dart';

class AppRoutes {
  static int duration = 300;

  static final appRoutes = [

    defaultTransitionPage(name: SplashScreen.routeName, page: () => SplashScreen()),
    // defaultTransitionPage(name: LandingScreen.routeName, page: () => LandingScreen()),
    // defaultTransitionPage(name: OnboardingScreens.routeName, page: () => OnboardingScreens()),
    // defaultTransitionPage(name: SelectRoleScreen.routeName, page: () => SelectRoleScreen()),

    /// Auth screen
    defaultTransitionPage(name: AuthInfoScreen.routeName, page: () => AuthInfoScreen()),
    //defaultTransitionPage(name: PlanSelectionScreen.routeName, page: () => PlanSelectionScreen()),
    defaultTransitionPage(name: SignInScreen.routeName, page: () =>  SignInScreen()),
    defaultTransitionPage(name: SignUpScreen.routeName, page: () =>  SignUpScreen()),
    defaultTransitionPage(name: ForgetPasswordScreen.routeName, page: () => ForgetPasswordScreen()),
    defaultTransitionPage(name: ForgetPasswordOtpScreen.routeName, page: () => ForgetPasswordOtpScreen()),
    defaultTransitionPage(name: ResetPasswordScreen.routeName, page: () => ResetPasswordScreen()),
    defaultTransitionPage(name: ChoreBoardScreen.routeName, page: () =>  ChoreBoardScreen()),
    defaultTransitionPage(name: PropertyInfoScreen.routeName, page: () => PropertyInfoScreen()),
    // defaultTransitionPage(name: AddressSetupScreen.routeName, page: () => AddressSetupScreen()),
    defaultTransitionPage(name: VerifyOtpScreen.routeName, page: () => VerifyOtpScreen()),

    dynamicArgumentPage(
      name: RoomTaskScreen.routeName,
      pageBuilder: (args) => RoomTaskScreen(roomId: args),
    ),
    // defaultTransitionPage(name: RoomTaskScreen.routeName, page: () =>  RoomTaskScreen()),
    defaultTransitionPage(name: WattSaveScreen.routeName, page: () => WattSaveScreen()),
    defaultTransitionPage(name: DashboardScreen.routeName, page: () => DashboardScreen()),
    defaultTransitionPage(name: TheVaultScreen.routeName, page: () => TheVaultScreen()),
    defaultTransitionPage(name: EquityInsightScreen.routeName, page: () => EquityInsightScreen()),
    defaultTransitionPage(name: HomeScopeScreen.routeName, page: () => HomeScopeScreen()),

    dynamicArgumentPage(
      name: HomeScopeProjectDetails.routeName,
      pageBuilder: (args) => HomeScopeProjectDetails(projectId: args),
    ),

    // defaultTransitionPage(name: HomeScopeProjectDetails.routeName, page: () => HomeScopeProjectDetails()),
    defaultTransitionPage(name: FamilyFlowCalendarStyleScreen.routeName, page: () => FamilyFlowCalendarStyleScreen()),
    defaultTransitionPage(name: CommunityScreen.routeName, page: () => CommunityScreen()),
    defaultTransitionPage(name: GetSupportScreen.routeName, page: () => GetSupportScreen()),
    defaultTransitionPage(name: SettingsScreen.routeName, page: () => SettingsScreen()),
    defaultTransitionPage(name: SubscriptionScreen.routeName, page: () => SubscriptionScreen()),
    defaultTransitionPage(name: SubscriptionReviewScreen.routeName, page: () => SubscriptionReviewScreen()),


    // read more screen
    dynamicArgumentPage(
      name: ReadMoreScreen.routeName,
      pageBuilder: (args) => ReadMoreScreen(
        article: args["article"],
        index: args["index"],
        isFeature: args["isFeature"] ?? false,
      ),
    ),






  ];
}




//
GetPage defaultTransitionPage({
  required String name,
  required GetPageBuilder page,
}) {
  return GetPage(
    name: name,
    page: page,
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}

// for argument pass route
GetPage dynamicArgumentPage({
  required String name,
  required Widget Function(dynamic args) pageBuilder,
}) {
  return GetPage(
    name: name,
    page: () => pageBuilder(Get.arguments),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}
