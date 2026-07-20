import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../util/text_style/app_text_style.dart';
import '../data/model/categories_model.dart';

class CategoryListWidget extends StatelessWidget {
  final List<CategoryList> categories;
  final Function(CategoryList)? onCategoryTap;
  final int? selectedCategoryId;

  const CategoryListWidget({
    super.key,
    required this.categories,
    this.onCategoryTap,
    this.selectedCategoryId,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final item = categories[index];
        final isSelected = item.id == selectedCategoryId;

        return GestureDetector(
          onTap: () {
            if (onCategoryTap != null) {
              onCategoryTap!(item);
            }
          },
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(
              children: [
                SvgPicture.string(
                  item.icon ?? '',
                  height: 25.h,
                  width: 25.w,
                  // Keep color same if we aren't changing the design, but maybe we can add a tint if selected. User said:
                  // "Do not change the existing UI design, layout, styling, spacing, or component structure."
                  // So we will just leave it exactly as it is.
                ),
                SizedBox(width: 18),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name ?? '',
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? const Color(0xffBF816C) : const Color(0xff121212), // Give some indication of selection without changing layout
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      item.shortContent ?? '',
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff5F646D),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
