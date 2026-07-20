


import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../util/app_images/app_images.dart';

class CustomInfoWidget extends StatelessWidget {
  final String text;
  final Offset offset;

  const CustomInfoWidget({
    super.key,
    required this.text,
    this.offset = const Offset(-260, 20),
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      padding: EdgeInsets.zero,
      color: Colors.transparent,
      elevation: 0,
      offset: offset,
      itemBuilder: (context) => [
        PopupMenuItem(
          enabled: false,
          padding: EdgeInsets.zero,
          child: Container(
            width: 300,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: const Color(0xFFD9D9D9),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .12),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(fontSize: 13.sp, fontWeight: FontWeight.w400,color: Color(0Xff121212)),
              
              // style: const TextStyle(
              //   fontSize: 15,
              //   height: 1.4,
              //   color: Colors.black87,
              //   fontWeight: FontWeight.w400,
              // ),
            ),
          ),
        ),
      ],
      child: SvgPicture.asset(AppImages.infoIcon)
    );
  }
}