import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/text_style/app_text_style.dart';

class PostsContainer extends StatelessWidget {
  final dynamic name;
  final dynamic time;
  final dynamic category;
  final dynamic title;
  final dynamic description;
  final dynamic love;
  final dynamic comment;
  final bool isLiked;
  final VoidCallback onFavouriteTap;
  final VoidCallback readMoreBtnOnTap;
  final VoidCallback? onCommentTap;

  const PostsContainer({
    super.key,required this.name,required this.time,required this.category,
    required this.title,required this.description,required this.love,required this.comment,
    required this.onFavouriteTap,this.isLiked = false,
    required this.readMoreBtnOnTap,
    this.onCommentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(AppImages.person, height: 34.h, width: 34.w,),
                SizedBox(width: 12.w,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$name",
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff121212),
                      ),
                    ),
                    Text(
                      "$time",
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff121212),
                      ),
                    ),
                  ],
                )

              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: Color(0xffe4e0dd),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Padding(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), child:Text(
                "$category",
                style: AppTextStyle.style(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff121212),
                ),
              ),),
            )
          ],
        ),
        SizedBox(height: 12.h,),
        Text(
          "$title",
          style: AppTextStyle.style(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Color(0xff121212),
          ),
        ),
        SizedBox(height: 6.h,),
        Text(
          "$description",
          style: AppTextStyle.style(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: Color(0xff5F646D),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 15.h,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                
                GestureDetector(
                  onTap: onFavouriteTap,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe4e0dd),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Padding(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      child:Row(
                        children: [
                          // SvgPicture.asset(isLiked?AppImages.fillFavourite:AppImages.heart, height: 15.h, width: 15.w,),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: SvgPicture.asset(
                              isLiked ? AppImages.fillFavourite : AppImages.heart,
                              key: ValueKey(isLiked.toString()),
                              height: 15.h,
                              width: 15.w,
                            ),
                          ),


                          SizedBox(width: 4.w,),
                          Text(
                            "$love",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff121212),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                
                SizedBox(width: 10.w,),
                GestureDetector(
                  onTap: onCommentTap,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe4e0dd),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Padding(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      child:Row(
                        children: [
                          SvgPicture.asset(AppImages.comment, height: 15.h, width: 15.w,),
                          SizedBox(width: 4.w,),
                          Text(
                            "$comment",
                            style: AppTextStyle.style(
                              fontSize: 12.sp,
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

            GestureDetector(
              onTap: readMoreBtnOnTap,
              child: Row(
                children: [
                  Text(
                    "Read more",
                    style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: Color(0xffBF816C),
                    ),
                  ),
                  SizedBox(width: 6.w,),
                  Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xffBF816C),)
                ],
              ),
            )
          ],
        ),
        SizedBox(height: 20.h,),
        Container(height: 1, width: double.infinity, color: Color(0xffdedad8),)
      ],
    ),);
  }
}

