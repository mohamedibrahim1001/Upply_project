
import 'package:flutter/material.dart';

import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class SecondScreenView extends StatelessWidget {
  const SecondScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/welcome/welcome2.png',width: 340,),

          SizedBox(
            height: 20,
          ),

          CustomText(text: 'Apply with Ease', color: AppColors.primary, weight: FontWeight.bold, size: 34),

          const SizedBox(height: 10),

          CustomText(text: 'Apply quickly or connect directly \nwith recruiters',textAlign: TextAlign.center, color: Colors.grey.shade700, weight: FontWeight.w400, size: 20)
        ],
      ),
    );
  }
}