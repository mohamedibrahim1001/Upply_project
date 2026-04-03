import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/Applications/view/applications_view.dart';
import 'package:upply_app/features/Applications/widget/applications_card.dart';
import 'package:upply_app/features/home/view/home_view.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/root.dart';
import 'package:upply_app/shared/custom_appbar_main.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';
import 'package:upply_app/shared/custom_textFormfield_login_Or_logup.dart';

class ApplyForPosition extends StatefulWidget {
  const ApplyForPosition({super.key});

  @override
  State<ApplyForPosition> createState() => _ApplyForPositionState();
}

class _ApplyForPositionState extends State<ApplyForPosition> {
  late TextEditingController emailAddController;
  late TextEditingController fullNameController;
  late TextEditingController coverLaterController;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailAddController = TextEditingController();
    fullNameController = TextEditingController();
    coverLaterController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.primary2,
        resizeToAvoidBottomInset: false,

        appBar: CustomAppbar(
          text: 'Apply for Position',
          onTap: () {
            Navigator.pop(context);
          },
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              SizedBox(height: 20),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xff5845D0), Color(0xff2D236A)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                color: Color(0xff6B5DC1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: 'T',
                                  color: Colors.white,
                                  weight: FontWeight.bold,
                                  size: 28,
                                ),
                              ),
                            ),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'Flutter Developer',
                                color: Colors.white,
                                weight: FontWeight.bold,
                                size: 18,
                              ),
                              CustomText(
                                text: 'Techzone',
                                color: Colors.white,
                                weight: FontWeight.w400,
                                size: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Full Name',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  CustomTextformfieldLoginOrLogup(
                    hint: 'Enter your full name',
                    ispassword: false,
                    controller: fullNameController,
                    validatorText: 'Full name is required',
                  ),
                ],
              ),

              SizedBox(height: 15),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Email Address',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  CustomTextformfieldLoginOrLogup(
                    hint: 'Enter your email',
                    ispassword: false,
                    controller: emailAddController,
                    validatorText: 'Email address is required',
                  ),
                ],
              ),

              SizedBox(height: 20),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Upload Resume',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),

                  Container(
                    height: 90,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: AppColors.primary2,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.upload_file_sharp, size: 40, color: Colors.blue),
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: CustomText(
                            text: 'Upload File',
                            color: Colors.grey,
                            weight: FontWeight.w600,
                            size: 16,
                          ),
                        ),
                       
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Cover Later (Optional)',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  CustomTextformfield(
                    hint: 'Write a cover letter......',
                    isPassword: false,
                    maxLine: 5,
                    controller: coverLaterController,
                    validatorText: 'Cover Later is required',
                    color: AppColors.primary2,
                  ),
                ],
              ),
              Spacer(),

              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: CustomBut(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(24),
                          ),
                          child: Container(
                            width: 400,
                            height: 550,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(height: 30),
                                  Image.asset(
                                    'assets/images/logo/success.png',
                                    width: 200,
                                  ),

                                  SizedBox(height: 10),
                                  CustomText(
                                    text: 'Congratulations!',
                                    color: AppColors.primary,
                                    weight: FontWeight.bold,
                                    size: 25,
                                  ),

                                  SizedBox(height: 5),

                                  Center(
                                    child: Text(
                                      'Your application has been successfully submitted. You can track the progress of your application through the applications menu.',
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  SizedBox(height: 20),

                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const Root(initialIndex: 0),
                                        ),
                                        (route) => false,
                                      );
                                    },
                                    child: Container(
                                      height: 42,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                      child: Center(
                                        child: CustomText(
                                          text: 'Back To Home',
                                          color: Colors.white,
                                          weight: FontWeight.w500,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 10),

                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const Root(initialIndex: 1),
                                        ),
                                        (route) => false,
                                      );
                                    },

                                    child: Container(
                                      height: 42,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                      child: Center(
                                        child: CustomText(
                                          text: 'See Applied Job',
                                          color: AppColors.primary,
                                          weight: FontWeight.w500,
                                          size: 17,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  backgroundColor: Color(0xff5845D0),

                  colorBorder: Color(0xff5845D0),
                  Text: 'Apply Now',
                  colorText: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
