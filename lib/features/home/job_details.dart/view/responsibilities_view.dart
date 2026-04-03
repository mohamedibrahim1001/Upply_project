import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class ResponsibilitiesView extends StatelessWidget {
  const ResponsibilitiesView({super.key});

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
                text: 'Responsibilities',
                color: AppColors.primary,
                weight: FontWeight.bold,
                size: 20,
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: CustomText(
                  text:
                      """Develop and maintain scalable, high-performance web applications using React

Build reusable components and front-end libraries for future use

Collaborate with UI/UX designers, backend developers, and product managers

Translate business requirements into clean, maintainable React code

Optimize applications for maximum speed and scalability

Ensure cross-browser compatibility and responsive design

Review code, enforce best practices, and mentor junior developers""",
                  color: Colors.black,
                  weight: FontWeight.w400,
                  size: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
