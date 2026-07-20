


// class PlanSelectionScreen extends StatelessWidget {
//   static const String routeName = '/plan_selection';
//   PlanSelectionScreen({super.key});
//
//   final signUpController = Get.find<SignUpController>();
//   final RxString selectedType = 'monthly'.obs;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffa0b188),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 25.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 10.h),
//                 Text(
//                   "Select Your Plan",
//                   style: AppTextStyle.style(
//                     fontSize: 30.sp,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.whiteColor,
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//                 Text(
//                   "Get access to all our home management tools and start saving money today",
//                   textAlign: TextAlign.center,
//                   style: AppTextStyle.style(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w400,
//                     color: AppColors.whiteColor,
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//                 // Toggle Tab
//                 Container(
//                   height: 36.h,
//                   width: 180.w,
//                   decoration: BoxDecoration(
//                     color: const Color(0xff96a580),
//                     borderRadius: BorderRadius.circular(111),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(3.0),
//                     child: Obx(() => Row(
//                       children: [
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () => selectedType.value = 'monthly',
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: selectedType.value == 'monthly' ? Colors.white : Colors.transparent,
//                                 borderRadius: BorderRadius.circular(111),
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   "Monthly",
//                                   style: AppTextStyle.style(
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: selectedType.value == 'monthly' ? const Color(0xff121212) : Colors.white,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () => selectedType.value = 'annually',
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: selectedType.value == 'annually' ? Colors.white : Colors.transparent,
//                                 borderRadius: BorderRadius.circular(111),
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   "Annually",
//                                   style: AppTextStyle.style(
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: selectedType.value == 'annually' ? const Color(0xff121212) : Colors.white,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     )),
//                   ),
//                 ),
//                 SizedBox(height: 32.h),
//                 // Plans List
//                 Obx(() => Column(
//                   children: [
//                     FreeAccessCard(
//                       onFreeAccessTap: () => _onPlanSelected("free_plan"),
//                     ),
//                     SizedBox(height: 20.h),
//                     if (selectedType.value == 'monthly') ...[
//                       MonthSinglePlan(
//                         onSingleMonthTap: () => _onPlanSelected("monthly_single_plan"),
//                       ),
//                       SizedBox(height: 20.h),
//                       MonthFamilyPlan(
//                         onFamilyMonthTap: () => _onPlanSelected("monthly_family_plan"),
//                       ),
//                     ] else ...[
//                       YearSinglePlan(
//                         onSingleYearTap: () => _onPlanSelected("yearly_single_plan"),
//                       ),
//                       SizedBox(height: 20.h),
//                       YearFamilyPlan(
//                         onFamilyYearTap: () => _onPlanSelected("yearly_family_plan"),
//                       ),
//                     ],
//                     SizedBox(height: 40.h),
//                   ],
//                 )),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _onPlanSelected(String planId) async {
//     await signUpController.savePlanId(planId);
//
//     // Check if user is already authenticated
//     final token = await SharedPreferencesClass.getValue(AppConstants.token);
//     if (token != null && token.isNotEmpty) {
//       // Re-trigger state-driven routing to find the next logical step
//       await signUpController.checkUserStatusAndRoute();
//     } else {
//       Get.toNamed(SignUpScreen.routeName);
//     }
//   }
// }
