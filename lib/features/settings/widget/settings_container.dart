import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/text_style/app_text_style.dart';

class SettingsContainer extends StatelessWidget {
  final String title;
  final Widget child;
  const SettingsContainer({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 14.h,),
          Padding(
            padding: const EdgeInsets.only(left: 20,),
            child: Text(title, style: AppTextStyle.style(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: Color(0xff121212)),),
          ),
          SizedBox(height: 14.h,),
          Container(height: 1.h,width: double.infinity, color: Color(0xffd9ceca),),
          Padding(padding: EdgeInsets.all(20), child: child,)
        ],
      ),
    );
  }
}
