import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/network/api_service.dart';

import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';

import 'package:upply_app/root.dart';

import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';

class ApplyForPosition extends StatefulWidget {
  final int jobId;
  final String title;
  final String company;

  const ApplyForPosition({
    super.key,
    required this.jobId,
    required this.title,
    required this.company,
  });

  @override
  State<ApplyForPosition> createState() => _ApplyForPositionState();
}

class _ApplyForPositionState extends State<ApplyForPosition> {
  late TextEditingController coverLaterController;
  bool isApplying = false;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  Map<String, dynamic>? resume;
  bool isLoadingResume = true;

  int? selectedResumeId;
  String selectedResumeName = '';

  final profileRepo = ProfileRepo();

  final api = ApiService();

  Future<void> loadResume() async {
    try {
      final res = await profileRepo.getLastResume();

      if (res != null) {
        setState(() {
          resume = res;
          selectedResumeId = res['id'];
          selectedResumeName = res['fileName'];
          isLoadingResume = false;
        });
      } else {
        setState(() {
          isLoadingResume = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoadingResume = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    loadResume();
    coverLaterController = TextEditingController();
  }

  @override
  void dispose() {
    coverLaterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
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
                                  text: widget.company.isNotEmpty
                                      ? widget.company[0].toUpperCase()
                                      : ' ',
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
                                text: widget.title,
                                color: Colors.white,
                                weight: FontWeight.bold,
                                size: 18,
                              ),
                              CustomText(
                                text: widget.company,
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
                    text: 'Select Resume',
                    color: Colors.black,
                    weight: FontWeight.bold,
                    size: 18,
                  ),

                  Container(
                    height: 50,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      // color: Color(
                      //                       0xff5845D0,
                      //                     ).withOpacity(0.1),
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),

                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Image.asset(
                              'assets/images/logo/PDF.png',
                              width: 26,
                            ),
                          ),

                          Expanded(
                            child: CustomText(
                              text: isLoadingResume
                                  ? 'Loading...'
                                  : selectedResumeName.isNotEmpty
                                  ? selectedResumeName
                                  : 'No resume selected',
                              color: Colors.black,
                              weight: FontWeight.bold,
                              size: 16,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == 'profile') {
                                setState(() {
                                  selectedResumeId = resume?['id'];
                                  selectedResumeName =
                                      resume?['fileName'] ?? '';
                                });
                              }

                              if (value == 'upload') {
                                final file = await FilePicker.platform
                                    .pickFiles(
                                      type: FileType.custom,
                                      allowedExtensions: ['pdf'],
                                    );

                                if (file == null) return;

                                final path = file.files.single.path;
                                if (path == null) return;

                                try {
                                  final res = await profileRepo.uploadResume(
                                    path,
                                  );

                                  setState(() {
                                    selectedResumeId = res['id'];
                                    selectedResumeName = res['fileName'];
                                  });

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Uploaded successfully"),
                                    ),
                                  );
                                } catch (e) {
                                  setState(() {
                                    isApplying = false;
                                  });

                                  print("ERROR: $e");

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(e.toString())),
                                  );
                                }
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'upload',
                                child: Text("Upload from device"),
                              ),
                              if (resume != null)
                                PopupMenuItem(
                                  value: 'profile',
                                  child: Text(resume!['fileName']),
                                ),
                            ],
                          ),
                        ],
                      ),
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
                    weight: FontWeight.bold,
                    size: 18,
                  ),
                  CustomTextformfield(
                    hint: """Tell the recruiter why you're a great fit…""",
                    isPassword: false,
                    maxLine: 5,
                    controller: coverLaterController,
                    
                    color: Colors.white,
                  ),
                ],
              ),
              Spacer(),

              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: CustomBut(
                  onTap: isApplying
                      ? null
                      : () async {
                          if (isApplying) return;

                          if (selectedResumeId == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Please select a resume")),
                            );
                            return;
                          }
                          print("jobId: ${widget.jobId}");
                          print("resumeId: $selectedResumeId");
                          print("cover: ${coverLaterController.text}");
                          setState(() {
                            isApplying = true;
                          });

                          try {
                            await api.post('/applications', {
                              "jobId": widget.jobId,
                              "resumeId": selectedResumeId,
                              "coverLetter":
                                  coverLaterController.text.trim().isEmpty
                                  ? ""
                                  : coverLaterController.text.trim(),
                            });

                            setState(() {
                              isApplying = false;
                            });

                            showDialog(
                              context: context,
                              builder: (context) {
                                return Dialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      24,
                                    ),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                                  builder: (_) => const Root(
                                                    initialIndex: 0,
                                                  ),
                                                ),
                                                (route) => false,
                                              );
                                            },
                                            child: Container(
                                              height: 42,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: AppColors.primary,
                                                borderRadius:
                                                    BorderRadius.circular(10),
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
                                                  builder: (_) => const Root(
                                                    initialIndex: 1,
                                                  ),
                                                ),
                                                (route) => false,
                                              );
                                            },

                                            child: Container(
                                              height: 42,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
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
                          } catch (e) {
                            setState(() {
                              isApplying = false;
                            });

                            print("ERROR APPLY: $e");

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Failed to apply, try again"))
                            );
                          }
                        },
                  backgroundColor: Color(0xff5845D0),

                  colorBorder: Color(0xff5845D0),
                  Text: isApplying ? 'Applying ...' : 'Submit Application',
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
