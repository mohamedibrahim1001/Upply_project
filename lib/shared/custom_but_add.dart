import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class CustomButAdd extends StatelessWidget {
  const CustomButAdd({super.key, this.onTap});
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0),
        child: Container(
          height: 45,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xff2D236A), Color(0xff5845D0)],
                ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: CustomText(
              text: 'Add',
              color: Colors.white,
              weight: FontWeight.bold,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
