import 'package:flutter/material.dart';

import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class FirstScreenView extends StatelessWidget {
  const FirstScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/welcome/welcome1.png',width: 340,),

          SizedBox(
            height: 10,
          ),

          CustomText(text: 'Discover Jobs', color: AppColors.primary, weight: FontWeight.bold, size: 34),

          const SizedBox(height: 10),

          CustomText(text: 'Find opportunities that match \nyour skills and goals',textAlign: TextAlign.center, color: Colors.grey.shade700, weight: FontWeight.w400, size: 20)
        ],
      ),
    );
  }
}
