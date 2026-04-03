import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/profile/creater_profile/view/projects_view.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/features/profile/data/models/experience_model.dart';
import 'package:upply_app/features/profile/data/models/link_model.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_but_add.dart';
import 'package:upply_app/shared/custom_dateTextFormField.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';

class ExperienceView extends StatefulWidget {
  const ExperienceView({super.key});

  @override
  State<ExperienceView> createState() => _ExperienceViewState();
}

class _ExperienceViewState extends State<ExperienceView> {
  late TextEditingController jobTitleController;
  late TextEditingController organizationController;
  late TextEditingController startDateController;
  late TextEditingController endDateController;
  late TextEditingController descriptionController;
  String? startDateIso;
  String? endDateIso;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  List<ExperienceModel> experience = [];
  ProfileRepo repo = ProfileRepo();

  Future<void> addExperiences() async {
    await repo.addExperiences(experience);
  }

  @override
  void initState() {
    super.initState();
    jobTitleController = TextEditingController();
    organizationController = TextEditingController();
    startDateController = TextEditingController();
    endDateController = TextEditingController();
    descriptionController = TextEditingController();
  }
  

  @override
  void dispose() {
    jobTitleController.dispose();
    organizationController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    super.dispose();
  }

  String formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return "";
    }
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
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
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
                            text: 'Experience',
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
                                    text: 'Job Title',
                                    color: Colors.black,
                                    weight: FontWeight.w500,
                                    size: 18,
                                  ),
                                  CustomTextformfield(
                                    hint: 'Job title',
                                    isPassword: false,
                                    controller: jobTitleController,
                                    validatorText: 'Job Title is required',
                                    width: 150,
                                    maxLine: 1,
                                  ),
                                ],
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Organization',
                                    color: Colors.black,
                                    weight: FontWeight.w500,
                                    size: 18,
                                  ),
                                  CustomTextformfield(
                                    hint: 'Organization',
                                    isPassword: false,
                                    controller: organizationController,
                                    validatorText:
                                        'Organization Name is required',
                                    width: 150,
                                    maxLine: 1,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 20),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Start date',
                                    color: Colors.black,
                                    weight: FontWeight.w500,
                                    size: 18,
                                  ),
                                  CustomDateTextformfield(
                                    hint: 'Select date',
                                    controller: startDateController,
                                    validatorText: 'Start Date is required',
                                    width: 150,
                                    onDateSelected: (date) {
                                      startDateIso = date
                                          .toIso8601String(); // 🔥
                                    },
                                  ),
                                ],
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'End date',
                                    color: Colors.black,
                                    weight: FontWeight.w500,
                                    size: 18,
                                  ),
                                  CustomDateTextformfield(
                                    hint: 'Select date',
                                    controller: endDateController,
                                    validatorText: 'End Date is required',
                                    width: 150,
                                    onDateSelected: (date) {
                                      endDateIso = date.toIso8601String();
                                    },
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
                                text: 'Description',
                                color: Colors.black,
                                weight: FontWeight.w500,
                                size: 18,
                              ),
                              CustomTextformfield(
                                hint: 'enter your experience ...',
                                isPassword: false,
                                controller: descriptionController,
                                validatorText: 'Description is required',
                                maxLine: 4,
                                sizeBorder: 14,
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Center(
                            child: CustomButAdd(
                              onTap: () {
                                if (_formkey.currentState!.validate()) {
                                  if (startDateIso == null ||
                                      endDateIso == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Please select dates"),
                                      ),
                                    );
                                    return;
                                  }

                                  setState(() {
                                    experience.add(
                                      ExperienceModel(
                                        0,
                                        jobTitleController.text,
                                        organizationController.text,
                                        startDateIso ?? "",
                                        endDateIso ?? "",
                                        descriptionController.text,
                                      ),
                                    );

                                    jobTitleController.clear();
                                    organizationController.clear();
                                    startDateController.clear();
                                    endDateController.clear();
                                    descriptionController.clear();

                                    startDateIso = null;
                                    endDateIso = null;
                                  });

                                  FocusScope.of(context).unfocus();
                                }
                              },
                            ),
                          ),
                          SizedBox(height: 20),









                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: experience.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 15,
                                          ),
                                          child: Row(
                                            children: [
                                              CustomText(
                                                text:
                                                    experience[index].jobTitle,
                                                color: Colors.black,
                                                weight: FontWeight.bold,
                                                size: 18,
                                              ),
                                              Spacer(),
                                              GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    experience.removeAt(index);
                                                  });
                                                },
                                                child: Icon(
                                                  Icons.clear,
                                                  color: const Color.fromARGB(
                                                    255,
                                                    162,
                                                    42,
                                                    34,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        CustomText(
                                          text: experience[index].organization,
                                          color: Colors.black,
                                          weight: FontWeight.w500,
                                          size: 14,
                                        ),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            CustomText(
                                              text: formatDate(
                                                experience[index].startDate,
                                              ),
                                              color: Colors.black,
                                              weight: FontWeight.w500,
                                              size: 14,
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                              child: CustomText(
                                                text: '-',
                                                color: Colors.black,
                                                weight: FontWeight.w900,
                                                size: 18,
                                              ),
                                            ),
                                            CustomText(
                                              text: formatDate(
                                                experience[index].endDate,
                                              ),
                                              color: Colors.black,
                                              weight: FontWeight.w500,
                                              size: 14,
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 15,
                                          ),
                                          child: CustomText(
                                            text: experience[index].description,
                                            color: Colors.grey.shade600,
                                            weight: FontWeight.w500,
                                            size: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 100),
                  CustomBut(
                    onTap: () async {
                      if (experience.isNotEmpty) {
                        await addExperiences();

                        if (!mounted) return;

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProjectsView()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.primary,
                            content: Text('Please add at least one experience'),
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
                            return ProjectsView();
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
