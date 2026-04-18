import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/job_details.dart/data/Job_Details_Model.dart';
import 'package:upply_app/features/home/job_details.dart/data/job_details_repo.dart';
import 'package:upply_app/features/home/job_details.dart/view/Job_Description_view.dart';
import 'package:upply_app/features/home/job_details.dart/view/Responsibilities_view.dart';
import 'package:upply_app/features/home/job_details.dart/view/apply_for_position.dart';
import 'package:upply_app/features/home/job_details.dart/view/qualifications_view.dart';
import 'package:upply_app/features/home/job_details.dart/view/skills_view.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';

class RootJobDetails extends StatefulWidget {
  final int jobId;
  const RootJobDetails({super.key, required this.jobId});

  @override
  State<RootJobDetails> createState() => _RootJobDetailsState();
}

class _RootJobDetailsState extends State<RootJobDetails> {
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

  @override
  void initState() {
    super.initState();
    getJobDetails();
    checkIfBookmarked();
  }

  bool isBookmarked = false;
  final bookmarkRepo = BookmarkRepo();

  Future<void> checkIfBookmarked() async {
    final bookmarks = await bookmarkRepo.getBookmarks();
    final found = bookmarks.any((b) => b['id'] == widget.jobId);
    if (mounted) setState(() => isBookmarked = found);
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

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.primary2,

        body: Column(
          children: [
            Container(
              width: double.infinity,
              height: 250,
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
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
                                  await bookmarkRepo.removeBookmark(
                                    widget.jobId,
                                  );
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
                              text: (job?.organizationName.isNotEmpty ?? false)
                                  ? job!.organizationName[0]
                                  : '?',
                              color: Colors.white,
                              weight: FontWeight.bold,
                              size: 36,
                            ),
                          ),
                        ),
                      ),

                      CustomText(
                        text: job?.title ?? '',
                        color: Colors.white,
                        weight: FontWeight.bold,
                        size: 17,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 2),
                            child: Icon(
                              Icons.apartment_outlined,
                              size: 19,
                              color: Colors.white,
                            ),
                          ),
                          CustomText(
                            text: job?.organizationName ?? '',
                            color: Colors.white,
                            weight: FontWeight.w400,
                            size: 15,
                          ),
                        ],
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: Colors.white,
                            size: 18,
                          ),
                          CustomText(
                            text: job?.location ?? '',
                            color: Colors.white,
                            weight: FontWeight.w400,
                            size: 14,
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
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
                              Padding(
                                padding: const EdgeInsets.only(right: 3),
                                child: Icon(
                                  CupertinoIcons.briefcase,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                              CustomText(
                                text: job?.type ?? '',
                                color: Colors.white,
                                weight: FontWeight.w500,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),

                      Container(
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
                              Padding(
                                padding: const EdgeInsets.only(right: 3),
                                child: Icon(
                                  Icons.trending_up,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                              CustomText(
                                text: job?.seniority ?? '',
                                color: Colors.white,
                                weight: FontWeight.w500,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),

                      Container(
                        height: 32,
                        width: 105,
                        decoration: BoxDecoration(
                          color: Color(0xff6B5DC1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 3),
                                child: Icon(
                                  CupertinoIcons.globe,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                              CustomText(
                                text: job?.model ?? '',
                                color: Colors.white,
                                weight: FontWeight.w500,
                                size: 16,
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
                bottom: 20,
                top: 10,
                left: 15,
                right: 15,
              ),
              child: CustomBut(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ApplyForPosition(
                        jobId: job!.id,
                        title: job!.title,
                        company: job!.organizationName,
                      ),
                    ),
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
    );
  }
}
