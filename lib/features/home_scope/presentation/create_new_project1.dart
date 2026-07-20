

import 'dart:developer';

import 'package:alexavierhar_flutter/features/home_scope/controller/home_scope_create_new_controller.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/custom_info_widget.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_constants/app_info_text.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'create_new_project2.dart';


class CreateNewProject1 extends StatefulWidget {
  const CreateNewProject1({super.key});

  @override
  State<CreateNewProject1> createState() => _CreateNewProject1State();
}

class _CreateNewProject1State extends State<CreateNewProject1> {

  final HomeScopeCreateNewController homeScopeCreateNewController = Get.find<HomeScopeCreateNewController>();


  @override
  Widget build(BuildContext context) {

    String value = homeScopeCreateNewController.budgetController.text;
    String withoutComma = value.replaceAll(",", "");
    String formatted = NumberFormat('#,###').format(int.tryParse(withoutComma) ?? 0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Create New Project",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff121212),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        AppImages.crossSvg,
                        height: 24.h,
                        width: 24.h,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25.h),
                Row(
                  children: [
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 4.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: Color(0xff121212)
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Details",
                          style: AppTextStyle.style(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff121212),
                          ),
                        ),
                      ],
                    )),
                    SizedBox(width: 10.w),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 4.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: Color(0xffd9d9d9)
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Key Tasks",
                          style: AppTextStyle.style(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff717171),
                          ),
                        ),
                      ],
                    )),
                    SizedBox(width: 10.w),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 4.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: Color(0xffd9d9d9)
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Materials",
                          style: AppTextStyle.style(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff717171),
                          ),
                        ),
                      ],
                    ))
                  ],
                ),
                SizedBox(height: 30.h),


                /// ========================================================
                //================ Main Function Start In here =================
                ///=============================================================

                /// ----------Project Name -----------
                Text("Project Name", style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff121212)),),
                SizedBox(height: 12.h),
                CustomTextField(
                  hintText: "e.g. Bathroom Refurbishment",
                  controller: homeScopeCreateNewController.projectNameController,
                  onChanged: (_){
                    if (homeScopeCreateNewController.projectNameError.value.isNotEmpty) {
                      homeScopeCreateNewController.projectNameError.value = "";
                    }
                  },
                  height: 48.h,
                ),
                Obx(() => homeScopeCreateNewController.projectNameError.value.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        homeScopeCreateNewController.projectNameError.value,
                        style: TextStyle(color: Colors.red, fontSize: 11.sp),
                      ),
                    ),),

                SizedBox(height: 20.h),

                /// ----------budget Name -----------

                Row(
                  children: [
                    Text(
                      "Budget",
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(width:8.w ,),
                    CustomInfoWidget(
                        text: InfoTextName.budget, offset:Offset(-60, 20),
                    ),

                  ],
                ),


                SizedBox(height: 12.h),
                CustomTextField(
                  hintText: "5,000",
                  controller: homeScopeCreateNewController.budgetController,
                  onChanged: (value){
                    if (homeScopeCreateNewController.budgetError.value.isNotEmpty) {
                      homeScopeCreateNewController.budgetError.value = "";
                    }

                    // Remove all commas
                    String newValue = value.replaceAll(",", "");

                    if (newValue.isEmpty) return;

                    // Format with commas
                    final formattedValue = NumberFormat('#,###').format(int.parse(newValue));

                    // Update controller without cursor jump
                    homeScopeCreateNewController.budgetController
                      ..text = formattedValue
                      ..selection = TextSelection.collapsed(offset: formattedValue.length);

                  },
                  height: 48.h,
                  leftIcon: Text(
                    "\£",
                    style: TextStyle(
                      color: AppColors.c979797,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Obx(() => homeScopeCreateNewController.budgetError.value.isEmpty
                    ? SizedBox.shrink()
                    : Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Text(
                    homeScopeCreateNewController.budgetError.value,
                    style: TextStyle(color: Colors.red, fontSize: 11.sp),
                  ),
                ),),



                SizedBox(height: 20.h),
                Container(height: 1.h,width: double.infinity,color: Color(0xfff1f1f1),),
                SizedBox(height: 25.h),


                /// =========================Milestone =========================
                Row(

                  children: [
                    Text(
                      "Milestone",
                      style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff121212)),
                    ),
                    SizedBox(width: 8.w,),
                    CustomInfoWidget(
                      text: InfoTextName.milestone, offset:Offset(-20, 20),
                    ),

                  ],
                ),
                SizedBox(height: 12.h),


                /// ==========Milestone list====
                Obx(()=>ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  separatorBuilder: (BuildContext context, int index)=>SizedBox(height: 10.h,),
                  shrinkWrap: true,
                  itemCount: homeScopeCreateNewController.milesStones.length,
                  itemBuilder: (context, index) {
                    final item = homeScopeCreateNewController.milesStones[index];
                    final formattedStartDate = formatDate(item.startDate);
                    // final formattedEndDate = formatDate(item.endDate);
                    return Container(
                      decoration: BoxDecoration(
                          color: Color(0xfff3f3f3),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Color(0xffe6e6e6), width: 1)),
                      child: Padding(
                        padding:  EdgeInsets.only(top: 12.h,left: 12.w,right: 12.w),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.milestoneDescription,
                                        style: AppTextStyle.style(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff121212)),
                                      ),
                                      SizedBox(
                                        height: 4.h,
                                      ),
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppImages.calendarIcon,
                                            height: 16.h,
                                            width: 16.w,
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          Text(
                                            "$formattedStartDate",
                                            // "$formattedStartDate - $formattedEndDate",
                                            style: AppTextStyle.style(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xff6c6c6c)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),

                                GestureDetector(
                                  onTap: (){
                                   homeScopeCreateNewController.removeMilestone(index);
                                  },
                                  child: SvgPicture.asset(
                                    AppImages.crossDelete,
                                    height: 20.h,
                                    width: 20.w,
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Container(
                              color: Color(0xfff1f1f1),
                              height: 1,
                              width: double.infinity,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),),


                SizedBox(height: 12.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //
                    CustomTextField(
                      hintText: "Milestone description...",
                      controller: homeScopeCreateNewController.descriptionController,
                      onChanged: (_){
                        if (homeScopeCreateNewController.milestoneDescriptionError.value.isNotEmpty) {
                          homeScopeCreateNewController.milestoneDescriptionError.value = "";
                        }
                      },
                      height: 40.h,
                    ),
                    Obx(() => homeScopeCreateNewController.milestoneDescriptionError.value.isEmpty
                        ? SizedBox.shrink()
                        : Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        homeScopeCreateNewController.milestoneDescriptionError.value,
                        style: TextStyle(color: Colors.red, fontSize: 11.sp),
                      ),
                    ),),
                    SizedBox(
                      height: 12.h,
                    ),

                    CustomTextField(
                      controller: homeScopeCreateNewController.startCreateDateController,
                      read: true,
                      rightIcon: SvgPicture.asset(AppImages.calendarIcon,height: 20.h, width: 20.w),
                      onChanged: (_){
                        homeScopeCreateNewController.startTimeError.value = '';
                        // if (homeScopeCreateNewController.startTimeError.value.isNotEmpty) {
                        //   homeScopeCreateNewController.startTimeError.value = "";
                        // }
                      },
                      onRightTap: ()  {
                        FocusScope.of(context).unfocus();
                        homeScopeCreateNewController.pickStartDate(context);
                      },
                      hintText: "DD/MM/YYYY",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    Obx(() => homeScopeCreateNewController.startTimeError.value.isEmpty
                        ? SizedBox.shrink()
                        : Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        homeScopeCreateNewController.startTimeError.value,
                        style: TextStyle(color: Colors.red, fontSize: 11.sp),
                      ),
                    ),),
                    SizedBox(
                      height: 12.h,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: (){
                               homeScopeCreateNewController.removeAllMilestone();
                               Navigator.pop(context);
                            }  ,
                            child: Container(
                              height: 35.h,
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Color(0xff121212))),
                              child: Center(
                                child: Text(
                                  "Cancel",
                                  style: AppTextStyle.style(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff121212)),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: CustomElevatedButton(
                              height: 35.h,
                              onPressed: () {
                                log('Called the add now button');
                                homeScopeCreateNewController.addMilestone();
                              },
                              backgroundColor: Color(0xff121212),
                              text: "Add Now"),
                        )
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 25.h),
                Container(height: 1.h,width: double.infinity,color: Color(0xfff1f1f1),),
                SizedBox(height: 25.h),



                ///========================total budget=========================
                Container(
                  height: 83.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Color(0xfff6edea),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Color(0xffe9e1de), width: 1)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                    Text(
                    "£$formatted",
                    style: AppTextStyle.style(fontSize: 24.sp, fontWeight: FontWeight.w600, color: Color(0xff121212)),),

                      // Text(
                      //   "£${homeScopeCreateNewController.budgetController.text}",
                      //   style: AppTextStyle.style(
                      //       fontSize: 24.sp,
                      //       fontWeight: FontWeight.w600,
                      //       color: Color(0xff121212)),
                      // ),

                      SizedBox(
                        height: 6.h,
                      ),
                      Text(
                        "Total Budget",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.h),

                /// BUTTON
                CustomElevatedButton(
                  onPressed: () {
                    if(homeScopeCreateNewController.validateFields()){
                      showDialog(
                        context: context,
                        builder: (context) =>  CreateNewProject2(),
                      );

                    }

                  },
                  text: 'Continue to Add Tasks',
                  height: 36.h,
                ),
                SizedBox(height: 5.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}






String formatDate(DateTime date) {
  const months = [
    "", "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December"
  ];

  String day = date.day.toString().padLeft(2, '0');
  String month = months[date.month];
  String year = date.year.toString();

  return "$day $month, $year";
}
