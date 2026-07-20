import 'package:alexavierhar_flutter/common/widgets/custom_snackber.dart';
import 'package:alexavierhar_flutter/features/home_scope/presentation/create_new_project1.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';
import '../controller/home_scope_create_new_controller.dart';
import 'create_new_project3.dart';

class CreateNewProject2 extends StatefulWidget {
  const CreateNewProject2({super.key});

  @override
  State<CreateNewProject2> createState() => _CreateNewProject2State();
}

final HomeScopeCreateNewController controller = Get.find<HomeScopeCreateNewController>();


class _CreateNewProject2State extends State<CreateNewProject2> {


  @override
  Widget build(BuildContext context) {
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
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Key Tasks",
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
               
               
               /// -------------------------------------------------------------
                //  All Keys Tasks  function start here
                ///-------------------------------------------------------------
                Container(
                 decoration: BoxDecoration(
                   border: Border.all(color: Color(0XFFBF816C).withValues(alpha: 0.22),width: 2),
                   borderRadius: BorderRadius.circular(8.r)
                 ),
                 child: Padding(
                   padding:  EdgeInsets.only(left: 15.w,right: 15.w,top: 15.h,bottom: 15.h),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Text(
                             "All Key Tasks",
                             style: AppTextStyle.style(
                                 fontSize: 14.sp,
                                 fontWeight: FontWeight.w500,
                                 color: Color(0xff121212)),
                           ),
                           // SvgPicture.asset(AppImages.plusSvg, height: 20.h, width: 20.w,)
                         ],
                       ),
                       SizedBox(height: 12.h),
                       CustomTextField(
                         hintText: "Task title...",
                         controller: controller.taskTitleController,
                         onChanged: (_){
                           if (controller.taskTitleError.value.isNotEmpty) {
                             controller.taskTitleError.value = "";
                           }
                         },
                         height: 48.h,
                       ),
                       Obx(() => controller.taskTitleError.value.isEmpty
                           ? SizedBox.shrink()
                           : Padding(
                         padding: EdgeInsets.only(top: 8.h),
                         child: Text(
                           controller.taskTitleError.value,
                           style: TextStyle(color: Colors.red, fontSize: 11.sp),
                         ),
                       ),),
                       SizedBox(height: 12.h),

                       // ================= select the type ====================
                       // Obx(
                       //       () => Row(
                       //     children: [
                       //       Expanded(
                       //         child: GestureDetector(
                       //           onTap: () => controller.selectDocumentType('Key Task'),
                       //           child: Container(
                       //             height: 38.h,
                       //             width: double.infinity,
                       //             decoration: BoxDecoration(
                       //               color:
                       //               controller.selectedDocumentType.value == 'Key Task'
                       //                   ? Color(0xfff1f1f1)
                       //                   : Colors.transparent,
                       //               border: Border.all(
                       //                 width: 1,
                       //                 color: controller.selectedDocumentType.value ==
                       //                     'Key Task'
                       //                     ? Color(0xff121212)
                       //                     : Color(0xffCFDBD5),
                       //               ),
                       //               borderRadius: BorderRadius.circular(8.r),
                       //             ),
                       //             child: Center(
                       //               child: Text(
                       //                 "Key Task",
                       //                 style: AppTextStyle.style(
                       //                     fontSize: 14.sp,
                       //                     fontWeight: FontWeight.w400,
                       //                     color: Color(0xff121212)),
                       //               ),
                       //             ),
                       //           ),
                       //         ),
                       //       ),
                       //       SizedBox(width: 12.w),
                       //       Expanded(
                       //         child: GestureDetector(
                       //           onTap: () =>
                       //               controller.selectDocumentType('Materials'),
                       //           child: Container(
                       //             height: 38.h,
                       //             width: double.infinity,
                       //             decoration: BoxDecoration(
                       //               color: controller.selectedDocumentType.value ==
                       //                   'Materials'
                       //                   ? Color(0xfff1f1f1)
                       //                   : Colors.transparent,
                       //               border: Border.all(
                       //                 width: 1,
                       //                 color: controller.selectedDocumentType.value ==
                       //                     'Materials'
                       //                     ? Color(0xff121212)
                       //                     : Color(0xffCFDBD5),
                       //               ),
                       //               borderRadius: BorderRadius.circular(8.r),
                       //             ),
                       //             child: Center(
                       //               child: Text(
                       //                 "Materials",
                       //                 style: AppTextStyle.style(
                       //                     fontSize: 14.sp,
                       //                     fontWeight: FontWeight.w400,
                       //                     color: Color(0xff121212)),
                       //               ),
                       //             ),
                       //           ),
                       //         ),
                       //       ),
                       //     ],
                       //   ),
                       // ),
                       // SizedBox(height: 18.h),

                       // task description
                       CustomTextField(
                         hintText: "Task description...",
                         controller: controller.taskDescriptionController,
                         onChanged: (_){
                           if (controller.taskDescriptionError.value.isNotEmpty) {
                             controller.taskDescriptionError.value = "";
                           }
                         },
                         height: 60.h,
                       ),
                       Obx(() => controller.taskDescriptionError.value.isEmpty
                           ? SizedBox.shrink()
                           : Padding(
                         padding: EdgeInsets.only(top: 8.h),
                         child: Text(
                           controller.taskDescriptionError.value,
                           style: TextStyle(color: Colors.red, fontSize: 11.sp),
                         ),
                       ),),
                       SizedBox(height: 12.h),




                       //===================Start Date =========================
                       Text(
                         "Start Date",
                         style: AppTextStyle.style(
                             fontSize: 12.sp,
                             fontWeight: FontWeight.w500,
                             color: Color(0xff121212)),
                       ),
                       SizedBox(
                         height: 5.h,
                       ),
                       CustomTextField(
                         controller: controller.startDateController,
                         read:true,
                         onChanged: (_){
                           if (controller.taskStartDateError.value.isNotEmpty) {
                             controller.taskStartDateError.value = "";
                           }
                         },
                         rightIcon: SvgPicture.asset(AppImages.calendarIcon,
                             height: 20.h, width: 20.w),
                         onRightTap: () async {
                           FocusScope.of(context).requestFocus(FocusNode());
                           DateTime? pickedDate = await showDatePicker(
                             context: context,
                             initialDate: DateTime.now(),
                             firstDate: DateTime.now(),
                             lastDate: DateTime(2100),
                           );
                           if (pickedDate != null) {
                             controller. startDateController.text =
                             "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";

                             // CLEAR ERROR AFTER PICKING
                             controller.taskStartDateError.value = "";

                           }
                         },
                         hintText: "DD/MM/YYYY",
                         fieldColor: Colors.transparent,
                         borderColor: Color(0xffebebeb),
                         height: 45.h,
                       ),
                       Obx(() => controller.taskStartDateError.value.isEmpty
                           ? SizedBox.shrink()
                           : Padding(
                         padding: EdgeInsets.only(top: 8.h),
                         child: Text(
                           controller.taskStartDateError.value,
                           style: TextStyle(color: Colors.red, fontSize: 11.sp),
                         ),
                       ),),


                       SizedBox(height: 10.h),

                       //===================End Date ===========================
                       Text(
                         "End Date",
                         style: AppTextStyle.style(
                             fontSize: 12.sp,
                             fontWeight: FontWeight.w400,
                             color: Color(0xff121212)),
                       ),
                       SizedBox(
                         height: 5.h,
                       ),
                       CustomTextField(
                         controller: controller.endDateController,
                         read: true,
                         rightIcon: SvgPicture.asset(AppImages.calendarIcon,
                             height: 20.h, width: 20.w),
                         onChanged: (_){
                           if (controller.taskEndTimeError.value.isNotEmpty) {
                             controller.taskEndTimeError.value = "";
                           }
                         },
                         onRightTap: () async {
                           FocusScope.of(context).requestFocus(FocusNode());
                           DateTime? pickedDate = await showDatePicker(
                             context: context,
                             initialDate: DateTime.now(),
                             firstDate: DateTime(2000),
                             lastDate: DateTime(2100),
                           );
                           if (pickedDate != null) {
                             controller.endDateController.text =
                             "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                             controller..taskEndTimeError.value = "";
                           }
                         },
                         hintText: "DD/MM/YYYY",
                         fieldColor: Colors.transparent,
                         borderColor: Color(0xffebebeb),
                         height: 45.h,
                       ),
                       Obx(() => controller.taskEndTimeError.value.isEmpty
                           ? SizedBox.shrink()
                           : Padding(
                         padding: EdgeInsets.only(top: 8.h),
                         child: Text(
                           controller.taskEndTimeError.value,
                           style: TextStyle(color: Colors.red, fontSize: 11.sp),
                         ),
                       ),),
                       SizedBox(height: 12.h),

                       //=================== Add Cost===========================
                       Obx(() => Row(
                         children: [
                           Row(
                             children: [
                               GestureDetector(
                                   onTap: () {
                                     controller.checkType.value == "yes"
                                         ? controller.checkdType('no')
                                         : controller.checkdType("yes");
                                   },
                                   child: Image.asset(
                                     controller.checkType.value == "yes"
                                         ? AppImages.ck
                                         : AppImages.unck,
                                     height: 18.h,
                                     width: 18.w,
                                   )),
                               SizedBox(
                                 width: 8.w,
                               ),
                               Text(
                                 "Add cost",
                                 style: AppTextStyle.style(
                                     fontSize: 12.sp,
                                     fontWeight: FontWeight.w400,
                                     color: Color(0xff121212)),
                               ),
                             ],
                           ),
                           SizedBox(
                             width: 20.w,
                           ),
                           controller.checkType.value == "yes"
                               ? Expanded(
                             child: Row(
                               children: [
                                 Text(
                                   "£",
                                   style: AppTextStyle.style(
                                       fontSize: 12.sp,
                                       fontWeight: FontWeight.w400,
                                       color: Color(0xff121212)),
                                 ),
                                 SizedBox(
                                   width: 10.w,
                                 ),

                                 Expanded(
                                   child: SizedBox(
                                     height: 40.h,
                                     child: Center(
                                       child: CustomTextField(
                                         hintText: "550",
                                         controller:controller.costController,
                                         onChanged: (value){
                                           // Remove all commas
                                           String newValue = value.replaceAll(",", "");

                                           if (newValue.isEmpty) return;

                                           // Format with commas
                                           final formattedValue = NumberFormat('#,###').format(int.parse(newValue));

                                           // Update controller without cursor jump
                                           controller.costController
                                             ..text = formattedValue
                                             ..selection = TextSelection.collapsed(offset: formattedValue.length);
                                         },
                                         height: 32.h,
                                       ),
                                     ),
                                   ),
                                 )
                               ],
                             ),
                           )
                               : SizedBox(
                             height: 0,
                             width: 0,
                           )
                         ],
                       )),
                       SizedBox(height: 12.h),

                       Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Expanded(
                             child: GestureDetector(
                               onTap:(){
                                 controller.clearTask();
                               },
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
                                   controller.addTask();
                                 },
                                 backgroundColor: Color(0xff121212),
                                 text: "Add Now"),
                           )
                         ],
                       ),
                     ],
                   ),
                 ),
               ),


                /// ------------------------------------------------------------
                //  All Keys Tasks  function end here
                ///------------------------------------------------------------


                SizedBox(height: 12.h),
                Container(
                  decoration: BoxDecoration(
                      color: Color(0xfff3f3f3),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Color(0xffe6e6e6), width: 1)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Obx(()=>ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: controller.keyTaskList.length,
                      itemBuilder: (context, index) {
                        final task = controller.keyTaskList[index];
                        return Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                        BorderRadius.circular(12)),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      child: Text(
                                        task.type,
                                        style: AppTextStyle.style(
                                            fontSize: 11.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff121212)),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:(){
                                      controller.removeTaskByIndex(index);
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
                                height: 12.h,
                              ),
                              Text(
                                task.taskTitle ,
                                style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff121212)),
                              ),
                              SizedBox(
                                height: 4.h,
                              ),
                              Text(
                                task.description,
                                style: AppTextStyle.style(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff121212)),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    AppImages.calendarIcon,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  SizedBox(
                                    width: 8.w,
                                  ),
                                  Text(
                                    "${formatDate(task.startDate)} - ${formatDate(task.endDate)}",
                                    style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff121212)),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 12.h,
                              ),
                              Container(
                                height: 1.h,
                                width: double.infinity,
                                color: Color(0xffe6e6e6),
                              )
                            ],
                          ),
                        );
                      },
                    )),
                  ),
                ),



                SizedBox(height: 30.h),

                //total cost
                Obx(() {
                  // Explicitly read keyTaskList.length so GetX tracks it
                  // and rebuilds whenever the list changes (including first add)
                  final _ = controller.keyTaskList.length;
                  return Container(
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
                          "£${NumberFormat("#,##0.00").format(controller.totalTaskCost)}",
                          style: AppTextStyle.style(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff121212)),
                        ),
                        SizedBox(
                          height: 6.h,
                        ),
                        Text(
                          "Total tasks cost",
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212)),
                        ),
                      ],
                    ),
                  );
                }),

                SizedBox(height: 15.h),

                /// UPDATE BUTTON
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 35.h,
                        width: 97.h,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Color(0xff121212))),
                        child: Center(
                          child: Text(
                            "Go Back",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff121212)),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w,),
                    Expanded(
                      child: CustomElevatedButton(
                        onPressed: () {
                          if(controller.keyTaskList.isNotEmpty){
                            showDialog(
                              context: context,
                              builder: (context) =>  CreateNewProject3(),
                            );
                          }
                          else{
                            showCustomSnackbar2(message: 'Alert', title: 'At least add one task');
                          }

                        },
                        text: 'Continue to Add Materials',
                        height: 36.h,
                        textStyle: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    ),
                  ],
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
