 import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class QualificationsView extends StatelessWidget {
  const QualificationsView({super.key});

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
              CustomText(text: 'Qualifications', color: AppColors.primary, weight: FontWeight.bold, size: 20),
              SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: CustomText(text: """
Bachelor’s degree in Computer Science or a related field (or equivalent experience)

[X]+ years of experience in front-end development

Proven experience building production-level React applications

Strong problem-solving and communication skills

Ability to work independently and in a team-oriented environment""", color: Colors.black, weight: FontWeight.w400, size: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}