import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCheckBox19 extends StatelessWidget {
  final RxBool value;
  final VoidCallback? onChanged;

  const CustomCheckBox19({
    super.key,
    required this.value,
    this.onChanged,
  });

  static const Color borderColor = Color(0xFFA3A3A3);
  static const Color fillColor = Color(0xFFBF816C);

  @override
  Widget build(BuildContext context) {
    return Obx(() => InkWell(
      onTap: () {
        value.value = !value.value;
        if (onChanged != null) onChanged!();
      },
      borderRadius: BorderRadius.circular(4),
      child: Container(
        height: 19,
        width: 19,
        decoration: BoxDecoration(
          color: value.value ? fillColor : Colors.transparent,
          border: Border.all(
            color: borderColor,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: value.value
            ? const Icon(
          Icons.check,
          size: 14,
          color: Colors.white,
        )
            : null,
      ),
    ));
  }
}
