

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../../util/app_constants/app_constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../util/app_images/app_images.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String role;
  final String imagePath;

  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipOval(
          child: imagePath.startsWith('http') || imagePath.startsWith('/')
              ? CachedNetworkImage(
                  imageUrl: imagePath.startsWith('/')
                      ? AppConstants.baseUrl + imagePath
                      : imagePath,
                  fit: BoxFit.cover,
                  height: 65.h,
                  width: 65.w,
                  placeholder: (context, url) => const CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Image.asset(
                    AppImages.profilePic,
                    fit: BoxFit.cover,
                    height: 65.h,
                    width: 65.w,
                  ),
                )
              : Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  height: 65.h,
                  width: 65.w,
                ),
        ),
        SizedBox(height: 16.h),
        Text(
          name,
          style: AppTextStyle.title18(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          role,
          style: AppTextStyle.body14(
            color: AppColors.whiteColor,
          ),
        ),
      ],
    );
  }
}
