import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';



class DocumentList extends StatelessWidget {
  const DocumentList({super.key,});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 4,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.documentSvg,
                            height: 34.h,
                            width: 34.w,
                          ),
                          SizedBox(width: 12.w),
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Home Insurance",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff121212),
                                ),
                              ),
                              Text(
                                "Active",
                                style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff00B612),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xffeaeaea),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 3),
                          child: Text(
                            "Expires on Dec 13, 24",
                            style: AppTextStyle.style(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff121212),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Container(
                    height: 1.h,
                    width: double.infinity,
                    color: const Color(0xffececec),
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Expiry",
                        style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                      Text(
                        "30 Days Remaining",
                        style: AppTextStyle.style(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Product",
                        style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                      Text(
                        "LG Refrigerator",
                        style: AppTextStyle.style(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Coverage",
                        style: AppTextStyle.style(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                      Text(
                        "Full Home Protection",
                        style: AppTextStyle.style(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff121212),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
