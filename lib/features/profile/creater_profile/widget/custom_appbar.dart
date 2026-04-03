import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key, required this.text, this.onTap,});

  final String text;
  
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 5,
      shadowColor: Colors.black.withOpacity(1),
      leading: GestureDetector(
        onTap: onTap,
        child: Icon(Icons.arrow_back_ios, color: AppColors.primary),
      ),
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
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
