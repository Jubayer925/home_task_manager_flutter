import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/vault_controller.dart';


class Filtering extends StatelessWidget {
  const Filtering({
    super.key,
    required this.controller,
  });

  final VaultController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => controller.toggleFilter('All'),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: controller.selectedFilter.value == "All"? null : Border.all(width: 1, color: Color(0xffd6d3d0)),
                color: controller.selectedFilter.value == "All"? Color(0xff121212) : Colors.transparent
            ),
            child: Padding(padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4
            ), child: Text(
              "All",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: controller.selectedFilter.value == "All"? Colors.white : Color(0xff6d6b6a)
              ),
            ),),
          ),
        ),
        SizedBox(width: 10.w,),
        GestureDetector(
          onTap: () => controller.toggleFilter('Insurance'),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: controller.selectedFilter.value == "Insurance"? null : Border.all(width: 1, color: Color(0xffd6d3d0)),
                color: controller.selectedFilter.value == "Insurance"? Color(0xff121212) : Colors.transparent
            ),
            child: Padding(padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4
            ), child: Text(
              "Insurance",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: controller.selectedFilter.value == "Insurance"? Colors.white : Color(0xff6d6b6a)
              ),
            ),),
          ),
        ),
        SizedBox(width: 10.w,),
        GestureDetector(
          onTap: () => controller.toggleFilter('Warranty'),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: controller.selectedFilter.value == "Warranty"? null : Border.all(width: 1, color: Color(0xffd6d3d0)),
                color: controller.selectedFilter.value == "Warranty"? Color(0xff121212) : Colors.transparent
            ),
            child: Padding(padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4
            ), child: Text(
              "Warranty",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: controller.selectedFilter.value == "Warranty"? Colors.white : Color(0xff6d6b6a)
              ),
            ),),
          ),
        ),

        SizedBox(width: 10.w,),
        GestureDetector(
          onTap: () => controller.toggleFilter('Other'),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: controller.selectedFilter.value == "Other"? null : Border.all(width: 1, color: Color(0xffd6d3d0)),
                color: controller.selectedFilter.value == "Other"? Color(0xff121212) : Colors.transparent
            ),
            child: Padding(padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4
            ), child: Text(
              "Other",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: controller.selectedFilter.value == "Other"? Colors.white : Color(0xff6d6b6a)
              ),
            ),),
          ),
        ),


      ],
    ));
  }
}
















