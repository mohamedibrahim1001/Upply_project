
import 'package:flutter/material.dart';

import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class ThirdScreenView extends StatelessWidget {
  const ThirdScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/welcome/welcome3.png',width: 340,),

          

          CustomText(text: 'Track Your Progress', color: AppColors.primary, weight: FontWeight.bold, size: 34),

          const SizedBox(height: 10),

          CustomText(text: 'Stay updated and manage your \napplications easily',textAlign: TextAlign.center, color: Colors.grey.shade700, weight: FontWeight.w400, size: 20)
        ],
      ),
    );
  }
}