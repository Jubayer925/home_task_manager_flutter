
import 'package:alexavierhar_flutter/features/home_scope/data/model/home_scope_project_details_model.dart';
import 'package:flutter/material.dart' hide Material;
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/home_scope_create_new_controller.dart';

class MaterialsContainer extends StatelessWidget {
  final List<Material>? materials;
  final HomeScopeCreateNewController controller;
  const MaterialsContainer({super.key, required this.materials,required this.controller});

  @override
  Widget build(BuildContext context) {
    if (materials == null || materials!.isEmpty) return SizedBox();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
        border: Border.all(width: 1, color: Color(0xffebe7e5)),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: materials!.length,
        itemBuilder: (context, index) {
          final material = materials![index];

          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border(
                bottom: BorderSide(
                  width: 1,
                  color: index == materials!.length - 1 ? Colors.transparent : Color(0xffe0e0e0),
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                //  STATUS TOGGLE HERE
                                controller.toggleStatus(
                                  id: material.id ?? 0,
                                  type: 'material',
                                );

                                print("============= Material status : ${material.status} ============");
                              },
                              child: Image.asset(
                                material.status == "delivered" ? AppImages.ck : AppImages.unck,
                                height: 18.h,
                                width: 18.w,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                material.materialName ?? "N/A",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  decoration: material.status == "delivered"
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff121212),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Row(
                        children: [
                          Text(
                            material.cost != null ? "£${material.cost}" : "",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff717171),
                            ),
                          ),

                          SizedBox(width: 10.w),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: material.status == "delivered"
                                  ? Color(0xffedf1e7)
                                  : Color(0xfffaede0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              child: Text(
                                material.status ?? "",
                                style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: material.status == "delivered"
                                      ? Color(0xff6f913d)
                                      : Color(0xffDB6E00),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 12.h),
                  if (material.description != null && material.description!.isNotEmpty)
                    Text(
                      material.description!,
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff717171),
                        decoration: material.status == "delivered"
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    // Text(
                    //   material.description!,
                    //   style: AppTextStyle.style(
                    //     fontSize: 12.sp,
                    //     fontWeight: FontWeight.w400,
                    //     color: Color(0xff717171),
                    //   ),
                    // ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
