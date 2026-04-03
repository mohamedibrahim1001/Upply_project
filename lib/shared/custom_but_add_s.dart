import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class CustomButAddS extends StatelessWidget {
  const CustomButAddS({super.key, this.onTap, required this.backgroundColor, required this.colorBorder, required this.Text, required this.colorText});

  final Function()? onTap;
  final Color backgroundColor;
  final Color colorBorder;
  final String Text;
  final Color colorText;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 125,
      
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1.5, color: colorBorder),
        ),
        child: Center(
          child: CustomText(
            text: Text,
            color: colorText,
            weight: FontWeight.bold,
            size: 18,
          ),
        ),
      ),
    );
  }
}
