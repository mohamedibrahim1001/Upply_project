import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/job_details.dart/data/skill_model.dart';
import 'package:upply_app/shared/custom_text.dart';

class SkillsView extends StatelessWidget {
  final List<SkillModel> skills;
  const SkillsView({super.key, required this.skills});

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
              SizedBox(height: 15),
              CustomText(
                text: 'Required Skills',
                color: AppColors.primary,
                weight: FontWeight.bold,
                size: 20,
              ),
              SizedBox(height: 8),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: skills.map((skill) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xff5845D0).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: CustomText(
                      text: skill.skillName,
                      color: Color(0xff5845D0),
                      weight: FontWeight.w500,
                      size: 14,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
