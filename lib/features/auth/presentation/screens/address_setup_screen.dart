

// class AddressSetupScreen extends StatelessWidget {
//   static const String routeName = '/address_setup';
//
//   AddressSetupScreen({super.key});
//   final controller = Get.find<SignUpController>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Stack(
//           children: [
//             const GradientContainer(),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 50.h),
//                 IconButton(
//                   onPressed: () => Get.back(),
//                   icon: Icon(Icons.arrow_back_ios_new_rounded,
//                       color: AppColors.whiteColor, size: 20.sp),
//                 ),
//                 Center(
//                     child: Image.asset(AppImages.logo, height: 60.h, width: 150.w,)
//                 ),
//                 SizedBox(height: 50.h),
//                 Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: AppColors.whiteColor,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(20.r),
//                       topRight: Radius.circular(20.r),
//                     ),
//                   ),
//                   padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                   child: Column(
//                     children: [
//                       SizedBox(height: 16.h),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text('Address Setup',
//                               style: AppTextStyle.heading34()),
//                         ],
//                       ),
//                       SizedBox(height: 10.h),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             'Tell us about your home',
//                             style: AppTextStyle.body14(color: AppColors.ashGray),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 8.h),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(height: 30.h),
//
//                           label("Home Information", big: true),
//                           label("House Name"),
//                           SizedBox(height: 10.h),
//                           CustomTextField(
//                             hintText: "Enter house name",
//                             controller: controller.houseNameController,
//                             height: 52.h,
//                             onChanged: (val) => controller.fetchAddressSuggestions(val),
//                           ),
//                           Obx(() => controller.addressSuggestions.isNotEmpty
//                               ? Container(
//                             constraints: BoxConstraints(maxHeight: 200.h),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.1),
//                                   blurRadius: 4,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: ListView.builder(
//                               shrinkWrap: true,
//                               itemCount: controller.addressSuggestions.length,
//                               itemBuilder: (context, index) {
//                                 final suggestion = controller.addressSuggestions[index];
//                                 return ListTile(
//                                   title: Text(suggestion['label'] ?? ""),
//                                   onTap: () {
//                                     controller.selectAddress(suggestion);
//                                   },
//                                 );
//                               },
//                             ),
//                           )
//                               : const SizedBox.shrink()),
//                           SizedBox(height: 18.h),
//                           label("Street Address"),
//                           SizedBox(height: 10.h),
//                           CustomTextField(
//                             hintText: "Enter street address",
//                             controller: controller.addressController,
//                             height: 52.h,
//                             onChanged: (val) => controller.fetchAddressSuggestions(val),
//                           ),
//                           Obx(() => controller.addressSuggestions.isNotEmpty
//                               ? Container(
//                             constraints: BoxConstraints(maxHeight: 200.h),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.1),
//                                   blurRadius: 4,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: ListView.builder(
//                               shrinkWrap: true,
//                               itemCount: controller.addressSuggestions.length,
//                               itemBuilder: (context, index) {
//                                 final suggestion = controller.addressSuggestions[index];
//                                 return ListTile(
//                                   title: Text(suggestion['label'] ?? ""),
//                                   onTap: () {
//                                     controller.selectAddress(suggestion);
//                                   },
//                                 );
//                               },
//                             ),
//                           )
//                               : const SizedBox.shrink()),
//                           SizedBox(height: 18.h),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     label("Country"),
//                                     SizedBox(height: 10.h),
//                                     Obx(() => CustomDropdownField(
//                                       items: controller.countries,
//                                       hintText: "Select Country",
//                                       height: 52.h,
//                                       value: controller.selectedCountry.value.isEmpty ? null : controller.selectedCountry.value,
//                                       onChanged: (val) {
//                                         controller.selectedCountry.value = val ?? "";
//                                         controller.countryController.text = val ?? "";
//                                       },
//                                     )),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(width: 12.w),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     label("City"),
//                                     SizedBox(height: 10.h),
//                                     Obx(() => CustomDropdownField(
//                                       items: controller.cities,
//                                       hintText: "Select City",
//                                       height: 52.h,
//                                       value: controller.selectedCity.value.isEmpty ? null : controller.selectedCity.value,
//                                       onChanged: (val) {
//                                         controller.selectedCity.value = val ?? "";
//                                         controller.cityController.text = val ?? "";
//                                       },
//                                     )),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           SizedBox(height: 18.h),
//                           label("Property Value"),
//                           SizedBox(height: 10.h),
//                           CustomTextField(
//                             hintText: "Enter property value",
//                             controller: controller.propertyValueController,
//                             height: 52.h,
//                             keyboardType: TextInputType.number,
//                           ),
//                           SizedBox(height: 38.h),
//
//                           // Note: Subscription Review removed as per user request for this screen
//
//                           // Checkbox 1
//                           Obx(() => Row(
//                             children: [
//                               Checkbox(
//                                 value: controller.isAgreeChecked.value,
//                                 onChanged: (v) =>
//                                 controller.isAgreeChecked.value = v!,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(2)),
//                                 side: const BorderSide(
//                                     color: Color(0xffd9d9d9), width: 2),
//                                 checkColor: Colors.white,
//                                 activeColor: const Color(0xffBF816C),
//                               ),
//                               Expanded(
//                                 child: Text(
//                                   "I agree to the Terms of Service and Privacy Policy",
//                                   style: AppTextStyle.style(
//                                     fontSize: 14.sp,
//                                     fontWeight: FontWeight.w400,
//                                     color: const Color(0xff121212),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )),
//
//                           SizedBox(height: 30.h),
//                           Obx(() {
//                             if (controller.isLoading.value) {
//                               return const Center(child: CircularProgressIndicator());
//                             }
//                             return CustomElevatedButton(
//                                 onPressed: () async {
//                                   if (!controller.isAgreeChecked.value) {
//                                     Get.snackbar("Agreement", "Please agree to the terms and privacy policy",
//                                         backgroundColor: Colors.redAccent, colorText: Colors.white);
//                                   } else {
//                                     // Custom handler for Address Setup Screen
//                                     await controller.savePropertyInfoAndLogin();
//                                   }
//                                 },
//                                 text: 'Complete Setup');
//                           }),
//
//                           SizedBox(height: 30.h),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget label(String text, {bool big = false}) => Text(
//     text,
//     style: AppTextStyle.style(
//       fontSize: big ? 18.sp : 12.sp,
//       fontWeight: big ? FontWeight.w500 : FontWeight.w700,
//       color: const Color(0xff121212),
//     ),
//   );
// }
