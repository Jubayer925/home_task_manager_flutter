import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';






class AlertMessage extends StatelessWidget {
  final dynamic message;
  const AlertMessage({
    super.key,required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xffe3dfdc),
        border: const Border(
          left: BorderSide(width: 2, color: Colors.black),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              AppImages.blackAlert,
              height: 16.h,
              width: 16.w,
            ),
            SizedBox(width: 6.w),
            Expanded(
              child: Text(
                message,
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff121212),
                ),
              ),
            ),
            SizedBox(width: 6.w),
          ],
        ),
      ),
    );
  }
}
