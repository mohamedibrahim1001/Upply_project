import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/home/job_details.dart/data/Job_Details_Model.dart';
import 'package:upply_app/features/home/job_details.dart/data/feedback_model.dart';
import 'package:upply_app/features/home/job_details.dart/data/job_details_repo.dart';
import 'package:upply_app/features/home/job_details.dart/view/Job_Description_view.dart';
import 'package:upply_app/features/home/job_details.dart/view/feedback_view.dart';
import 'package:upply_app/features/home/job_details.dart/view/skills_view.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/root.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormField.dart';
import 'package:url_launcher/url_launcher.dart';

class RootJobDetails extends StatefulWidget {
  final int jobId;
  const RootJobDetails({super.key, required this.jobId});

  @override
  State<RootJobDetails> createState() => _RootJobDetailsState();
}

class _RootJobDetailsState extends State<RootJobDetails> {
  late TextEditingController coverLaterController;
  bool isApplying = false;
  List<dynamic> resumes = [];

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  Map<String, dynamic>? resume;
  bool isLoadingResume = true;

  int? selectedResumeId;
  String selectedResumeName = '';

  bool isAnalyzing = false;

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
  void dispose() {
    coverLaterController.dispose();
    super.dispose();
  }

  JobDetailsModel? job;
  bool isLoading = true;
  JobDetailsRepo repo = JobDetailsRepo();

  Future<void> getJobDetails() async {
    final result = await repo.getJobDetails(widget.jobId);

    if (!mounted) return;

    setState(() {
      job = result;
      isLoading = false;
    });
  }

  Future<void> loadResumes() async {
    final data = await profileRepo.getAllResumes();

    setState(() {
      resumes = data;
    });
  }

  void showLoadingSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text(
                "Analyzing your resume...",
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    getJobDetails();
    checkIfBookmarked();
    loadResume();

    loadResumes();

    coverLaterController = TextEditingController();
  }

  bool isBookmarked = false;
  final bookmarkRepo = BookmarkRepo();

  Future<void> checkIfBookmarked() async {
    final bookmarks = await bookmarkRepo.getBookmarks();
    final found = bookmarks.any((b) => b['id'] == widget.jobId);
    if (mounted) setState(() => isBookmarked = found);
  }

  List<String> extractEmails(String text) {
    final regex = RegExp(r'\b[\w\.-]+@[\w\.-]+\.\w{2,4}\b');
    return regex.allMatches(text).map((e) => e.group(0)!).toList();
  }

  List<String> extractPhones(String text) {
    final regex = RegExp(r'(\+?2?01[0-9]{9})');
    return regex.allMatches(text).map((e) => e.group(0)!).toList();
  }

  String? extractLink(String text) {
    final linkRegex = RegExp(r'(https?:\/\/[^\s]+)');
    final match = linkRegex.firstMatch(text);
    return match?.group(0);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: AppColors.primary2,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (job == null) {
      return const Scaffold(
        body: Center(child: Text("Failed to load job details")),
      );
    }
    final emails = extractEmails(job!.description);
    final phones = extractPhones(job!.description);
    final link = extractLink(job!.description);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.primary2,
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xff2D236A), Color(0xff5845D0)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                          ),
                        ),

                        CustomText(
                          text: 'Job Details',
                          color: Colors.white,
                          weight: FontWeight.bold,
                          size: 24,
                        ),

                        GestureDetector(
                          onTap: () async {
                            if (isBookmarked) {
                              await bookmarkRepo.removeBookmark(widget.jobId);
                            } else {
                              await bookmarkRepo.addBookmark(widget.jobId);
                            }
                            setState(() => isBookmarked = !isBookmarked);
                          },
                          child: Icon(
                            isBookmarked
                                ? Icons.bookmark
                                : Icons.bookmark_outline,
                            size: 33,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if ((job?.organizationName ?? '').isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: Color(0xff6B5DC1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: CustomText(
                            text: job!.organizationName[0],
                            color: Colors.white,
                            weight: FontWeight.bold,
                            size: 36,
                          ),
                        ),
                      ),
                    ),

                  /// 👇 Title
                  CustomText(
                    text: job?.title ?? '',
                    color: Colors.white,
                    weight: FontWeight.bold,
                    size: 18,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  /// 👇 Organization
                  if ((job?.organizationName ?? '').isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.apartment_outlined,
                          size: 19,
                          color: Colors.white,
                        ),
                        SizedBox(width: 2),
                        CustomText(
                          text: job!.organizationName,
                          color: Colors.white,
                          weight: FontWeight.w500,
                          size: 15,
                        ),
                      ],
                    ),

                  if ((job?.location ?? '').isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: Colors.white,
                        ),

                        Flexible(
                          child: CustomText(
                            text: job!.location,
                            color: Colors.white,
                            weight: FontWeight.w500,
                            size: 15,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if ((job?.type ?? '').isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: _buildBox(
                            icon: CupertinoIcons.briefcase,
                            text: job!.type,
                          ),
                        ),

                      if ((job?.seniority ?? '').isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: _buildBox(
                            icon: Icons.trending_up,
                            text: job!.seniority,
                          ),
                        ),

                      if ((job?.model ?? '').isNotEmpty)
                        _buildBox(icon: CupertinoIcons.globe, text: job!.model),
                    ],
                  ),
                ],
              ),
            ),

            const TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: Color(0xff5845D0),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xff5845D0),
              tabs: [
                Tab(text: "Description"),
                Tab(text: "Skills"),
              ],
            ),

            Expanded(
              child: TabBarView(
                children: [
                  JobDescriptionView(description: job!.description),
                  SkillsView(skills: job!.skills),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(
                bottom: 15,
                top: 10,
                left: 15,
                right: 15,
              ),

              child: Column(
                children: [
                  CustomBut(
                    onTap: () {
                      if ((job?.jobSource ?? '').toLowerCase() == 'external') {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) {
                            return Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(25),
                                ),
                              ),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 5,
                                      margin: EdgeInsets.only(bottom: 15),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),

                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary2,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          width: 1.5,
                                          color: Colors.blue.shade100,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: Colors.blue.shade100,
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(6),
                                                topRight: Radius.circular(6),
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                  ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    height: 35,
                                                    width: 35,
                                                    decoration: BoxDecoration(
                                                      color: Colors.blue,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: Icon(
                                                        CupertinoIcons.globe,
                                                        color: Colors.white,
                                                        size: 20,
                                                      ),
                                                    ),
                                                  ),

                                                  SizedBox(width: 8),

                                                  CustomText(
                                                    text: 'Apply Externally',
                                                    color: Colors.blue,
                                                    weight: FontWeight.bold,
                                                    size: 20,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                          Padding(
                                            padding: const EdgeInsets.all(10),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomText(
                                                  text:
                                                      'To apply, please use the contact method or external link provided by the recruiter below:',
                                                  color: Colors.grey.shade600,
                                                  weight: FontWeight.w500,
                                                  size: 16,
                                                ),

                                                SizedBox(height: 10),

                                                Column(
                                                  children: [
                                                    ...emails.map(
                                                      (e) => _buildContactItem(
                                                        text: e,
                                                        icon: Icons
                                                            .email_outlined,
                                                        color: Colors.blue,
                                                        onTap: () async {
                                                          final uri = Uri.parse(
                                                            'mailto:$e',
                                                          );
                                                          await launchUrl(uri);
                                                        },
                                                      ),
                                                    ),

                                                    ...phones.map(
                                                      (p) => _buildContactItem(
                                                        text: p,
                                                        icon: Icons.phone,
                                                        color: Colors.blue,
                                                        onTap: () async {
                                                          final cleaned = p
                                                              .replaceAll(
                                                                '+',
                                                                '',
                                                              );
                                                          final uri = Uri.parse(
                                                            'https://wa.me/$cleaned',
                                                          );
                                                          await launchUrl(uri);
                                                        },
                                                      ),
                                                    ),

                                                    if (link != null)
                                                      _buildContactItem(
                                                        text:
                                                            'Open Application Link',
                                                        icon: Icons.link,
                                                        color: Colors.blue,
                                                        onTap: () async {
                                                          final uri = Uri.parse(
                                                            link,
                                                          );
                                                          await launchUrl(
                                                            uri,
                                                            mode: LaunchMode
                                                                .externalApplication,
                                                          );
                                                        },
                                                      ),

                                                    if (emails.isEmpty &&
                                                        phones.isEmpty &&
                                                        link == null)
                                                      CustomText(
                                                        text:
                                                            'No contact available',
                                                        color: Colors.grey,
                                                        weight: FontWeight.w500,
                                                        size: 16,
                                                      ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(height: 15),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      } else {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) {
                            return Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(25),
                                ),
                              ),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 5,
                                      margin: EdgeInsets.only(bottom: 15),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[300],
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),

                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),

                                            border: Border.all(
                                              color: Colors.grey.shade400,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        right: 4,
                                                      ),
                                                  child: Image.asset(
                                                    'assets/images/logo/PDF.png',
                                                    width: 26,
                                                  ),
                                                ),

                                                Expanded(
                                                  child: CustomText(
                                                    text: isLoadingResume
                                                        ? 'Loading...'
                                                        : selectedResumeName
                                                              .isNotEmpty
                                                        ? selectedResumeName
                                                        : 'No resume selected',
                                                    color: Colors.black,
                                                    weight: FontWeight.bold,
                                                    size: 16,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),

                                                PopupMenuButton<String>(
                                                  onSelected: (value) async {
                                                    if (value == 'profile') {
                                                      setState(() {
                                                        selectedResumeId =
                                                            resume?['id'];
                                                        selectedResumeName =
                                                            resume?['fileName'] ??
                                                            '';
                                                      });
                                                    }

                                                    if (value == 'upload') {
                                                      final file =
                                                          await FilePicker
                                                              .platform
                                                              .pickFiles(
                                                                type: FileType
                                                                    .custom,
                                                                allowedExtensions:
                                                                    ['pdf'],
                                                              );

                                                      if (file == null) return;

                                                      final path = file
                                                          .files
                                                          .single
                                                          .path;
                                                      if (path == null) return;

                                                      try {
                                                        final res =
                                                            await profileRepo
                                                                .uploadResume(
                                                                  path,
                                                                );

                                                        setState(() {
                                                          selectedResumeId =
                                                              res['id'];
                                                          selectedResumeName =
                                                              res['fileName'];
                                                        });

                                                        ScaffoldMessenger.of(
                                                          context,
                                                        ).showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              "Uploaded successfully",
                                                            ),
                                                          ),
                                                        );
                                                      } catch (e) {
                                                        setState(() {
                                                          isApplying = false;
                                                        });

                                                        print("ERROR: $e");

                                                        ScaffoldMessenger.of(
                                                          context,
                                                        ).showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              e.toString(),
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                    }
                                                  },
                                                  color: Colors.white,
                                                  itemBuilder: (context) => [
                                                    PopupMenuItem(
                                                      value: 'upload',
                                                      child: Text(
                                                        "Upload from device",
                                                      ),
                                                    ),
                                                    if (resume != null)
                                                      PopupMenuItem(
                                                        value: 'profile',
                                                        child: Text(
                                                          resume!['fileName'],
                                                        ),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: 'Cover Letter (Optional)',
                                          color: Colors.black,
                                          weight: FontWeight.bold,
                                          size: 18,
                                        ),
                                        CustomTextformfield(
                                          hint:
                                              """Tell the recruiter why you're a great fit…""",
                                          isPassword: false,
                                          maxLine: 5,
                                          controller: coverLaterController,

                                          color: Colors.white,
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 30),

                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 20,
                                      ),
                                      child: CustomBut(
                                        onTap: isApplying
                                            ? null
                                            : () async {
                                                if (isApplying) return;

                                                if (selectedResumeId == null) {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Please select a resume",
                                                      ),
                                                    ),
                                                  );
                                                  return;
                                                }
                                                print("jobId: ${widget.jobId}");
                                                print(
                                                  "resumeId: $selectedResumeId",
                                                );
                                                print(
                                                  "cover: ${coverLaterController.text}",
                                                );
                                                setState(() {
                                                  isApplying = true;
                                                });

                                                try {
                                                  await api.post(
                                                    '/applications',
                                                    {
                                                      "jobId": widget.jobId,
                                                      "resumeId":
                                                          selectedResumeId,
                                                      "coverLetter":
                                                          coverLaterController
                                                              .text
                                                              .trim()
                                                              .isEmpty
                                                          ? ""
                                                          : coverLaterController
                                                                .text
                                                                .trim(),
                                                    },
                                                  );

                                                  setState(() {
                                                    isApplying = false;
                                                  });

                                                  showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return Dialog(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadiusGeometry.circular(
                                                                24,
                                                              ),
                                                        ),
                                                        child: Container(
                                                          width: 400,
                                                          height: 550,

                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  24,
                                                                ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  16,
                                                                ),
                                                            child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SizedBox(
                                                                  height: 30,
                                                                ),
                                                                Image.asset(
                                                                  'assets/images/logo/success.png',
                                                                  width: 200,
                                                                ),

                                                                SizedBox(
                                                                  height: 10,
                                                                ),
                                                                CustomText(
                                                                  text:
                                                                      'Congratulations!',
                                                                  color: AppColors
                                                                      .primary,
                                                                  weight:
                                                                      FontWeight
                                                                          .bold,
                                                                  size: 25,
                                                                ),

                                                                SizedBox(
                                                                  height: 5,
                                                                ),

                                                                Center(
                                                                  child: Text(
                                                                    'Your application has been successfully submitted. You can track the progress of your application through the applications menu.',
                                                                    style: TextStyle(
                                                                      color: Colors
                                                                          .grey
                                                                          .shade600,
                                                                    ),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                  ),
                                                                ),

                                                                SizedBox(
                                                                  height: 20,
                                                                ),

                                                                GestureDetector(
                                                                  onTap: () {
                                                                    Navigator.pushAndRemoveUntil(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder: (_) => const Root(
                                                                          initialIndex:
                                                                              0,
                                                                        ),
                                                                      ),
                                                                      (route) =>
                                                                          false,
                                                                    );
                                                                  },
                                                                  child: Container(
                                                                    height: 42,
                                                                    width: double
                                                                        .infinity,
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .primary,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                      border: Border.all(
                                                                        color: AppColors
                                                                            .primary,
                                                                      ),
                                                                    ),
                                                                    child: Center(
                                                                      child: CustomText(
                                                                        text:
                                                                            'Back To Home',
                                                                        color: Colors
                                                                            .white,
                                                                        weight:
                                                                            FontWeight.w500,
                                                                        size:
                                                                            17,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),

                                                                SizedBox(
                                                                  height: 10,
                                                                ),

                                                                GestureDetector(
                                                                  onTap: () {
                                                                    Navigator.pushAndRemoveUntil(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder: (_) => const Root(
                                                                          initialIndex:
                                                                              1,
                                                                        ),
                                                                      ),
                                                                      (route) =>
                                                                          false,
                                                                    );
                                                                  },

                                                                  child: Container(
                                                                    height: 42,
                                                                    width: double
                                                                        .infinity,
                                                                    decoration: BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            10,
                                                                          ),
                                                                      border: Border.all(
                                                                        color: AppColors
                                                                            .primary,
                                                                      ),
                                                                    ),
                                                                    child: Center(
                                                                      child: CustomText(
                                                                        text:
                                                                            'See Applied Job',
                                                                        color: AppColors
                                                                            .primary,
                                                                        weight:
                                                                            FontWeight.w500,
                                                                        size:
                                                                            17,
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

                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Failed to apply, try again",
                                                      ),
                                                    ),
                                                  );
                                                }
                                              },
                                        backgroundColor: Color(0xff5845D0),

                                        colorBorder: Color(0xff5845D0),
                                        Text: isApplying
                                            ? 'Applying ...'
                                            : 'Submit Application',
                                        colorText: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    },
                    backgroundColor: Color(0xff5845D0),
                    colorBorder: Color(0xff5845D0),
                    Text: (job?.jobSource ?? '').toLowerCase() == 'external'
                        ? 'Apply Externally'
                        : 'Apply Now',
                    colorText: Colors.white,
                  ),

                  SizedBox(height: 10),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setModalState) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.of(
                                    context,
                                  ).viewInsets.bottom,
                                ),
                                child: Container(
                                  constraints: BoxConstraints(
                                    maxHeight:
                                        MediaQuery.of(context).size.height *
                                        0.8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16),
                                      topRight: Radius.circular(16),
                                    ),
                                  ),
                                  child: isAnalyzing
                                      ? SizedBox(
                                          height: 250,
                                          child: Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Lottie.asset(
                                                  'assets/animations/Loading animation blue.json',
                                                  width: 150,
                                                  repeat: true,
                                                  
                                                ),
                                                SizedBox(height: 15),
                                                Text(
                                                  "Analyzing your resume...",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    color: Colors.blueAccent.shade700,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      : SingleChildScrollView(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 22,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Center(
                                                  child: CustomText(
                                                    text: 'AI Resume Analysis',
                                                    color: AppColors.primary,
                                                    weight: FontWeight.bold,
                                                    size: 24,
                                                  ),
                                                ),
                                                Center(
                                                  child: CustomText(
                                                    text:
                                                        'Select a resume to analyze against this position',
                                                    color: Colors.grey.shade600,
                                                    weight: FontWeight.w400,
                                                    size: 16,
                                                  ),
                                                ),
                                                SizedBox(height: 15),

                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text: 'Target Resume',
                                                      color: Colors.black,
                                                      weight: FontWeight.w500,
                                                      size: 16,
                                                    ),

                                                    const SizedBox(height: 5),

                                                    PopupMenuButton<dynamic>(
                                                      onSelected: (value) async {
                                                        if (value == 'upload') {
                                                          final file =
                                                              await FilePicker
                                                                  .platform
                                                                  .pickFiles(
                                                                    type: FileType
                                                                        .custom,
                                                                    allowedExtensions:
                                                                        ['pdf'],
                                                                  );

                                                          if (file == null)
                                                            return;

                                                          final path = file
                                                              .files
                                                              .single
                                                              .path;
                                                          if (path == null)
                                                            return;

                                                          final res =
                                                              await profileRepo
                                                                  .uploadResume(
                                                                    path,
                                                                  );

                                                          setState(() {
                                                            selectedResumeId =
                                                                res['id'];
                                                            selectedResumeName =
                                                                res['fileName'];
                                                          });

                                                          setModalState(() {});
                                                          await loadResumes();
                                                        } else {
                                                          setState(() {
                                                            selectedResumeId =
                                                                value['id'];
                                                            selectedResumeName =
                                                                value['fileName'];
                                                          });

                                                          setModalState(() {});
                                                        }

                                                        Navigator.pop(context);
                                                      },

                                                      itemBuilder: (context) => [
                                                        const PopupMenuItem(
                                                          value: 'upload',
                                                          child: Text(
                                                            "+ Upload from device",
                                                          ),
                                                        ),

                                                        ...resumes.map((res) {
                                                          return PopupMenuItem(
                                                            value: res,
                                                            child: Text(
                                                              res['fileName'],
                                                            ),
                                                          );
                                                        }).toList(),
                                                      ],

                                                      child: Container(
                                                        height: 50,
                                                        width: double.infinity,
                                                        decoration: BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          border: Border.all(
                                                            color: Colors
                                                                .grey
                                                                .shade300,
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 10,
                                                              ),
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                'assets/images/logo/PDF.png',
                                                                width: 26,
                                                              ),
                                                              const SizedBox(
                                                                width: 10,
                                                              ),

                                                              Expanded(
                                                                child: Text(
                                                                  selectedResumeName
                                                                          .isEmpty
                                                                      ? 'Select resume'
                                                                      : selectedResumeName,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                              ),

                                                              const Icon(
                                                                Icons
                                                                    .keyboard_arrow_down,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    SizedBox(height: 20),

                                                    GestureDetector(
                                                      onTap: () async {
                                                        if (selectedResumeId ==
                                                            null) {
                                                          ScaffoldMessenger.of(
                                                            context,
                                                          ).showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                "Please select a resume",
                                                              ),
                                                            ),
                                                          );
                                                          return;
                                                        }

                                                        setModalState(() {
                                                          isAnalyzing = true;
                                                        });

                                                        try {
                                                          final res = await api.get(
                                                            '/user/me/resume/feedback/$selectedResumeId/job/${widget.jobId}',
                                                          );

                                                          setModalState(() {
                                                            isAnalyzing = false;
                                                          });

                                                          Navigator.pop(
                                                            context,
                                                          ); // اقفل الشيت

                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (_) =>
                                                                  FeedbackView(
                                                                    d: FeedbackModel.fromJson(
                                                                      res,
                                                                    ),
                                                                  ),
                                                            ),
                                                          );
                                                        } catch (e) {
                                                          setModalState(() {
                                                            isAnalyzing = false;
                                                          });

                                                          ScaffoldMessenger.of(
                                                            context,
                                                          ).showSnackBar(
                                                            const SnackBar(
                                                              content: Text(
                                                                "Error loading analysis",
                                                              ),
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      child: Container(
                                                        height: 45,
                                                        width: double.infinity,
                                                        decoration: BoxDecoration(
                                                          color:
                                                              AppColors.primary,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            SvgPicture.asset(
                                                              "assets/images/icons/artificial-intelligence-08.svg",
                                                              width: 25,
                                                              height: 25,
                                                              color:
                                                                  Colors.white,
                                                            ),

                                                            CustomText(
                                                              text:
                                                                  'Generate AI Analysis',
                                                              color:
                                                                  Colors.white,
                                                              weight: FontWeight
                                                                  .bold,
                                                              size: 18,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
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
                      );
                    },
                    child: Container(
                      height: 45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primary2,
                        borderRadius: BorderRadius.circular(10),
                        border: BoxBorder.all(
                          color: Color(0xff6B5DC1),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            "assets/images/icons/artificial-intelligence-08.svg",
                            width: 25,
                            height: 25,
                            color: Color(0xff6B5DC1),
                          ),

                          CustomText(
                            text: 'Analyze My Resume',
                            color: Color(0xff6B5DC1),
                            weight: FontWeight.bold,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBox({required IconData icon, required String text}) {
    return Container(
      height: 32,
      width: 110,
      decoration: BoxDecoration(
        color: Color(0xff6B5DC1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: Colors.white),
            SizedBox(width: 4),
            CustomText(
              text: text,
              color: Colors.white,
              weight: FontWeight.w500,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem({
    required String text,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 45,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: text,
                  color: Colors.white,
                  weight: FontWeight.bold,
                  size: 16,
                ),
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.white,
                  child: Icon(icon, color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
