import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_svg/svg.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';

import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/utils/pref_helper.dart';
import 'package:upply_app/features/auth/data/user_model.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';

import 'package:upply_app/features/profile/data/models/skills_model.dart';
import 'package:upply_app/features/profile/data/Profile_view_repo.dart';
import 'package:upply_app/features/profile/data/models/Projects_model.dart';
import 'package:upply_app/features/profile/data/models/experience_model.dart';
import 'package:upply_app/features/profile/data/models/link_model.dart';

import 'package:upply_app/shared/custom_but_add_s.dart';
import 'package:upply_app/shared/custom_dateTextFormField.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController universityNameController = TextEditingController();
  //
  //
  TextEditingController skillNameController = TextEditingController();
  TextEditingController jobTitleController = TextEditingController();
  TextEditingController organizationController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  //
  //

  TextEditingController projectTitleController = TextEditingController();
  TextEditingController projectURLController = TextEditingController();
  TextEditingController technologiesController = TextEditingController();
  TextEditingController startDateProController = TextEditingController();
  TextEditingController endDateProController = TextEditingController();
  TextEditingController descriptionProController = TextEditingController();
  //
  //

  TextEditingController urlController = TextEditingController();
  String? startDateIso;
  String? endDateIso;

  String? startDateProIso;
  String? endDateProIso;
  String? selectedCategory;

  String? _fileName;
  String? _filePath;
  String? _createdAt;

  ProfileViewRepo viewRepo = ProfileViewRepo(); // GET
  ProfileRepo repo = ProfileRepo(); // POST
  //info
  UserModel? user;

  Future<void> getUser() async {
    final result = await viewRepo.getUser();

    if (!mounted) return;

    setState(() {
      user = result;
    });
  }

  //Skills
  List<SkillModel> skills = [];
  Future<void> getSkills() async {
    final result = await viewRepo.getSkills();

    if (!mounted) return;

    setState(() {
      skills = result;
    });
  }

  //Experience
  List<ExperienceModel> experiences = [];
  Future<void> getExperiences() async {
    final result = await viewRepo.getExperiences();

    if (!mounted) return;

    setState(() {
      experiences = result;
    });
  }

  String formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return "";
    }
  }

  //projects
  List<ProjectsModel> projects = [];
  Future<void> getProjects() async {
    final result = await viewRepo.getProjects();

    if (!mounted) return;

    setState(() {
      projects = result;
    });
  }

  Map<String, dynamic>? resume;
  bool isLoading = true;

  Future<void> loadResume() async {
    final res = await repo.getLastResume();

    setState(() {
      resume = res;
      isLoading = false;
    });
  }

  Future<void> showDeleteDialog(BuildContext context, int id) async {
    if (id == null) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text("Delete Resume"),
          content: Text("Are you sure you want to delete your resume?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),

            TextButton(
              onPressed: () async {
                final scaffold = ScaffoldMessenger.of(context);

                Navigator.pop(context);

                try {
                  await repo.deleteResume(id);

                  scaffold.showSnackBar(
                    SnackBar(content: Text("Deleted successfully")),
                  );

                  await refreshPage();
                } catch (e) {
                  scaffold.showSnackBar(
                    SnackBar(content: Text("Delete failed")),
                  );
                }
              },
              child: Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void fillProfileData(Map<String, dynamic> data) {
    // Skills
    if (data['skills'] != null) {
      skills = (data['skills'] as List)
          .map((e) => SkillModel(skillId: 0, skillName: e))
          .toList();
    }

    // Experience
    if (data['experiences'] != null) {
      experiences = (data['experiences'] as List)
          .map(
            (e) => ExperienceModel(
              0,
              e['title'] ?? '',
              e['organization'] ?? '',
              e['startDate'] ?? '',
              e['endDate'] ?? '',
              e['description'] ?? '',
            ),
          )
          .toList();
    }

    // Projects
    if (data['projects'] != null) {
      projects = (data['projects'] as List)
          .map(
            (e) => ProjectsModel(
              0,
              e['title'] ?? '',
              e['projectUrl'] ?? '',
              e['technologies'] ?? '',
              e['startDate'] ?? '',
              e['endDate'] ?? '',
              e['description'] ?? '',
            ),
          )
          .toList();
    }

    // Links
    if (data['links'] != null) {
      links = (data['links'] as List)
          .map((e) => LinkModel(0, e['category'] ?? '', e['url'] ?? ''))
          .toList();
    }

    setState(() {});
  }

  void showAutoFillDialog(int resumeId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Auto Fill Profile"),
          content: Text(
            "Do you want to auto-fill your profile using this resume?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Resume added without auto-fill")),
                );
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);

                await handleAutoFill(resumeId);
              },
              child: Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  Future<void> handleAutoFill(int resumeId) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final data = await repo.previewParsedResume(resumeId);

      final List<String> skillsList = data['skills'] != null
          ? List<String>.from(data['skills'])
          : [];

      await repo.confirmAutoFill(resumeId, skillsList);

      if (mounted) Navigator.pop(context);

      await Future.wait([
        getSkills(),
        getExperiences(),
        getProjects(),
        getLinks(),
      ]);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Auto-fill done successfully"),
            backgroundColor: Color(0xff5845D0),
          ),
        );
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  String buildDate(String start, String end) {
    if (start.isEmpty && end.isEmpty) return "";

    if (start.isNotEmpty && end.isNotEmpty) {
      return "${formatDate(start)} - ${formatDate(end)}";
    }

    if (start.isNotEmpty) {
      return formatDate(start);
    }

    return formatDate(end);
  }

  List resumes = [];
  bool showAllResumes = false;

  Future<void> getAllResumes() async {
    final result = await repo.getAllResumes();

    if (!mounted) return;

    setState(() {
      resumes = result;
    });
  }

  Future<void> refreshPage() async {
    await Future.wait([
      loadResume(),
      getUser(),
      getSkills(),
      getExperiences(),
      getProjects(),
      getLinks(),
      getAllResumes(),
    ]);
  }

  //links
  List<LinkModel> links = [];
  Future<void> getLinks() async {
    final result = await viewRepo.getLinks();

    if (!mounted) return;

    setState(() {
      links = result;
    });
  }

  @override
  void initState() {
    super.initState();
    loadResume();
    getUser();
    getSkills();
    getExperiences();
    getProjects();
    getLinks();
    getAllResumes();
  }

  @override
  void dispose() {
    skillNameController.dispose();
    jobTitleController.dispose();
    organizationController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    descriptionController.dispose();
    projectTitleController.dispose();
    projectURLController.dispose();
    technologiesController.dispose();
    startDateProController.dispose();
    endDateProController.dispose();
    descriptionProController.dispose();

    urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primary2,
        body: RefreshIndicator(
          onRefresh: refreshPage,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.topCenter,
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 120,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        // borderRadius: BorderRadius.only(
                        //   bottomLeft: Radius.circular(22),
                        //   bottomRight: Radius.circular(22),
                        // ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xff2D236A),
                            Color.fromARGB(255, 97, 80, 206),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              right: 10,
                              bottom: 15,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                firstNameController.text = user!.firstName;
                                lastNameController.text = user!.lastName;
                                universityNameController.text =
                                    user!.university ?? "";
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                        bottom: MediaQuery.of(
                                          context,
                                        ).viewInsets.bottom,
                                      ),
                                      child: Container(
                                        constraints: BoxConstraints(
                                          maxHeight:
                                              MediaQuery.of(
                                                context,
                                              ).size.height *
                                              0.8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(16),
                                            topRight: Radius.circular(16),
                                          ),
                                        ),
                                        child: SingleChildScrollView(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 22,
                                            ),
                                            child: Column(
                                              children: [
                                                CustomText(
                                                  text: 'Edit Personal Info',
                                                  color: AppColors.primary,
                                                  weight: FontWeight.bold,
                                                  size: 23,
                                                ),
                                                SizedBox(height: 15),

                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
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
                                                      controller:
                                                          firstNameController,
                                                      validatorText:
                                                          'First name is required',
                                                    ),
                                                  ],
                                                ),

                                                SizedBox(height: 15),

                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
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
                                                      controller:
                                                          lastNameController,
                                                      validatorText:
                                                          'Last name is required',
                                                    ),
                                                  ],
                                                ),

                                                SizedBox(height: 15),

                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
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
                                                      controller:
                                                          universityNameController,
                                                      validatorText:
                                                          'University name is required',
                                                    ),
                                                  ],
                                                ),

                                                SizedBox(height: 25),

                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomButAddS(
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                      },
                                                      backgroundColor:
                                                          Colors.white,
                                                      colorBorder:
                                                          AppColors.primary,
                                                      Text: 'Cancel',
                                                      colorText:
                                                          AppColors.primary,
                                                    ),

                                                    CustomButAddS(
                                                      backgroundColor:
                                                          AppColors.primary,
                                                      colorBorder:
                                                          AppColors.primary,
                                                      Text: 'Update',
                                                      colorText: Colors.white,
                                                      onTap: () async {
                                                        if (firstNameController
                                                                .text
                                                                .isEmpty ||
                                                            lastNameController
                                                                .text
                                                                .isEmpty) {
                                                          ScaffoldMessenger.of(
                                                            context,
                                                          ).showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                "Please fill all fields",
                                                              ),
                                                            ),
                                                          );
                                                          return;
                                                        }

                                                        await repo.updateProfile(
                                                          firstName:
                                                              firstNameController
                                                                  .text
                                                                  .trim(),
                                                          lastName:
                                                              lastNameController
                                                                  .text
                                                                  .trim(),
                                                          university:
                                                              universityNameController
                                                                  .text
                                                                  .trim(),
                                                        );

                                                        Navigator.pop(context);

                                                        ScaffoldMessenger.of(
                                                          context,
                                                        ).showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              "Profile updated successfully",
                                                            ),
                                                          ),
                                                        );

                                                        await getUser();

                                                        firstNameController
                                                            .clear();
                                                        lastNameController
                                                            .clear();
                                                        universityNameController
                                                            .clear();
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  right: 10,
                                  top: 10,
                                ),
                                child: CustomText(
                                  text: 'Edit',
                                  color: Colors.white,
                                  weight: FontWeight.w600,
                                  size: 21,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      bottom: -40,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Color(0xffF2F2F2),
                          child: Text(
                            user!.firstName.isNotEmpty
                                ? user!.firstName[0].toUpperCase()
                                : "",
                            style: TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 35),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${user!.firstName} ${user!.lastName}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              user!.university ?? "",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 70,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text: skills.length.toString(),
                                    color: AppColors.primary,
                                    weight: FontWeight.bold,
                                    size: 24,
                                  ),
                                  CustomText(
                                    text: 'Skills',
                                    color: Colors.grey,
                                    weight: FontWeight.w400,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Container(
                            height: 70,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text: experiences.length.toString(),
                                    color: AppColors.primary,
                                    weight: FontWeight.bold,
                                    size: 24,
                                  ),
                                  CustomText(
                                    text: 'Experience',
                                    color: Colors.grey,
                                    weight: FontWeight.w400,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Container(
                            height: 70,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text: projects.length.toString(),
                                    color: AppColors.primary,
                                    weight: FontWeight.bold,
                                    size: 24,
                                  ),
                                  CustomText(
                                    text: 'Projects',
                                    color: Colors.grey,
                                    weight: FontWeight.w400,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),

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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 25,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Resume',
                                    color: AppColors.primary,
                                    weight: FontWeight.w700,
                                    size: 23,
                                  ),

                                  // Icon(
                                  //   CupertinoIcons.link,
                                  //   size: 26,
                                  //   color: Colors.grey,
                                  // ),
                                ],
                              ),

                              SizedBox(height: 10),

                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                              ),
                              SizedBox(height: 15),

                              isLoading
                                  ? CircularProgressIndicator()
                                  : resume == null
                                  ? DottedBorder(
                                      borderType: BorderType.RRect,
                                      radius: Radius.circular(12),
                                      dashPattern: [6, 4],
                                      color: AppColors.primary,
                                      strokeWidth: 2,
                                      child: Container(
                                        width: double.infinity,
                                        alignment: Alignment.center,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SizedBox(height: 20),
                                            Container(
                                              height: 50,
                                              width: 50,
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade200,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  8,
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.upload_file,
                                                    size: 36,
                                                    color: AppColors.primary,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            SizedBox(height: 10),
                                            CustomText(
                                              text: 'Upload your resume',
                                              color: Colors.black,
                                              weight: FontWeight.w700,
                                              size: 18,
                                            ),

                                            SizedBox(height: 8),
                                            GestureDetector(
                                              onTap: () async {
                                                final file = await FilePicker
                                                    .platform
                                                    .pickFiles(
                                                      type: FileType.custom,
                                                      allowedExtensions: [
                                                        'pdf',
                                                      ],
                                                    );

                                                if (file == null) return;

                                                final path =
                                                    file.files.single.path;

                                                if (path == null) return;

                                                setState(() {
                                                  _fileName =
                                                      file.files.single.name;
                                                  _filePath = path;
                                                });

                                                try {
                                                  final res = await repo
                                                      .uploadResume(path);

                                                  final resumeId = res['id'];

                                                  setState(() {
                                                    _createdAt =
                                                        res['createdAt'] ??
                                                        DateTime.now()
                                                            .toIso8601String();
                                                  });

                                                  showAutoFillDialog(resumeId);
                                                  ;
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Uploaded successfully",
                                                      ),
                                                    ),
                                                  );

                                                  await refreshPage();
                                                } catch (e) {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Upload failed",
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 20,
                                                    ),
                                                child: Container(
                                                  height: 40,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  child: Center(
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 5,
                                                              ),
                                                          child: Icon(
                                                            Icons
                                                                .file_upload_outlined,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                        CustomText(
                                                          text: 'Upload',
                                                          color: Colors.white,
                                                          weight:
                                                              FontWeight.w600,
                                                          size: 17,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 10,
                                                  ),
                                              child: CustomText(
                                                text: 'PDF only • Max 10 MB',
                                                color: Colors.grey,
                                                weight: FontWeight.w500,
                                                size: 14,
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : Container(
                                      height: 65,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),

                                        color: Color(
                                          0xff5845D0,
                                        ).withOpacity(0.1),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 5,
                                            ),
                                            child: Image.asset(
                                              'assets/images/logo/PDF.png',
                                              width: 45,
                                            ),
                                          ),

                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                CustomText(
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  text:
                                                      resume?['fileName'] ??
                                                      'Resume',
                                                  color: Colors.black,
                                                  weight: FontWeight.bold,
                                                  size: 16,
                                                ),

                                                CustomText(
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  text: resume == null
                                                      ? 'PDF only • Max 10 MB'
                                                      : 'Resume uploaded',

                                                  color: Colors.grey.shade600,
                                                  weight: FontWeight.w500,
                                                  size: 12,
                                                ),
                                              ],
                                            ),
                                          ),

                                          SizedBox(width: 8),

                                          PopupMenuButton<String>(
                                            color: Colors.white,
                                            onSelected: (value) async {
                                              final id = resume?['id'];
                                              if (id == null) return;

                                              //Upload
                                              if (value == 'upload') {
                                                final file = await FilePicker
                                                    .platform
                                                    .pickFiles(
                                                      type: FileType.custom,
                                                      allowedExtensions: [
                                                        'pdf',
                                                      ],
                                                    );

                                                if (file == null) return;

                                                final path =
                                                    file.files.single.path;
                                                if (path == null) return;

                                                try {
                                                  final res = await repo
                                                      .uploadResume(path);
                                                  final resumeId = res['id'];

                                                  showAutoFillDialog(resumeId);

                                                  await refreshPage();
                                                } catch (e) {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Upload failed",
                                                      ),
                                                    ),
                                                  );
                                                }
                                              }

                                              //View
                                              if (value == 'view') {
                                                try {
                                                  final bytes = await repo
                                                      .downloadResume(id);

                                                  final dir =
                                                      await getTemporaryDirectory();
                                                  final file = File(
                                                    '${dir.path}/resume.pdf',
                                                  );

                                                  await file.writeAsBytes(
                                                    bytes,
                                                  );

                                                  OpenFile.open(file.path);
                                                } catch (e) {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Failed to open resume",
                                                      ),
                                                    ),
                                                  );
                                                }
                                              }

                                              //Download
                                              if (value == 'download') {
                                                try {
                                                  final bytes = await repo
                                                      .downloadResume(id);

                                                  final dir = Directory(
                                                    '/storage/emulated/0/Download',
                                                  );
                                                  final file = File(
                                                    '${dir.path}/resume_$id.pdf',
                                                  );

                                                  await file.writeAsBytes(
                                                    bytes,
                                                  );

                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Downloaded to Downloads",
                                                      ),
                                                    ),
                                                  );
                                                } catch (e) {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Download failed",
                                                      ),
                                                    ),
                                                  );
                                                }
                                              }

                                              //Delete
                                              if (value == 'delete') {
                                                final id = resume?['id'];
                                                if (id != null) {
                                                  showDeleteDialog(context, id);
                                                }
                                              }
                                            },
                                            itemBuilder: (context) => [
                                              PopupMenuItem(
                                                value: 'upload',
                                                child: Center(
                                                  child: Text('Upload'),
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: 'view',
                                                child: Center(
                                                  child: Text('View'),
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: 'download',
                                                child: Center(
                                                  child: Text('Download'),
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: 'delete',
                                                child: Center(
                                                  child: Text(
                                                    'Delete',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Divider(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),

                                      GestureDetector(
                                        onTap: () async {
                                          setState(() {
                                            showAllResumes = !showAllResumes;
                                          });

                                          if (showAllResumes &&
                                              resumes.isEmpty) {
                                            await getAllResumes();
                                          }
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                          child: Row(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 8,
                                                ),
                                                child: Text(
                                                  'All resumes (${resumes.length})',
                                                  style: TextStyle(
                                                    color: Color(0xff5845D0),
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 17,
                                                  ),
                                                ),
                                              ),

                                              Icon(
                                                showAllResumes
                                                    ? Icons.keyboard_arrow_up
                                                    : Icons.keyboard_arrow_down,
                                                color: Color(0xff5845D0),
                                                size: 28,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      Expanded(
                                        child: Divider(
                                          color: Colors.grey.shade300,
                                        ),
                                      ),
                                    ],
                                  ),

                                  if (showAllResumes)
                                    Column(
                                      children: resumes.map((item) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 10,
                                          ),
                                          child: Container(
                                            height: 65,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              color: Color(
                                                0xff5845D0,
                                              ).withOpacity(0.1),
                                            ),
                                            child: Row(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 5,
                                                      ),
                                                  child: Image.asset(
                                                    'assets/images/logo/PDF.png',
                                                    width: 45,
                                                  ),
                                                ),

                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        item['fileName'] ??
                                                            'Resume',
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 15,
                                                        ),
                                                      ),
                                                      Text(
                                                        'Resume uploaded',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                                PopupMenuButton<String>(
                                                  onSelected: (value) async {
                                                    final id = item['id'];

                                                    if (value == 'view') {
                                                      final bytes = await repo
                                                          .downloadResume(id);

                                                      final dir =
                                                          await getTemporaryDirectory();
                                                      final file = File(
                                                        '${dir.path}/resume_$id.pdf',
                                                      );

                                                      await file.writeAsBytes(
                                                        bytes,
                                                      );
                                                      OpenFile.open(file.path);
                                                    }

                                                    if (value == 'download') {
                                                      final bytes = await repo
                                                          .downloadResume(id);

                                                      final dir = Directory(
                                                        '/storage/emulated/0/Download',
                                                      );
                                                      final file = File(
                                                        '${dir.path}/resume_$id.pdf',
                                                      );

                                                      await file.writeAsBytes(
                                                        bytes,
                                                      );
                                                    }

                                                    if (value == 'delete') {
                                                      showDeleteDialog(
                                                        context,
                                                        item['id'],
                                                      );
                                                    }
                                                  },
                                                  itemBuilder: (context) => [
                                                    PopupMenuItem(
                                                      value: 'view',
                                                      child: Center(
                                                        child: Text('View'),
                                                      ),
                                                    ),
                                                    PopupMenuItem(
                                                      value: 'download',
                                                      child: Center(
                                                        child: Text('Download'),
                                                      ),
                                                    ),
                                                    PopupMenuItem(
                                                      value: 'delete',
                                                      child: Center(
                                                        child: Text(
                                                          'Delete',
                                                          style: TextStyle(
                                                            color: Colors.red,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 10),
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 25,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Skills',
                                    color: AppColors.primary,
                                    weight: FontWeight.w700,
                                    size: 24,
                                  ),

                                  // CustomText(
                                  //   text: '</>',
                                  //   color: Colors.grey,
                                  //   weight: FontWeight.bold,
                                  //   size: 20,
                                  // ),
                                  GestureDetector(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: MediaQuery.of(
                                                context,
                                              ).viewInsets.bottom,
                                            ),
                                            child: Container(
                                              constraints: BoxConstraints(
                                                maxHeight:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    0.8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(16),
                                                  topRight: Radius.circular(16),
                                                ),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 22,
                                                      ),
                                                  child: Column(
                                                    children: [
                                                      CustomText(
                                                        text: 'Add Skill',
                                                        color:
                                                            AppColors.primary,
                                                        weight: FontWeight.bold,
                                                        size: 23,
                                                      ),
                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Skill Name',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint: 'Skill Name',
                                                            isPassword: false,
                                                            controller:
                                                                skillNameController,
                                                            validatorText:
                                                                'Skill Name is required',
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 25),

                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          CustomButAddS(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                context,
                                                              );
                                                            },
                                                            backgroundColor:
                                                                Colors.white,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Cancel',
                                                            colorText: AppColors
                                                                .primary,
                                                          ),

                                                          CustomButAddS(
                                                            backgroundColor:
                                                                AppColors
                                                                    .primary,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Add',
                                                            colorText:
                                                                Colors.white,
                                                            onTap: () async {
                                                              if (skillNameController
                                                                  .text
                                                                  .isNotEmpty) {
                                                                await repo.addSkills([
                                                                  SkillModel(
                                                                    skillId: 0,
                                                                    skillName:
                                                                        skillNameController
                                                                            .text,
                                                                  ),
                                                                ]);

                                                                Navigator.pop(
                                                                  context,
                                                                );

                                                                ScaffoldMessenger.of(
                                                                  context,
                                                                ).showSnackBar(
                                                                  SnackBar(
                                                                    content: Text(
                                                                      "Skill added successfully",
                                                                    ),
                                                                  ),
                                                                );

                                                                skillNameController
                                                                    .clear();

                                                                await getSkills();
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },

                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 10,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.add,
                                          color: Color(0xff5859D0),
                                          size: 24,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 10),
                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                              ),
                              SizedBox(height: 15),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: skills.isEmpty
                                    ? Center(child: Text("No skills added"))
                                    : Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: skills.map((skill) {
                                          return GestureDetector(
                                            onTap: () {
                                              skillNameController.text =
                                                  skill.skillName;
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                builder: (context) {
                                                  return Padding(
                                                    padding: EdgeInsets.only(
                                                      bottom: MediaQuery.of(
                                                        context,
                                                      ).viewInsets.bottom,
                                                    ),
                                                    child: Container(
                                                      constraints:
                                                          BoxConstraints(
                                                            maxHeight:
                                                                MediaQuery.of(
                                                                  context,
                                                                ).size.height *
                                                                0.8,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                              topLeft:
                                                                  Radius.circular(
                                                                    16,
                                                                  ),
                                                              topRight:
                                                                  Radius.circular(
                                                                    16,
                                                                  ),
                                                            ),
                                                      ),
                                                      child: SingleChildScrollView(
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 16,
                                                                vertical: 22,
                                                              ),
                                                          child: Column(
                                                            children: [
                                                              CustomText(
                                                                text:
                                                                    'Edit Skill',
                                                                color: AppColors
                                                                    .primary,
                                                                weight:
                                                                    FontWeight
                                                                        .bold,
                                                                size: 23,
                                                              ),
                                                              SizedBox(
                                                                height: 15,
                                                              ),

                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  CustomText(
                                                                    text:
                                                                        'Skill Name',
                                                                    color: Colors
                                                                        .black,
                                                                    weight:
                                                                        FontWeight
                                                                            .w500,
                                                                    size: 18,
                                                                  ),
                                                                  CustomTextformfield(
                                                                    hint:
                                                                        'Skill Name',
                                                                    isPassword:
                                                                        false,
                                                                    controller:
                                                                        skillNameController,
                                                                    validatorText:
                                                                        'Skill Name is required',
                                                                  ),
                                                                ],
                                                              ),

                                                              SizedBox(
                                                                height: 25,
                                                              ),

                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  CustomButAddS(
                                                                    onTap: () {
                                                                      Navigator.pop(
                                                                        context,
                                                                      );
                                                                    },
                                                                    backgroundColor:
                                                                        Colors
                                                                            .white,
                                                                    colorBorder:
                                                                        AppColors
                                                                            .primary,
                                                                    Text:
                                                                        'Cancel',
                                                                    colorText:
                                                                        AppColors
                                                                            .primary,
                                                                  ),
                                                                  CustomButAddS(
                                                                    backgroundColor:
                                                                        AppColors
                                                                            .primary,
                                                                    colorBorder:
                                                                        AppColors
                                                                            .primary,
                                                                    Text:
                                                                        'Delete',
                                                                    colorText:
                                                                        Colors
                                                                            .white,
                                                                    onTap: () {
                                                                      showDialog(
                                                                        context:
                                                                            context,
                                                                        builder: (_) => AlertDialog(
                                                                          title: Text(
                                                                            "Confirm Delete",
                                                                            style: TextStyle(
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                          ),
                                                                          content: Text(
                                                                            "Are you sure you want to delete this skill?",
                                                                            style: TextStyle(
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                          ),
                                                                          actions: [
                                                                            TextButton(
                                                                              onPressed: () => Navigator.pop(
                                                                                context,
                                                                              ),
                                                                              child: Text(
                                                                                "Cancel",
                                                                              ),
                                                                            ),
                                                                            TextButton(
                                                                              onPressed: () async {
                                                                                await repo.deleteSkill(
                                                                                  skill.skillId!,
                                                                                );

                                                                                ScaffoldMessenger.of(
                                                                                  context,
                                                                                ).showSnackBar(
                                                                                  SnackBar(
                                                                                    content: Text(
                                                                                      "Deleted successfully",
                                                                                    ),
                                                                                  ),
                                                                                );

                                                                                Navigator.pop(
                                                                                  context,
                                                                                ); // confirm
                                                                                Navigator.pop(
                                                                                  context,
                                                                                ); // dialog

                                                                                skillNameController.clear();

                                                                                await getSkills();
                                                                              },
                                                                              child: Text(
                                                                                "Delete",
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      );
                                                                    },
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 10,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Color(
                                                  0xff5845D0,
                                                ).withOpacity(0.1),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Text(
                                                skill.skillName,
                                                style: TextStyle(
                                                  color: Color(0xff5845D0),
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 25,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Experience',
                                    color: AppColors.primary,
                                    weight: FontWeight.w700,
                                    size: 24,
                                  ),

                                  // Icon(
                                  //   CupertinoIcons.briefcase,
                                  //   size: 26,
                                  //   color: Colors.grey,
                                  // ),
                                  GestureDetector(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: MediaQuery.of(
                                                context,
                                              ).viewInsets.bottom,
                                            ),
                                            child: Container(
                                              constraints: BoxConstraints(
                                                maxHeight:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    0.8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(16),
                                                  topRight: Radius.circular(16),
                                                ),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 22,
                                                      ),
                                                  child: Column(
                                                    children: [
                                                      CustomText(
                                                        text: 'Add Experience',
                                                        color:
                                                            AppColors.primary,
                                                        weight: FontWeight.bold,
                                                        size: 23,
                                                      ),
                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Job Title',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint: 'Job title',
                                                            isPassword: false,
                                                            controller:
                                                                jobTitleController,
                                                            validatorText:
                                                                'Job Title is required',

                                                            maxLine: 1,
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text:
                                                                'Organization',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint:
                                                                'Organization',
                                                            isPassword: false,
                                                            controller:
                                                                organizationController,
                                                            validatorText:
                                                                'Organization Name is required',

                                                            maxLine: 1,
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Start date',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomDateTextformfield(
                                                            hint: 'Select date',
                                                            controller:
                                                                startDateController,
                                                            validatorText:
                                                                'Start Date is required',
                                                            onDateSelected: (date) {
                                                              startDateIso = date
                                                                  .toIso8601String();
                                                            },
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'End date',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomDateTextformfield(
                                                            hint: 'Select date',
                                                            controller:
                                                                endDateController,
                                                            validatorText:
                                                                'End Date is required',

                                                            onDateSelected: (date) {
                                                              endDateIso = date
                                                                  .toIso8601String();
                                                            },
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Description',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint:
                                                                'enter your experience description ...',
                                                            isPassword: false,
                                                            controller:
                                                                descriptionController,
                                                            validatorText:
                                                                'Description is required',
                                                            maxLine: 4,
                                                            sizeBorder: 14,
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 25),

                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          CustomButAddS(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                context,
                                                              );
                                                            },
                                                            backgroundColor:
                                                                Colors.white,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Cancel',
                                                            colorText: AppColors
                                                                .primary,
                                                          ),

                                                          CustomButAddS(
                                                            backgroundColor:
                                                                AppColors
                                                                    .primary,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Add',
                                                            colorText:
                                                                Colors.white,

                                                            onTap: () async {
                                                              if (jobTitleController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  organizationController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  startDateController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  endDateController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  descriptionController
                                                                      .text
                                                                      .isNotEmpty) {
                                                                await repo.addExperiences([
                                                                  ExperienceModel(
                                                                    0,
                                                                    jobTitleController
                                                                        .text,
                                                                    organizationController
                                                                        .text,
                                                                    startDateIso ??
                                                                        "",
                                                                    endDateIso ??
                                                                        "",
                                                                    descriptionController
                                                                        .text,
                                                                  ),
                                                                ]);

                                                                Navigator.pop(
                                                                  context,
                                                                );

                                                                ScaffoldMessenger.of(
                                                                  context,
                                                                ).showSnackBar(
                                                                  SnackBar(
                                                                    content: Text(
                                                                      "Experience added successfully",
                                                                    ),
                                                                  ),
                                                                );

                                                                jobTitleController
                                                                    .clear();
                                                                organizationController
                                                                    .clear();
                                                                startDateController
                                                                    .clear();
                                                                endDateController
                                                                    .clear();
                                                                descriptionController
                                                                    .clear();

                                                                await getExperiences();
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 10,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.add,
                                          color: Color(0xff5859D0),
                                          size: 24,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 10),
                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                              ),

                              experiences.isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Text("No experiences added"),
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: experiences.length,
                                      itemBuilder: (context, index) {
                                        final exp = experiences[index];
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 8,
                                          ),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(16),

                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 10,
                                                  ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: CustomText(
                                                          text: exp.jobTitle,
                                                          color: Colors.black,
                                                          weight:
                                                              FontWeight.bold,
                                                          size: 18,
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      //////////
                                                      GestureDetector(
                                                        onTap: () {
                                                          jobTitleController
                                                                  .text =
                                                              exp.jobTitle;
                                                          organizationController
                                                                  .text =
                                                              exp.organization;
                                                          descriptionController
                                                                  .text =
                                                              exp.description;

                                                          startDateController
                                                                  .text =
                                                              formatDate(
                                                                exp.startDate,
                                                              );
                                                          endDateController
                                                                  .text =
                                                              formatDate(
                                                                exp.endDate,
                                                              );

                                                          startDateIso =
                                                              exp.startDate;
                                                          endDateIso =
                                                              exp.endDate;
                                                          showModalBottomSheet(
                                                            context: context,
                                                            isScrollControlled:
                                                                true,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            builder: (context) {
                                                              return Padding(
                                                                padding: EdgeInsets.only(
                                                                  bottom: MediaQuery.of(
                                                                    context,
                                                                  ).viewInsets.bottom,
                                                                ),
                                                                child: Container(
                                                                  constraints: BoxConstraints(
                                                                    maxHeight:
                                                                        MediaQuery.of(
                                                                          context,
                                                                        ).size.height *
                                                                        0.8,
                                                                  ),
                                                                  decoration: BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    borderRadius: BorderRadius.only(
                                                                      topLeft:
                                                                          Radius.circular(
                                                                            16,
                                                                          ),
                                                                      topRight:
                                                                          Radius.circular(
                                                                            16,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  child: SingleChildScrollView(
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            16,
                                                                        vertical:
                                                                            22,
                                                                      ),
                                                                      child: Column(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.start,
                                                                        children: [
                                                                          CustomText(
                                                                            text:
                                                                                'Edit Experience',
                                                                            color:
                                                                                AppColors.primary,
                                                                            weight:
                                                                                FontWeight.bold,
                                                                            size:
                                                                                23,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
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

                                                                                maxLine: 1,
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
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
                                                                                validatorText: 'Organization Name is required',

                                                                                maxLine: 1,
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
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
                                                                                onDateSelected:
                                                                                    (
                                                                                      date,
                                                                                    ) {
                                                                                      startDateIso = date.toIso8601String();
                                                                                    },
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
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

                                                                                onDateSelected:
                                                                                    (
                                                                                      date,
                                                                                    ) {
                                                                                      endDateIso = date.toIso8601String();
                                                                                    },
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Description',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomTextformfield(
                                                                                hint: 'enter your experience description ...',
                                                                                isPassword: false,
                                                                                controller: descriptionController,
                                                                                validatorText: 'Description is required',
                                                                                maxLine: 4,
                                                                                sizeBorder: 14,
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                25,
                                                                          ),

                                                                          Row(
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.spaceBetween,
                                                                            children: [
                                                                              CustomButAddS(
                                                                                backgroundColor: Colors.white,
                                                                                colorBorder: AppColors.primary,
                                                                                Text: 'Delete',
                                                                                colorText: AppColors.primary,

                                                                                onTap: () {
                                                                                  showDialog(
                                                                                    context: context,
                                                                                    builder:
                                                                                        (
                                                                                          _,
                                                                                        ) => AlertDialog(
                                                                                          title: Text(
                                                                                            "Confirm Delete",
                                                                                            style: TextStyle(
                                                                                              fontWeight: FontWeight.w500,
                                                                                            ),
                                                                                          ),
                                                                                          content: Text(
                                                                                            "Are you sure you want to delete this experience?",
                                                                                            style: TextStyle(
                                                                                              fontWeight: FontWeight.w500,
                                                                                            ),
                                                                                          ),
                                                                                          actions: [
                                                                                            TextButton(
                                                                                              onPressed: () => Navigator.pop(
                                                                                                context,
                                                                                              ),
                                                                                              child: Text(
                                                                                                "Cancel",
                                                                                              ),
                                                                                            ),
                                                                                            TextButton(
                                                                                              onPressed: () async {
                                                                                                await repo.deleteExperience(
                                                                                                  exp.id,
                                                                                                );

                                                                                                ScaffoldMessenger.of(
                                                                                                  context,
                                                                                                ).showSnackBar(
                                                                                                  SnackBar(
                                                                                                    content: Text(
                                                                                                      "Deleted successfully",
                                                                                                    ),
                                                                                                  ),
                                                                                                );

                                                                                                Navigator.pop(
                                                                                                  context,
                                                                                                ); // confirm
                                                                                                Navigator.pop(
                                                                                                  context,
                                                                                                ); // dialog

                                                                                                jobTitleController.clear();
                                                                                                organizationController.clear();
                                                                                                startDateController.clear();
                                                                                                endDateController.clear();
                                                                                                descriptionController.clear();

                                                                                                await getExperiences();
                                                                                              },
                                                                                              child: Text(
                                                                                                "Delete",
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                  );
                                                                                },
                                                                              ),

                                                                              CustomButAddS(
                                                                                backgroundColor: AppColors.primary,
                                                                                colorBorder: AppColors.primary,
                                                                                Text: 'Update',
                                                                                colorText: Colors.white,
                                                                                onTap: () async {
                                                                                  await repo.updateExperience(
                                                                                    exp.id,
                                                                                    ExperienceModel(
                                                                                      exp.id,
                                                                                      jobTitleController.text,
                                                                                      organizationController.text,
                                                                                      startDateIso ??
                                                                                          "",
                                                                                      endDateIso ??
                                                                                          "",
                                                                                      descriptionController.text,
                                                                                    ),
                                                                                  );

                                                                                  Navigator.pop(
                                                                                    context,
                                                                                  );

                                                                                  ScaffoldMessenger.of(
                                                                                    context,
                                                                                  ).showSnackBar(
                                                                                    SnackBar(
                                                                                      content: Text(
                                                                                        "Updated successfully",
                                                                                      ),
                                                                                    ),
                                                                                  );

                                                                                  await getExperiences();
                                                                                },
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                left: 10,
                                                              ),
                                                          child: Icon(
                                                            CupertinoIcons
                                                                .square_pencil,
                                                            size: 22,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  if (exp
                                                      .organization
                                                      .isNotEmpty)
                                                    CustomText(
                                                      text: exp.organization,
                                                      color: Colors.black,
                                                      weight: FontWeight.w500,
                                                      size: 14,
                                                    ),
                                                  if (buildDate(
                                                    exp.startDate,
                                                    exp.endDate,
                                                  ).isNotEmpty)
                                                    CustomText(
                                                      text: buildDate(
                                                        exp.startDate,
                                                        exp.endDate,
                                                      ),
                                                      color: Colors.black,
                                                      size: 14,
                                                      weight: FontWeight.w500,
                                                    ),
                                                  SizedBox(height: 5),
                                                  if (exp
                                                      .description
                                                      .isNotEmpty)
                                                    CustomText(
                                                      text: exp.description,
                                                      color:
                                                          Colors.grey.shade600,
                                                      weight: FontWeight.w500,
                                                      size: 14,
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      ///
                      ///
                      ///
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 25,
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Projects',
                                    color: AppColors.primary,
                                    weight: FontWeight.w700,
                                    size: 24,
                                  ),

                                  // Icon(
                                  //   Icons.folder_special_outlined,
                                  //   size: 28,
                                  //   color: Colors.grey,
                                  // ),
                                  GestureDetector(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: MediaQuery.of(
                                                context,
                                              ).viewInsets.bottom,
                                            ),
                                            child: Container(
                                              constraints: BoxConstraints(
                                                maxHeight:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    0.8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(16),
                                                  topRight: Radius.circular(16),
                                                ),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 22,
                                                      ),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      CustomText(
                                                        text: 'Add Project',
                                                        color:
                                                            AppColors.primary,
                                                        weight: FontWeight.bold,
                                                        size: 23,
                                                      ),
                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text:
                                                                'Project Title',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint:
                                                                'Project Title',
                                                            isPassword: false,
                                                            controller:
                                                                projectTitleController,
                                                            validatorText:
                                                                'Job Title is required',

                                                            maxLine: 1,
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Project URL',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint: 'Enter URL',
                                                            isPassword: false,
                                                            controller:
                                                                projectURLController,
                                                            validatorText:
                                                                'Organization Name is required',

                                                            maxLine: 1,
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Start date',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomDateTextformfield(
                                                            hint: 'Select date',
                                                            controller:
                                                                startDateProController,
                                                            validatorText:
                                                                'Start Date is required',

                                                            onDateSelected: (date) {
                                                              startDateProIso = date
                                                                  .toIso8601String();
                                                            },
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'End date',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomDateTextformfield(
                                                            hint: 'Select date',
                                                            controller:
                                                                endDateProController,
                                                            validatorText:
                                                                'End Date is required',

                                                            onDateSelected: (date) {
                                                              endDateProIso = date
                                                                  .toIso8601String();
                                                            },
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text:
                                                                'Technologies',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint:
                                                                'Add technologies separated by commas',
                                                            isPassword: false,
                                                            controller:
                                                                technologiesController,
                                                            validatorText:
                                                                'Technologies is required',
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Description',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            hint:
                                                                'Enter your project description...',
                                                            isPassword: false,
                                                            controller:
                                                                descriptionProController,
                                                            validatorText:
                                                                'Description is required',
                                                            maxLine: 4,
                                                            sizeBorder: 14,
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 25),

                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          CustomButAddS(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                context,
                                                              );
                                                            },
                                                            backgroundColor:
                                                                Colors.white,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Cancel',
                                                            colorText: AppColors
                                                                .primary,
                                                          ),

                                                          CustomButAddS(
                                                            backgroundColor:
                                                                AppColors
                                                                    .primary,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Add',
                                                            colorText:
                                                                Colors.white,

                                                            onTap: () async {
                                                              if (projectTitleController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  projectURLController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  startDateProController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  endDateProController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  technologiesController
                                                                      .text
                                                                      .isNotEmpty &&
                                                                  descriptionProController
                                                                      .text
                                                                      .isNotEmpty) {
                                                                await repo.addProjects([
                                                                  ProjectsModel(
                                                                    0,
                                                                    projectTitleController
                                                                        .text,
                                                                    projectURLController
                                                                        .text,
                                                                    technologiesController
                                                                        .text,
                                                                    startDateProIso ??
                                                                        "",
                                                                    endDateProIso ??
                                                                        "",
                                                                    descriptionProController
                                                                        .text,
                                                                  ),
                                                                ]);

                                                                Navigator.pop(
                                                                  context,
                                                                );

                                                                ScaffoldMessenger.of(
                                                                  context,
                                                                ).showSnackBar(
                                                                  SnackBar(
                                                                    content: Text(
                                                                      "Project added successfully",
                                                                    ),
                                                                  ),
                                                                );

                                                                projectTitleController
                                                                    .clear();
                                                                projectURLController
                                                                    .clear();
                                                                technologiesController
                                                                    .clear();
                                                                startDateProController
                                                                    .clear();
                                                                endDateProController
                                                                    .clear();
                                                                descriptionProController
                                                                    .clear();

                                                                await getProjects();
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 10,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.add,
                                          color: Color(0xff5859D0),
                                          size: 24,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 10),
                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                              ),

                              projects.isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Text("No projects added"),
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: projects.length,
                                      itemBuilder: (context, index) {
                                        final project = projects[index];
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 8,
                                          ),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(16),

                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 10,
                                                  ),

                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: CustomText(
                                                          text: project
                                                              .projectTitle,
                                                          color: Colors.black,
                                                          weight:
                                                              FontWeight.bold,
                                                          size: 18,
                                                          maxLines: 2,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),

                                                      GestureDetector(
                                                        onTap: () {
                                                          projectTitleController
                                                              .text = project
                                                              .projectTitle;
                                                          projectURLController
                                                              .text = project
                                                              .projectURL;
                                                          technologiesController
                                                              .text = project
                                                              .technologies;
                                                          descriptionProController
                                                              .text = project
                                                              .description;

                                                          startDateProController
                                                                  .text =
                                                              formatDate(
                                                                project
                                                                    .startDate,
                                                              );
                                                          endDateProController
                                                                  .text =
                                                              formatDate(
                                                                project.endDate,
                                                              );

                                                          startDateProIso =
                                                              project.startDate;
                                                          endDateProIso =
                                                              project.endDate;
                                                          showModalBottomSheet(
                                                            context: context,
                                                            isScrollControlled:
                                                                true,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            builder: (context) {
                                                              return Padding(
                                                                padding: EdgeInsets.only(
                                                                  bottom: MediaQuery.of(
                                                                    context,
                                                                  ).viewInsets.bottom,
                                                                ),
                                                                child: Container(
                                                                  constraints: BoxConstraints(
                                                                    maxHeight:
                                                                        MediaQuery.of(
                                                                          context,
                                                                        ).size.height *
                                                                        0.8,
                                                                  ),
                                                                  decoration: BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    borderRadius: BorderRadius.only(
                                                                      topLeft:
                                                                          Radius.circular(
                                                                            16,
                                                                          ),
                                                                      topRight:
                                                                          Radius.circular(
                                                                            16,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  child: SingleChildScrollView(
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            16,
                                                                        vertical:
                                                                            22,
                                                                      ),
                                                                      child: Column(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.start,
                                                                        children: [
                                                                          CustomText(
                                                                            text:
                                                                                'Edit Project',
                                                                            color:
                                                                                AppColors.primary,
                                                                            weight:
                                                                                FontWeight.bold,
                                                                            size:
                                                                                23,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Project Title',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomTextformfield(
                                                                                hint: 'Project Title',
                                                                                isPassword: false,
                                                                                controller: projectTitleController,
                                                                                validatorText: 'Job Title is required',

                                                                                maxLine: 1,
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Project URL',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomTextformfield(
                                                                                hint: 'Enter URL',
                                                                                isPassword: false,
                                                                                controller: projectURLController,
                                                                                validatorText: 'Organization Name is required',

                                                                                maxLine: 1,
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Start date',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomDateTextformfield(
                                                                                hint: 'Select date',
                                                                                controller: startDateProController,
                                                                                validatorText: 'Start Date is required',

                                                                                onDateSelected:
                                                                                    (
                                                                                      date,
                                                                                    ) {
                                                                                      startDateProIso = date.toIso8601String();
                                                                                    },
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'End date',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomDateTextformfield(
                                                                                hint: 'Select date',
                                                                                controller: endDateProController,
                                                                                validatorText: 'End Date is required',

                                                                                onDateSelected:
                                                                                    (
                                                                                      date,
                                                                                    ) {
                                                                                      endDateProIso = date.toIso8601String();
                                                                                    },
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Technologies',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomTextformfield(
                                                                                hint: 'Add technologies separated by commas',
                                                                                isPassword: false,
                                                                                controller: technologiesController,
                                                                                validatorText: 'Technologies is required',
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Description',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomTextformfield(
                                                                                hint: 'enter your project description...',
                                                                                isPassword: false,
                                                                                controller: descriptionProController,
                                                                                validatorText: 'Description is required',
                                                                                maxLine: 4,
                                                                                sizeBorder: 14,
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                25,
                                                                          ),

                                                                          Row(
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.spaceBetween,
                                                                            children: [
                                                                              CustomButAddS(
                                                                                backgroundColor: Colors.white,
                                                                                colorBorder: AppColors.primary,
                                                                                Text: 'Delete',
                                                                                colorText: AppColors.primary,
                                                                                onTap: () {
                                                                                  showDialog(
                                                                                    context: context,
                                                                                    builder:
                                                                                        (
                                                                                          _,
                                                                                        ) => AlertDialog(
                                                                                          title: Text(
                                                                                            "Confirm Delete",
                                                                                            style: TextStyle(
                                                                                              fontWeight: FontWeight.w500,
                                                                                            ),
                                                                                          ),
                                                                                          content: Text(
                                                                                            "Are you sure you want to delete this project?",
                                                                                            style: TextStyle(
                                                                                              fontWeight: FontWeight.w500,
                                                                                            ),
                                                                                          ),
                                                                                          actions: [
                                                                                            TextButton(
                                                                                              onPressed: () => Navigator.pop(
                                                                                                context,
                                                                                              ),
                                                                                              child: Text(
                                                                                                "Cancel",
                                                                                              ),
                                                                                            ),
                                                                                            TextButton(
                                                                                              onPressed: () async {
                                                                                                await repo.deleteProject(
                                                                                                  project.id,
                                                                                                );

                                                                                                ScaffoldMessenger.of(
                                                                                                  context,
                                                                                                ).showSnackBar(
                                                                                                  SnackBar(
                                                                                                    content: Text(
                                                                                                      "Deleted successfully",
                                                                                                    ),
                                                                                                  ),
                                                                                                );

                                                                                                Navigator.pop(
                                                                                                  context,
                                                                                                );
                                                                                                Navigator.pop(
                                                                                                  context,
                                                                                                );

                                                                                                projectTitleController.clear();
                                                                                                projectURLController.clear();
                                                                                                technologiesController.clear();
                                                                                                startDateProController.clear();
                                                                                                endDateProController.clear();
                                                                                                descriptionProController.clear();

                                                                                                await getProjects();
                                                                                              },
                                                                                              child: Text(
                                                                                                "Delete",
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                  );
                                                                                },
                                                                              ),

                                                                              CustomButAddS(
                                                                                backgroundColor: AppColors.primary,
                                                                                colorBorder: AppColors.primary,
                                                                                Text: 'Update',
                                                                                colorText: Colors.white,

                                                                                onTap: () async {
                                                                                  await repo.updateProject(
                                                                                    project.id,
                                                                                    ProjectsModel(
                                                                                      project.id,
                                                                                      projectTitleController.text,
                                                                                      projectURLController.text,
                                                                                      technologiesController.text,
                                                                                      startDateProIso ??
                                                                                          "",
                                                                                      endDateProIso ??
                                                                                          "",
                                                                                      descriptionProController.text,
                                                                                    ),
                                                                                  );

                                                                                  Navigator.pop(
                                                                                    context,
                                                                                  );

                                                                                  ScaffoldMessenger.of(
                                                                                    context,
                                                                                  ).showSnackBar(
                                                                                    SnackBar(
                                                                                      content: Text(
                                                                                        "Updated successfully",
                                                                                      ),
                                                                                    ),
                                                                                  );

                                                                                  projectTitleController.clear();
                                                                                  projectURLController.clear();
                                                                                  technologiesController.clear();
                                                                                  startDateProController.clear();
                                                                                  endDateProController.clear();
                                                                                  descriptionProController.clear();

                                                                                  await getProjects();
                                                                                },
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                left: 10,
                                                              ),
                                                          child: Icon(
                                                            CupertinoIcons
                                                                .square_pencil,
                                                            size: 22,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  if (project
                                                      .projectURL
                                                      .isNotEmpty)
                                                    CustomText(
                                                      text: project.projectURL,
                                                      color: Colors.black,
                                                      weight: FontWeight.w500,
                                                      size: 14,
                                                    ),

                                                  if (buildDate(
                                                    project.startDate,
                                                    project.endDate,
                                                  ).isNotEmpty)
                                                    CustomText(
                                                      text: buildDate(
                                                        project.startDate,
                                                        project.endDate,
                                                      ),
                                                      color: Colors.black,
                                                      size: 14,
                                                      weight: FontWeight.w500,
                                                    ),
                                                  SizedBox(height: 5),
                                                  if (project
                                                      .technologies
                                                      .isNotEmpty)
                                                    CustomText(
                                                      text:
                                                          project.technologies,
                                                      color:
                                                          Colors.blue.shade600,
                                                      weight: FontWeight.w500,
                                                      size: 14,
                                                    ),
                                                  SizedBox(height: 5),
                                                  if (project
                                                      .description
                                                      .isNotEmpty)
                                                    CustomText(
                                                      text: project.description,
                                                      color:
                                                          Colors.grey.shade600,
                                                      weight: FontWeight.w500,
                                                      size: 14,
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 25,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Communication Links',
                                    color: AppColors.primary,
                                    weight: FontWeight.w700,
                                    size: 24,
                                  ),

                                  // Icon(
                                  //   CupertinoIcons.link,
                                  //   size: 26,
                                  //   color: Colors.grey,
                                  // ),
                                  GestureDetector(
                                    onTap: () {
                                      selectedCategory = null;
                                      urlController.clear();
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: MediaQuery.of(
                                                context,
                                              ).viewInsets.bottom,
                                            ),
                                            child: Container(
                                              constraints: BoxConstraints(
                                                maxHeight:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    0.8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(16),
                                                  topRight: Radius.circular(16),
                                                ),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 22,
                                                      ),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      CustomText(
                                                        text: 'Add Link',
                                                        color:
                                                            AppColors.primary,
                                                        weight: FontWeight.bold,
                                                        size: 23,
                                                      ),
                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'Category',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          DropdownButtonFormField<
                                                            String
                                                          >(
                                                            value:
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
                                                                ].contains(
                                                                  selectedCategory,
                                                                )
                                                                ? selectedCategory
                                                                : null,
                                                            hint: Text(
                                                              "Select Category",
                                                            ),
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
                                                                          item
                                                                              .substring(
                                                                                1,
                                                                              )
                                                                              .toLowerCase(),
                                                                    ),
                                                                  );
                                                                }).toList(),
                                                            onChanged: (value) {
                                                              setState(() {
                                                                selectedCategory =
                                                                    value;
                                                              });
                                                            },
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 15),

                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          CustomText(
                                                            text: 'URL',
                                                            color: Colors.black,
                                                            weight:
                                                                FontWeight.w500,
                                                            size: 18,
                                                          ),
                                                          CustomTextformfield(
                                                            maxLine: 1,
                                                            hint: 'Enter URL',
                                                            isPassword: false,
                                                            controller:
                                                                urlController,
                                                            validatorText:
                                                                'URL is required',
                                                          ),
                                                        ],
                                                      ),

                                                      SizedBox(height: 25),

                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          CustomButAddS(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                context,
                                                              );
                                                            },
                                                            backgroundColor:
                                                                Colors.white,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Cancel',
                                                            colorText: AppColors
                                                                .primary,
                                                          ),

                                                          CustomButAddS(
                                                            backgroundColor:
                                                                AppColors
                                                                    .primary,
                                                            colorBorder:
                                                                AppColors
                                                                    .primary,
                                                            Text: 'Add',
                                                            colorText:
                                                                Colors.white,
                                                            onTap: () async {
                                                              if (selectedCategory !=
                                                                      null &&
                                                                  urlController
                                                                      .text
                                                                      .isNotEmpty) {
                                                                await repo.addLinks([
                                                                  LinkModel(
                                                                    0,
                                                                    selectedCategory ??
                                                                        "",
                                                                    urlController
                                                                        .text,
                                                                  ),
                                                                ]);

                                                                Navigator.pop(
                                                                  context,
                                                                );

                                                                ScaffoldMessenger.of(
                                                                  context,
                                                                ).showSnackBar(
                                                                  SnackBar(
                                                                    content: Text(
                                                                      "Link added successfully",
                                                                    ),
                                                                  ),
                                                                );

                                                                urlController
                                                                    .clear();
                                                                selectedCategory =
                                                                    null;

                                                                await getLinks();
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.08,
                                            ),
                                            blurRadius: 10,
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.add,
                                          color: Color(0xff5859D0),
                                          size: 24,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 10),

                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                              ),

                              links.isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: Text("No links added"),
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: links.length,
                                      itemBuilder: (context, index) {
                                        final link = links[index];
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 8,
                                          ),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(16),

                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 10,
                                                  ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      CustomText(
                                                        text:
                                                            link
                                                                .category
                                                                .isNotEmpty
                                                            ? link.category[0] +
                                                                  link.category
                                                                      .substring(
                                                                        1,
                                                                      )
                                                                      .toLowerCase()
                                                            : "",
                                                        color: Colors.black,
                                                        weight: FontWeight.bold,
                                                        size: 17,
                                                      ),
                                                      //****************** Edit  Communication Links
                                                      GestureDetector(
                                                        onTap: () {
                                                          selectedCategory =
                                                              link.category;
                                                          urlController.text =
                                                              link.url;
                                                          showModalBottomSheet(
                                                            context: context,
                                                            isScrollControlled:
                                                                true,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            builder: (context) {
                                                              return Padding(
                                                                padding: EdgeInsets.only(
                                                                  bottom: MediaQuery.of(
                                                                    context,
                                                                  ).viewInsets.bottom,
                                                                ),
                                                                child: Container(
                                                                  constraints: BoxConstraints(
                                                                    maxHeight:
                                                                        MediaQuery.of(
                                                                          context,
                                                                        ).size.height *
                                                                        0.8,
                                                                  ),
                                                                  decoration: BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    borderRadius: BorderRadius.only(
                                                                      topLeft:
                                                                          Radius.circular(
                                                                            16,
                                                                          ),
                                                                      topRight:
                                                                          Radius.circular(
                                                                            16,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  child: SingleChildScrollView(
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            16,
                                                                        vertical:
                                                                            22,
                                                                      ),
                                                                      child: Column(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.start,
                                                                        children: [
                                                                          CustomText(
                                                                            text:
                                                                                'Edit Link',
                                                                            color:
                                                                                AppColors.primary,
                                                                            weight:
                                                                                FontWeight.bold,
                                                                            size:
                                                                                23,
                                                                          ),
                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'Category',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              DropdownButtonFormField<
                                                                                String
                                                                              >(
                                                                                value:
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
                                                                                    ].contains(
                                                                                      selectedCategory,
                                                                                    )
                                                                                    ? selectedCategory
                                                                                    : null,
                                                                                hint: Text(
                                                                                  "Select Category",
                                                                                ),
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
                                                                                    ].map(
                                                                                      (
                                                                                        item,
                                                                                      ) {
                                                                                        return DropdownMenuItem(
                                                                                          value: item,
                                                                                          child: Text(
                                                                                            item[0] +
                                                                                                item
                                                                                                    .substring(
                                                                                                      1,
                                                                                                    )
                                                                                                    .toLowerCase(),
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                    ).toList(),
                                                                                onChanged:
                                                                                    (
                                                                                      value,
                                                                                    ) {
                                                                                      setState(
                                                                                        () {
                                                                                          selectedCategory = value;
                                                                                        },
                                                                                      );
                                                                                    },
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                15,
                                                                          ),

                                                                          Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              CustomText(
                                                                                text: 'URL',
                                                                                color: Colors.black,
                                                                                weight: FontWeight.w500,
                                                                                size: 18,
                                                                              ),
                                                                              CustomTextformfield(
                                                                                maxLine: 1,
                                                                                hint: 'Enter URL',
                                                                                isPassword: false,
                                                                                controller: urlController,
                                                                                validatorText: 'URL is required',
                                                                              ),
                                                                            ],
                                                                          ),

                                                                          SizedBox(
                                                                            height:
                                                                                25,
                                                                          ),

                                                                          Row(
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.spaceBetween,
                                                                            children: [
                                                                              CustomButAddS(
                                                                                backgroundColor: Colors.white,
                                                                                colorBorder: AppColors.primary,
                                                                                Text: 'Delete',
                                                                                colorText: AppColors.primary,

                                                                                onTap: () {
                                                                                  showDialog(
                                                                                    context: context,
                                                                                    builder:
                                                                                        (
                                                                                          _,
                                                                                        ) => AlertDialog(
                                                                                          title: Text(
                                                                                            "Confirm Delete",
                                                                                          ),
                                                                                          content: Text(
                                                                                            "Are you sure you want to delete this link?",
                                                                                          ),
                                                                                          actions: [
                                                                                            TextButton(
                                                                                              onPressed: () => Navigator.pop(
                                                                                                context,
                                                                                              ),
                                                                                              child: Text(
                                                                                                "Cancel",
                                                                                              ),
                                                                                            ),
                                                                                            TextButton(
                                                                                              onPressed: () async {
                                                                                                await repo.deleteLink(
                                                                                                  link.id!,
                                                                                                );

                                                                                                ScaffoldMessenger.of(
                                                                                                  context,
                                                                                                ).showSnackBar(
                                                                                                  SnackBar(
                                                                                                    content: Text(
                                                                                                      "Deleted successfully",
                                                                                                    ),
                                                                                                  ),
                                                                                                );

                                                                                                Navigator.pop(
                                                                                                  context,
                                                                                                ); // confirm
                                                                                                Navigator.pop(
                                                                                                  context,
                                                                                                ); // dialog

                                                                                                urlController.clear();
                                                                                                selectedCategory = null;

                                                                                                await getLinks();
                                                                                              },
                                                                                              child: Text(
                                                                                                "Delete",
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                  );
                                                                                },
                                                                              ),

                                                                              CustomButAddS(
                                                                                backgroundColor: AppColors.primary,
                                                                                colorBorder: AppColors.primary,
                                                                                Text: 'Update',
                                                                                colorText: Colors.white,

                                                                                onTap: () async {
                                                                                  if (selectedCategory ==
                                                                                          null ||
                                                                                      urlController.text.trim().isEmpty) {
                                                                                    ScaffoldMessenger.of(
                                                                                      context,
                                                                                    ).showSnackBar(
                                                                                      SnackBar(
                                                                                        content: Text(
                                                                                          "Please fill all fields",
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                    return;
                                                                                  }
                                                                                  ;

                                                                                  await repo.updateLink(
                                                                                    link.id!,
                                                                                    LinkModel(
                                                                                      link.id,
                                                                                      selectedCategory!,
                                                                                      urlController.text.trim(),
                                                                                    ),
                                                                                  );

                                                                                  Navigator.pop(
                                                                                    context,
                                                                                  );

                                                                                  ScaffoldMessenger.of(
                                                                                    context,
                                                                                  ).showSnackBar(
                                                                                    SnackBar(
                                                                                      content: Text(
                                                                                        "Updated successfully",
                                                                                      ),
                                                                                    ),
                                                                                  );

                                                                                  urlController.clear();
                                                                                  selectedCategory = null;

                                                                                  await getLinks();
                                                                                },
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                        child: Icon(
                                                          CupertinoIcons
                                                              .square_pencil,
                                                          size: 22,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  GestureDetector(
                                                    onTap: () async {
                                                      final uri = Uri.parse(
                                                        link.url,
                                                      );
                                                      if (await canLaunchUrl(
                                                        uri,
                                                      )) {
                                                        await launchUrl(
                                                          uri,
                                                          mode: LaunchMode
                                                              .externalApplication,
                                                        );
                                                      }
                                                    },
                                                    child: Text(
                                                      link.url,
                                                      style: TextStyle(
                                                        color: Colors.blue,
                                                        fontSize: 14,
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                        decorationColor:
                                                            Colors.blue,
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 25,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: 'Auto-Fill ',
                                    color: AppColors.primary,
                                    weight: FontWeight.w700,
                                    size: 22,
                                  ),
                                  CustomText(
                                    text: 'from CV',
                                    color: Color(0xff1ca37b),
                                    weight: FontWeight.w700,
                                    size: 22,
                                  ),
                                ],
                              ),
                              Center(
                                child: CustomText(
                                  text:
                                      """Upload your CV and we'll automatically fill your profile using AI.""",
                                  color: Colors.grey,
                                  weight: FontWeight.w500,
                                  size: 14,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(height: 10),

                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Colors.grey.shade300,
                              ),

                              SizedBox(height: 15),
                              DottedBorder(
                                borderType: BorderType.RRect,
                                radius: Radius.circular(12),
                                dashPattern: [6, 4],
                                color: Color(0xff1ca37b),
                                strokeWidth: 2,
                                child: Container(
                                  width: double.infinity,
                                  alignment: Alignment.center,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 20),
                                      Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          color: Color(0xffe4f2ee),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: SvgPicture.asset(
                                            "assets/images/icons/artificial-intelligence-08.svg",

                                            color: Color(0xff1ca37b),
                                          ),
                                        ),
                                      ),

                                      SizedBox(height: 10),
                                      CustomText(
                                        text: 'Upload your CV',
                                        color: Colors.black,
                                        weight: FontWeight.w700,
                                        size: 18,
                                      ),

                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 25,
                                          vertical: 5,
                                        ),
                                        child: CustomText(
                                          text:
                                              'Upload your PDF resume and let AI fill your profile automatically',
                                          color: Colors.grey,
                                          weight: FontWeight.w500,
                                          size: 14,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      GestureDetector(
                                        onTap: () async {
                                          final file = await FilePicker.platform
                                              .pickFiles(
                                                type: FileType.custom,
                                                allowedExtensions: ['pdf'],
                                              );

                                          if (file == null) return;

                                          final path = file.files.single.path;
                                          if (path == null) return;

                                          try {
                                            final res = await repo.uploadResume(
                                              path,
                                            );
                                            final resumeId = res['id'];

                                            showAutoFillDialog(resumeId);

                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "Uploaded successfully",
                                                ),
                                              ),
                                            );

                                            await loadResume();
                                          } catch (e) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text("Upload failed"),
                                              ),
                                            );
                                          }
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                          ),
                                          child: Container(
                                            height: 40,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Color(0xff1ca37b),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Center(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 5,
                                                        ),
                                                    child: Icon(
                                                      Icons
                                                          .file_upload_outlined,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  CustomText(
                                                    text: 'Select PDF File',
                                                    color: Colors.white,
                                                    weight: FontWeight.w600,
                                                    size: 17,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 10,
                                        ),
                                        child: CustomText(
                                          text: 'PDF only • Max 10 MB',
                                          color: Colors.grey,
                                          weight: FontWeight.w500,
                                          size: 14,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () async {
                            bool? confirm = await showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              builder: (context) {
                                return Container(
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(25),
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "Logout",
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Are you sure you want to log out?",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 16,
                                        ),
                                      ),
                                      SizedBox(height: 25),

                                      Row(
                                        children: [
                                          Expanded(
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.grey.shade300,
                                                foregroundColor: Colors.black,
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 14,
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                              ),
                                              onPressed: () {
                                                Navigator.pop(context, false);
                                              },
                                              child: CustomText(
                                                text: 'Cancel',
                                                color: AppColors.primary,
                                                weight: FontWeight.w500,
                                                size: 16,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 12),
                                          Expanded(
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.grey.shade300,
                                                foregroundColor: Colors.black,
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 14,
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                              ),
                                              onPressed: () {
                                                Navigator.pop(context, true);
                                              },
                                              child: CustomText(
                                                text: 'Yes, Logout',
                                                color: Colors.red,
                                                weight: FontWeight.w500,
                                                size: 16,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );

                            if (confirm == true) {
                              await PrefHelper.clearToken();

                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (_) => LoginView()),
                                (route) => false,
                              );
                            }
                          },
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                ),
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.9),
                                  blurRadius: 6,
                                  offset: Offset(0, -2),
                                ),
                              ],

                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.logout, color: Colors.red, size: 22),
                                SizedBox(width: 10),
                                Text(
                                  "Logout",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
