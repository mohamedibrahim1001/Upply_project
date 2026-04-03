import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class CustomAppbarMain extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbarMain({super.key, required this.text});

  final String text;

  @override
  Size get PreferredSize => const Size.fromHeight(200);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      
      elevation: 5,
      toolbarHeight:  200,
      shadowColor: Colors.black.withOpacity(1),
      backgroundColor: Colors.white,
      centerTitle: true,
      title: CustomText(
        text: text,
        color: AppColors.primary,
        weight: FontWeight.bold,
        size: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
