import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class CustomBut extends StatelessWidget {
  const CustomBut({super.key, required this.backgroundColor, required this.colorBorder, required this.Text, required this.colorText, this.onTap});

  final Color backgroundColor;
  final Color colorBorder;
  final String Text;
  final Color colorText;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: colorBorder),
          boxShadow: [
      BoxShadow(
        color: Colors.grey.shade300,
        blurRadius: 8,
        offset: Offset(0, 4),
      ),
    ],
        ),
        child: Center(
          child: CustomText(
            text: Text,
            color: colorText,
            weight: FontWeight.w500,
            size: 20,
          ),
        ),
      ),
    );
  }
}
