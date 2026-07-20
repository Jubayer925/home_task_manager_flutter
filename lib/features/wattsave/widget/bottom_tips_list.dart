import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../data/model/tips_response_model.dart';

class BottomTipsList extends StatelessWidget {
  final List<Datum> tips;
  final Function(int id) onTap;
  const BottomTipsList({super.key,required this.tips,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: tips.length,
      itemBuilder: (context, index) {
        final item = tips[index];
        return Padding(padding: EdgeInsets.only(bottom: 10, left: 20, right: 20), child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r)
          ),
          child: Padding(padding: EdgeInsets.all(15.r), child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff121212)),
                  ),
                  SizedBox(height: 5.h,),
                  Text(
                    item.shortDescription ?? '',
                    style: AppTextStyle.style(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff121212)),
                  )
                ],
              )),
              SizedBox(width: 10.w,),
              GestureDetector(
                  onTap: () => onTap(item.id ?? 0),
                  child: SvgPicture.asset(AppImages.crossSvg, height: 24.h, width: 24.w))
            ],
          ),),
        ),);
      },
    );
  }
}

