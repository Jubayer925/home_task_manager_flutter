class AppConstants {
  static const String appName = 'Orddu';
  static const double appVersion = 1.0;
  // static const AppMode appMode = AppMode.release;
  static const String fontFamily = 'Exo';
  //static const String baseUrl = 'https://alexaviehar320.thesyndicates.team';
  static const String baseUrl = 'https://admin.orddu.co.uk';

  //Authentication
  static const String signIn = '$baseUrl/api/v1/login';
  static const String register = '$baseUrl/api/v1/register';
  static const String verifyOtp = '$baseUrl/api/v1/verify-otp';
  static const String resendOtp = '$baseUrl/api/v1/resend-otp';
  static const String logout = '$baseUrl/api/v1/logout';
  static const String resetPassword = '$baseUrl/api/v1/reset-password';
  static const String forgetPassword = '$baseUrl/api/v1/forget-password';
  // static const String subscribe = '/api/v1/subscribe';
  static const String addressAutocomplete = '$baseUrl/api/v1/address/autocomplete';
  static const String addressDetails = '$baseUrl/api/v1/address/details';
  static const String subscriptionStatusUrl = '$baseUrl/api/v1/user/subscription-status';

  // chore board
  static const String getAllRoomIconUrl = '/api/v1/chores/chores/all';
  static const String assignedPersonUrl = '/api/v1/access/get/user';
  static const String addChoreStoreUrl = '/api/v1/chores/boards/store';
  static const String getAllChoresUrl = '/api/v1/chores';
  static const String getAllChoresTaskViewUrl = '/api/v1/chores/show';
  static const String choreTaskUpdateUrl = '/api/v1/chores/task/update';
  static const String choreUpdateRoomNameUrl = '/api/v1/chores/task/update';
  static const String choreRoomUpdateUrl = '/api/v1/chores/update';
  static  String choreRoomDeleteUrl(dynamic id) => '/api/v1/chores/delete/$id';
  static  String choreTaskDeleteUrl(dynamic id) => '/api/v1/chores/task/$id';
  static const String choreTaskAddUrl = '/api/v1/chores/task/store';
  static const String choreUpdateAndAddTaskUrl = '/api/v1/chores/task/save';
  static String choresCompletedTaskUrl({required dynamic id,}) => '/api/v1/chores/tasks/$id/toggle-complete';





  //family family
  static const String getAllFamilyFlowCategoriesUrl = '/api/v1/family-flow/categories';
  static const String addFamilyFlowTaskUrl = '/api/v1/family-flow';
  static const String getFamilyFlowTaskUrl = '/api/v1/family-flow';
  static const String deleteFamilyFlowTaskUrl = '/api/v1/family-flow/destroy';
  static const String updateFamilyFlowTaskUrl = '/api/v1/family-flow/update';
  static const String toggleFamilyFlowTaskUrl = '/api/v1/family-flow/toggle-status';
  static const String todayTaskUrl = '/api/v1/family-flow/today';
  static const String upcomingTaskUrl = '/api/v1/family-flow/calendarView';

  //the vault
  static const String addVaultDocumentUrl = '/api/v1/document/store';
  static const String getVaultDocumentUrl = '/api/v1/document';
  static const String getVaultNotificationUrl =
      '/api/v1/document/notifications';
  static String removeVaultNotificationUrl(dynamic id) => '/api/v1/document/remove/notifications/$id';
  static String deleteVaultDocumentUrl(dynamic id) => '/api/v1/document/destroy/$id';
  static String updateVaultDocumentUrl(dynamic id) => '/api/v1/document/update/$id';
  static String getEditVaultDocumentUrl(dynamic id) => '/api/v1/document/edit/$id';

  // home scope
  static const String addHomeScopeUrl = '/api/v1/home/store';
  static const String getAllHomeScopeProjectUrl = '/api/v1/home';
  static  String deleteAllHomeScopeProjectUrl(dynamic id) => '/api/v1/home/destroy/$id';
  static const String getAllHomeScopeProjectDetailsUrl = '/api/v1/home/show';

  static String taskUpdateUrl = '/api/v1/home/task/update';
  static const String taskStoreUrl = '/api/v1/home/task/update';



  static const String materialUpdateUrl = '/api/v1/home/material/update';
  static const String materialStoreUrl = '/api/v1/home/material/update';
  static const String homeScopeStatusToggleUrl = '/api/v1/home/status-toggle';
  static String homeScopeUpdateUrl(dynamic id) => '/api/v1/home/update/$id';
  static String deleteHomeScopeTaskUrl(dynamic id) => '/api/v1/home/delete/task/$id';
  static String deleteHomeScopeMaterialUrl(dynamic id) => '/api/v1/home/delete/material/$id';



  // Budget
  static const String addBudgetUrl = '/api/v1/budget/store';
  static const String allBudgetUrl = '/api/v1/budget';
  static  String updateBudgetUrl ({required dynamic id})=> '/api/v1/budget/update/$id';
  static  String budgetOverViewUrl = '/api/v1/home/overall';
  static  String deleteBudgetUrl({required dynamic id}) => '/api/v1/budget/destroy/$id';



  // notification
  static const String notificationUrl = '/api/v1/notification-preferences/save';




  // Form
  static const String categoriesUrl = '/api/v1/articles/categories';
  static const String postCommunityUrl = '/api/v1/articles/store';
  static const String getArticlesUrl = '/api/v1/articles';
  static const String getTopCommunityUrl = '/api/v1/articles/top/community';
  static const String articlesLikeToggleUrl = '/api/v1/articles/like';
  static const String searchArticleUrl = '/api/v1/articles';
  static const String updatePostUrl = '/api/v1/articles/update';
  static const String deletePostUrl = '/api/v1/articles/destroy';
  static String getAllComments(int id) => '/api/v1/articles/get/$id/comments';
  static String addComments(int id) => '/api/v1/articles/articles/$id/comment';
  static String commentReact(int id) => '/api/v1/articles/comments/$id/like';
  static String updateComment(dynamic id) => '/api/v1/articles/comment/$id/update';
  static String deleteComment(dynamic id) => '/api/v1/articles/comment/$id/delete';

  // profile + settings
  static const String getProfileUrl = '/api/v1/profile/me';
  static const String upDateProfileUrl = '/api/v1/profile/infoupdate';
  static const String changePasswordUrl = '/api/v1/profile/change-password';
  static const String fcmTokenUrl = '/api/v1/profile/fcm-token';
  static const String addMemberUrl = '/api/v1/access/add-member';
  static const String accessMemberList = '/api/v1/access/get/user';
  static  String updateMemberAccessList (dynamic userId)=> '/api/v1/access/update/$userId';
  static  String accessList (dynamic userId)=> '/api/v1/access/edit/$userId';
  static  String accessDelete (dynamic userId)=> '/api/v1/access/destroy/$userId';

  // support url
  static const String addSupportUrl = '/api/v1/support/store';

  // watt save url
  static const String wattSaveDashboardUrl = '/api/v1/wattsave1/dashboard';
  static const String addWattSaveUrl = '/api/v1/wattsave1/reading/save';
  // static const String addWattSaveUrl = '/api/v1/wattsave/store';
  static const String energyUsageGraphUrl = '/api/v1/wattsave1/graph-data';
  static const String nextMonthEnergyTargetUrl =
      '/api/v1/wattsave/getnextmonthtarget';
  static const String lastMonthEnergyTargetUrl = '/api/v1/wattsave1/reading/latest';

 // static const String lastMonthElectricityAndGasUpdateUrl = '/api/v1/wattsave/update';
 //  static const String lastMonthElectricityAndGasUpdateUrl = '/api/v1/wattsave/store';

  static const String energyUsageChartUrl = '/api/v1/wattsave1/chartData';
  static const String updateEnergyGoalUrl = '/api/v1/wattsave1/goal/update';

  static const String simpleTipsUrl = '/api/v1/tips';
  static String tipsDismissUrl(int id) => '/api/v1/tips/$id/dismiss';
  static const String energyCardUrl = '/api/v1/wattsave/energyCard';
  static const String revertEstimatedUrl = '/api/v1/wattsave1/goal/revert';


  // Equity Insight
  static const String addMortgageUrl = '/api/v1/mortgage/store';
  static const String updateMortgageUrl = '/api/v1/mortgage/update/';
  static const String getMortgageUrl = '/api/v1/mortgage';
  static const String addSimulatorUrl = '/api/v1/simulator/store';
  static const String getPreviewMortgageUrl = '/api/v1/mortgage/get';
  static const String getPropertySummary = '/api/v1/address/property-summary';


  // Shared Key
  static const String token = 'token';
  static const String userId = 'userId';
  static const String onBoardingSkip = 'on_boarding_skip';
  static const String langSkip = 'lang_skip';
  static const String guestId = 'guest_id';
  static const String fcmToken = 'fcmToken';
  static const String deviceId = 'deviceId';
  static const String selectedPlanId = 'selected_plan_id';
  static const String isVerified = 'is_verified';
  static const String isPropertyCompleted = 'is_property_completed';
  static const String isSubscribed = 'is_subscribed';
  static const String userRole = 'role';
  static const String parentId = 'parent_id';
}

