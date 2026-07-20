import 'package:alexavierhar_flutter/features/community/widget/create_post_dialogue.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/text_style/app_text_style.dart';


class CommunityAppbar extends StatelessWidget {
  const CommunityAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppImages.subscriptionBg, height: 110.h, width: double.infinity,fit: BoxFit.cover,),
        Positioned(
          bottom: 20,
          left: 15,
          right: 15,
          child: Builder(
            builder: (context) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: SvgPicture.asset(
                    AppImages.communityAppbarLeftIcon,
                    height: 32.h,
                    width: 32.w,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  "Community Forum",
                  style: AppTextStyle.style(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 12.w),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) =>  CreatePostDialogue(),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      child: Row(
                        children: [
                          SvgPicture.asset(AppImages.circlePlus, height: 16.h, width: 16.w),
                          SizedBox(width: 4.w),
                          Text(
                            "Create a Post",
                            style: AppTextStyle.style(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

      ],
    );
  }
}
