import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/profile/creater_profile/view/skills_view.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/features/profile/data/models/link_model.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_but_add.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';

class CommunicationLinks extends StatefulWidget {
  const CommunicationLinks({super.key});

  @override
  State<CommunicationLinks> createState() => _CommunicationLinksState();
}

class _CommunicationLinksState extends State<CommunicationLinks> {
  
  late TextEditingController urlController;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  List<LinkModel> links = [];
  String? selectedCategory;

  ProfileRepo repo = ProfileRepo();
  Future<void> addLinks() async {
    await repo.addLinks(links);
  }

  @override
  void initState() {
    super.initState();
    
    urlController = TextEditingController();
  }

  @override
  void dispose() {
    
    urlController.dispose();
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
        appBar: CustomAppbar(
          text: 'Create Profile',
          onTap: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: AppColors.primary2,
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
                            text: 'Communication Links',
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
                              DropdownButtonFormField<String>(
                                value: selectedCategory,
                                hint: Text("Select Category"),
                                validator: (value) => value == null
                                    ? 'Category is required'
                                    : null,
                                items:
                                    [
                                      "GITHUB",
                                      "LINKEDIN",
                                      "BEHANCE",
                                      "DRIBBBLE",
                                      "PORTFOLIO",
                                      "MEDIUM",
                                      "DISCORD",
                                      "STACKOVERFLOW",
                                      "GITLAB",
                                      "TWITTER",
                                      "FACEBOOK",
                                    ].map((item) {
                                      return DropdownMenuItem(
                                        value: item,
                                        child: Text(
                                          item[0] +
                                              item.substring(1).toLowerCase(),
                                        ),
                                      );
                                    }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    selectedCategory = value;
                                  });
                                },
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'URL',
                                color: Colors.black,
                                weight: FontWeight.w500,
                                size: 18,
                              ),
                              CustomTextformfield(
                                hint: 'Enter URL',
                                isPassword: false,
                                controller: urlController,
                                validatorText: 'URL is required',
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          Center(
                            child: CustomButAdd(
                              onTap: () {
                                if (_formkey.currentState!.validate()) {
                                  setState(() {
                                    links.add(
                                      LinkModel(
                                        0,
                                        selectedCategory ?? "",
                                        urlController.text,
                                      ),
                                    );
                                    selectedCategory =
                                        null; // reset بعد الإضافة
                                   
                                    
                                    urlController.clear();
                                  });
                                }
                              },
                            ),
                          ),
                          SizedBox(height: 40),

                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: links.length,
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
                                                text: links[index].category,
                                                color: Colors.black,
                                                weight: FontWeight.w500,
                                                size: 18,
                                              ),
                                              Spacer(),
                                              GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    links.removeAt(index);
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
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 15,
                                          ),
                                          child: CustomText(
                                            text: links[index].url,
                                            color: Colors.black,
                                            weight: FontWeight.w500,
                                            size: 16,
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
                      if (links.isNotEmpty) {
                        await addLinks();

                        if (!mounted) return;

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SkillsView()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.primary,
                            content: Text(
                              'Please add at least one communication link',
                            ),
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
                            return SkillsView();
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
