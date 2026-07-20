import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../data/model/mortage_data_model.dart' as model;



class TrendsOverview extends StatelessWidget {
  final model.TrendsOverview? trendsOverview;
  final String Function(dynamic, String)? formatAmount;

  const TrendsOverview({
    super.key,
    this.trendsOverview,
    this.formatAmount,
  });

  @override
  Widget build(BuildContext context) {
    final quarters = trendsOverview?.quarterlyGrowth ?? [];
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r), color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 18.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Trends Overview",
              style: AppTextStyle.style(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff121212)),
            ),
          ),
          SizedBox(
            height: 2.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              trendsOverview?.description ?? "Over the last year, your home’s value has grown by 5%, adding £12,500 in value. Last month, it was valued at £238,000.",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff121212)),
            ),
          ),
          SizedBox(
            height: 18.h,
          ),
          Container(
              height: 1.h, width: double.infinity, color: Color(0xffBFAEA6)),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Quarterly Growth",
              style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff121212)),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                    width: 16.w,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: quarters.isEmpty ? 4 : quarters.length,
                      itemBuilder: (context, index) {
                        final isLastItem =
                            index == (quarters.isEmpty ? 4 : quarters.length) - 1;
                        return Column(
                          children: [
                            SvgPicture.asset(
                              AppImages.fillBorderdCircle,
                              height: 16.h,
                              width: 16.w,
                            ),
                            Container(
                              height: isLastItem ? 0.h : 66.h,
                              width: isLastItem ? 0.w : 2.w,
                              color: isLastItem
                                  ? Colors.transparent
                                  : Color(0xffe8e8e8),
                            )
                          ],
                        );
                      },
                    )),
                SizedBox(
                  width: 12.w,
                ),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: quarters.isEmpty ? 4 : quarters.length,
                    itemBuilder: (context, index) {
                      final item = quarters.isEmpty ? null : quarters[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 15),
                        child: Container(
                          height: 66.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: Color(0xfff5f5f5)),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SingleChildScrollView(
                                  physics: NeverScrollableScrollPhysics(),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        item?.quarter ?? "Q${index + 1}",
                                        style: AppTextStyle.style(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff121212)),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        "${item?.percentage ?? '2%'}",
                                        style: AppTextStyle.style(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff121212)),
                                      ),
                                    ],
                                  ),
                                ),
                                SingleChildScrollView(
                                  physics: NeverScrollableScrollPhysics(),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "+£${formatAmount != null ? formatAmount!(item?.amount, '5000.00') : (item?.amount ?? 5000)}",
                                        style: AppTextStyle.style(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff121212)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
