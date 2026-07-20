




import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;
  final Widget? child;

  final Color? backgroundColor;
  final Color textColor;
  final Color borderColor;

  final double borderRadius;
  final TextStyle? textStyle;
  final double height;
  final double width;

  final bool isExistIcon;
  final String? iconPath;
  final bool isBorder;
  final bool loading;

  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    this.text,
    this.child,
    this.backgroundColor,
    this.textColor = Colors.white,
    this.borderColor = Colors.black,
    this.borderRadius = 8,
    this.height = 50,
    this.width = double.infinity,
    this.isExistIcon = false,
    this.iconPath,
    this.textStyle,
    this.isBorder = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height.h,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,

          /// 👉 Background
          backgroundColor: isBorder
              ? Colors.transparent
              : (backgroundColor ?? AppColors.btnColor),

          /// 👉 Border
          side: isBorder
              ? BorderSide(color: borderColor, width: 1)
              : BorderSide.none,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
          ),
        ),
        child: loading
            ? SizedBox(
                height: 20.h,
                width: 20.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: isBorder ? borderColor : textColor,
                ),
              )
            : (child ??
                (isExistIcon && iconPath != null
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            iconPath!,
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            text ?? '',
                            style: AppTextStyle.body14(
                              color: isBorder ? borderColor : textColor,
                            ),
                            maxLines: 1,
                          ),
                        ],
                      )
                    : Text(
                        text ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle ??
                            AppTextStyle.body16(
                              color: isBorder ? borderColor : textColor,
                              fontWeight: FontWeight.w600,
                            ).copyWith(fontSize: 14),
                      ))),
      ),
    );
  }
}




class CustomContainerButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String text;
  final double height;
  final double width;
  final double borderRadius;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  const CustomContainerButton({
    super.key,
    required this.text,
    this.onTap,
    this.height = 50,
    this.width = double.infinity,
    this.borderRadius = 12,
    this.backgroundColor = Colors.white,
    this.borderColor = const Color(0xFFD48A73),
    this.textColor = const Color(0xFFD48A73),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: borderColor,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}