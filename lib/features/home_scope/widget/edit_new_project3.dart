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

class EditNewProject3 extends StatefulWidget {
  final int projectId;
  const EditNewProject3({super.key, required this.projectId});

  @override
  State<EditNewProject3> createState() => _EditNewProject3State();
}

class _EditNewProject3State extends State<EditNewProject3> {
  final HomeScopeCreateNewController materialController = Get.find<HomeScopeCreateNewController>();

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
                      "Edit Project",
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
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          "Materials",
                          style: AppTextStyle.style(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff121212),
                          ),
                        ),
                      ],
                    ))
                  ],
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Materials/Equipments Needed",
                      style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff121212)),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),


                /// -------------------------------------------------------------
                //       All Keys Tasks  function start here
                ///-------------------------------------------------------------

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    //--------------- Material name  ----------------
                    CustomTextField(
                      hintText: "Materials Name",
                      controller: materialController.materialsNameController,
                      onChanged: (_){
                        if (materialController.materialsNameError.value.isNotEmpty) {
                          materialController.materialsNameError.value = "";
                        }
                      },
                      height: 40.h,
                    ),
                    Obx(() =>materialController.materialsNameError.value.isEmpty
                        ? SizedBox.shrink()
                        : Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        materialController.materialsNameError.value,
                        style: TextStyle(color: Colors.red, fontSize: 11.sp),
                      ),
                    ),),
                    SizedBox(
                      height: 12.h,
                    ),



                    //--------------- Material Description  --------------------
                    CustomTextField(
                      hintText: "Material description...",
                      controller: materialController.materialsDescriptionController,
                      onChanged: (_){
                        if (materialController.materialDescriptionError.value.isNotEmpty) {
                          materialController.materialDescriptionError.value = "";
                        }
                      },
                      height: 40.h,
                    ),
                    Obx(() =>materialController.materialDescriptionError.value.isEmpty
                        ? SizedBox.shrink()
                        : Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        materialController.materialDescriptionError.value,
                        style: TextStyle(color: Colors.red, fontSize: 11.sp),
                      ),
                    ),),

                    SizedBox(
                      height: 12.h,
                    ),


                    //--------------- Add Cost  --------------------
                    Obx(() => Row(
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                                onTap: () {
                                  materialController.materialsCheckType.value == "yes"
                                      ? materialController.materialType('no')
                                      : materialController.materialType("yes");
                                },
                                child: Image.asset(
                                  materialController.materialsCheckType.value == "yes"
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

                        // Input field cost
                        materialController.materialsCheckType.value == "yes"
                            ? Expanded(
                          child: CustomTextField(
                            hintText: "e.g. 5,000",
                            controller: materialController.materialsNCostController,
                            onChanged: (value){
                               if (materialController.materialsCostError.value.isNotEmpty) {
                                 materialController.materialsCostError.value = "";
                               }
                               String text = value.replaceAll(',', '');
                               if (text.isEmpty) return;
                               final parts = text.split('.');
                               String integerPart = parts[0];
                               String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';
                               if (integerPart.isEmpty) return;
                               try {
                                 final double val = double.parse(integerPart);
                                 final formattedValue = NumberFormat('#,###').format(val) + decimalPart;
                                 materialController.materialsNCostController
                                   ..text = formattedValue
                                   ..selection = TextSelection.collapsed(offset: formattedValue.length);
                               } catch (e) {}
                            },
                            height: 40.h,
                          ),
                        )
                            : SizedBox.shrink()
                      ],
                    )),
                    Obx(() =>materialController.materialsCostError.value.isEmpty
                        ? SizedBox.shrink()
                        : Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Text(
                        materialController.materialsCostError.value,
                        style: TextStyle(color: Colors.red, fontSize: 11.sp),
                      ),
                    ),),


                    SizedBox(
                      height: 25.h,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: (){
                              materialController.clearMaterial();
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
                          child: Obx(
                                () => CustomElevatedButton(
                              height: 35.h,
                              onPressed: () {
                                if (materialController
                                    .editingMaterialIndex.value !=
                                    -1) {
                                  materialController.updateMaterial();
                                } else {
                                  materialController.addMaterials();
                                }
                              },
                              backgroundColor: const Color(0xff121212),
                              text: materialController
                                  .editingMaterialIndex.value !=
                                  -1
                                  ? "Update Now"
                                  : "Add Now",
                            ),
                          ),
                        ),
                      ],
                    ),

                  ],
                ),


                SizedBox(height: 20.h),
                Divider(color: Color(0xfff1f1f1)),
                SizedBox(height: 25.h),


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
                      itemCount: materialController.materialsList.length,
                      itemBuilder: (context, index) {
                        final material = materialController.materialsList[index];
                        return GestureDetector(
                          onTap: (){
                            materialController.setMaterialForEdit(index);
                          },

                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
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
                                            "${material.materialsName} - £${NumberFormat("#,##0").format(material.materialsCost)}",
                                            style: AppTextStyle.style(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xff121212)),
                                          ),
                                          SizedBox(
                                            height: 4.h,
                                          ),
                                          Text(
                                           material.materialsDescription.isEmpty ? "No description" : material.materialsDescription,
                                            style: AppTextStyle.style(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xff6c6c6c)),
                                          ),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Container(
                                            color: Color(0xffe0e0e0),
                                            height: 1,
                                            width: double.infinity,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),

                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppImages.editIcon,
                                          height: 16.h,
                                          width: 20.w,
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        GestureDetector(
                                          onTap:(){
                                            materialController.removeMaterialByIndex(index);
                                          },
                                          child: SvgPicture.asset(
                                            AppImages.crossDelete,
                                            height: 20.h,
                                            width: 20.w,
                                          ),
                                        ),
                                      ],
                                    )



                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )),
                  ),
                ),


                SizedBox(height: 30.h),


                //total cost
                Obx(() =>  Container(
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
                        "£${NumberFormat("#,##0.00").format(materialController.totalMaterialCost)}",
                        style: AppTextStyle.style(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff121212)),
                      ),
                      SizedBox(
                        height: 6.h,
                      ),
                      Text(
                        "Total materials cost",
                        style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                ),),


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
                      child: Obx(() => CustomElevatedButton(
                        onPressed: materialController.isLoadingEditProject.value
                            ? () {} // Empty function instead of null
                            : () {
                          final rawBudget = materialController.budgetController.text.replaceAll(',', '');
                          final budget = int.tryParse(rawBudget) ?? 0;

                          materialController.updateProjectData(
                            projectId: widget.projectId,
                            title: materialController.projectNameController.text.trim(),
                            budget: budget,
                            milestones: materialController.milesStones.toList(),
                            tasks: materialController.keyTaskList.toList(),
                            materials: materialController.materialsList.toList(),
                          ).then((success) {
                            if (success == true && mounted) {
                              Navigator.pop(context); // Close EditNewProject3
                              Navigator.pop(context); // Close EditNewProject2
                              Navigator.pop(context);
                              // Navigator.pop(context, true); // Close EditNewProject
                            }
                          });
                        },
                        text: materialController.isLoadingEditProject.value
                            ? 'Updating...'
                            : 'Update Project Plan',
                        height: 36.h,
                        backgroundColor: materialController.isLoadingEditProject.value
                            ? Colors.grey // Visual feedback for disabled state
                            : Color(0xff121212),
                      )),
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
