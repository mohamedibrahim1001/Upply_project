import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class JobDescriptionView extends StatelessWidget {
   final String description;
  const JobDescriptionView({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15,
              ),
              CustomText(text: 'Job Description', color: AppColors.primary, weight: FontWeight.bold, size: 20),
              SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: CustomText(text:description, color: Colors.grey.shade700, weight: FontWeight.w500, size: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}