
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../util/text_style/app_text_style.dart';



class CustomDropdownField extends StatelessWidget {
  final List<String> items;
  final String hintText;
  final String? value;
  final double? height;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;

  const CustomDropdownField({
    super.key,
    required this.items,
    required this.hintText,
    this.value,
    this.height,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      value: value,

      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: EdgeInsets.zero,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xffCFDBD5),
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xffCFDBD5),
            width: 1,
          ),
        ),
      ),

      hint: Text(
        hintText,
        style: AppTextStyle.style(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xff121212),
        ),
      ),

      items: items
          .map((item) => DropdownMenuItem<String>(
        value: item,
        child: Text(
          item,
          style: TextStyle(
            fontSize: 14,
            color: item == "First please add the member" ? Colors.red : null,
          ),
        ),
      ))
          .toList(),

      validator: validator,
      onChanged: onChanged,

      buttonStyleData: ButtonStyleData(
        padding: const EdgeInsets.only(right: 8),
        height: height ?? 52.h,
      ),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.arrow_drop_down, color: Colors.black45),
        iconSize: 24,
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}

