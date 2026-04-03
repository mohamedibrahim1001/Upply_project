import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';

import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/profile/creater_profile/view/communication_links.dart';
import 'package:upply_app/features/profile/creater_profile/view/experience_view.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/features/profile/data/models/skills_model.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_but_add.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';

class SkillsView extends StatefulWidget {
  const SkillsView({super.key});

  @override
  State<SkillsView> createState() => _SkillsViewState();
}

class _SkillsViewState extends State<SkillsView> {
  late TextEditingController categoryController;
  late TextEditingController skillNameController;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  List<SkillModel> skills = [];

  ProfileRepo repo = ProfileRepo();
  Future<void> addSkills() async {
    await repo.addSkills(skills);
  }

  @override
  void initState() {
    super.initState();
    categoryController = TextEditingController();
    skillNameController = TextEditingController();
  }

  @override
  void dispose() {
    categoryController.dispose();
    skillNameController.dispose();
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

        appBar: CustomAppbar(
          text: 'Create Profile',
          onTap: () {
            Navigator.pop(context);
          },
        ),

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
                            text: 'Skills',
                            color: AppColors.primary,
                            weight: FontWeight.w600,
                            size: 22,
                          ),

                          SizedBox(height: 35),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'Category',
                                color: Colors.black,
                                weight: FontWeight.w500,
                                size: 18,
                              ),
                              CustomTextformfield(
                                hint: 'Category name',
                                isPassword: false,
                                controller: categoryController,
                                validatorText: 'Category is required',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'Skill Name',
                                color: Colors.black,
                                weight: FontWeight.w500,
                                size: 18,
                              ),
                              CustomTextformfield(
                                hint: 'Skill Name',
                                isPassword: false,
                                controller: skillNameController,
                                validatorText: 'Skill Name is required',
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          Center(
                            child: CustomButAdd(
                              onTap: () {
                                if (_formkey.currentState!.validate()) {
                                  setState(() {
                                    skills.add(
                                      SkillModel(
                                        skillId: 0,
                                        skillName: skillNameController.text,
                                      ),
                                    );

                                    skillNameController.clear();
                                  });
                                  FocusScope.of(context).unfocus();
                                }
                              },
                            ),
                          ),
                          SizedBox(height: 20),

                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: List.generate(
                              skills.length,
                              (index) => Chip(
                                label: Text(
                                  skills[index].skillName,
                                  style: TextStyle(
                                    color: Color(0xff1D4ED8),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                side: BorderSide(
                                  color: Color(0xff3B82F6),
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                backgroundColor: Colors.white,
                                deleteIcon: Icon(
                                  Icons.close,
                                  size: 22,
                                  color: const Color.fromARGB(255, 162, 42, 34),
                                ),
                                onDeleted: () {
                                  setState(() {
                                    skills.removeAt(index);
                                  });
                                },
                              ),
                            ),
                          ),

                          SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 100),
                  CustomBut(
                    onTap: () async {
                      if (skills.isNotEmpty) {
                        await addSkills();

                        if (!mounted) return;

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ExperienceView()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.primary,
                            content: Text('Please add at least one skill'),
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
                            return ExperienceView();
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
