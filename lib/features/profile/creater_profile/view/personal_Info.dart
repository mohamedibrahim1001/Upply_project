import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/profile/creater_profile/view/communication_links.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';

class PersonalInfo extends StatefulWidget {
  const PersonalInfo({super.key});

  @override
  State<PersonalInfo> createState() => _PersonalInfoState();
}

class _PersonalInfoState extends State<PersonalInfo> {
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController universityNameController;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  ProfileRepo repo = ProfileRepo();

  Future<void> updateProfile() async {
    await repo.updateProfile(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      university: universityNameController.text,
    );
  }

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    universityNameController = TextEditingController();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    universityNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.primary2,

        appBar: CustomAppbar(text: 'Create Profile'),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: _formkey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1), // لون الشادو
                          blurRadius: 12, // نعومة
                          offset: const Offset(0, 6), // مكانه (تحت)
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 30),

                          CustomText(
                            text: 'Personal Information',
                            color: AppColors.primary,
                            weight: FontWeight.w600,
                            size: 22,
                          ),

                          SizedBox(height: 35),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'First Name',
                                    color: Colors.black,
                                    weight: FontWeight.w500,
                                    size: 18,
                                  ),
                                  CustomTextformfield(
                                    hint: 'First name',
                                    isPassword: false,
                                    controller: firstNameController,
                                    validatorText: 'First name is required',
                                    width: 150,
                                  ),
                                ],
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Last Name',
                                    color: Colors.black,
                                    weight: FontWeight.w500,
                                    size: 18,
                                  ),
                                  CustomTextformfield(
                                    hint: 'Last name',
                                    isPassword: false,
                                    controller: lastNameController,
                                    validatorText: 'Last name is required',
                                    width: 150,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'University',
                                color: Colors.black,
                                weight: FontWeight.w500,
                                size: 18,
                              ),
                              CustomTextformfield(
                                hint: 'University name',
                                isPassword: false,
                                controller: universityNameController,
                                validatorText: 'University name is required',
                              ),
                            ],
                          ),
                          SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 200),
                  CustomBut(
                    onTap: () async {
                      if (_formkey.currentState!.validate()) {
                        await updateProfile();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (v) {
                              return CommunicationLinks();
                            },
                          ),
                        );
                      }
                    },

                    backgroundColor: AppColors.primary,
                    colorBorder: AppColors.primary,
                    Text: 'Continue',
                    colorText: Colors.white,
                  ),
                  SizedBox(height: 15),
                  CustomBut(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (v) {
                            return CommunicationLinks();
                          },
                        ),
                      );
                    },
                    backgroundColor: AppColors.primary2,
                    colorBorder: AppColors.primary,
                    Text: 'Skip',
                    colorText: AppColors.primary,
                  ),
                  SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
