import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/Applications/data/application_repo.dart';
import 'package:upply_app/features/home/data/job_model.dart';
import 'package:upply_app/features/home/data/jobs_repo.dart';
import 'package:upply_app/features/home/widget/job_card.dart';
import 'package:upply_app/features/home/widget/search_field.dart';
import 'package:upply_app/features/notifications/view/notification_view.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';

import 'package:upply_app/features/profile/data/Profile_view_repo.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/shared/custom_text.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<JobModel> jobs = [];
  List<JobModel> allJobs = [];

  bool isLoading = true;

  final JobsRepo jobsRepo = JobsRepo();
  final ProfileViewRepo repo = ProfileViewRepo();
  final ProfileRepo profileRepo = ProfileRepo();

  String userName = '';
  bool isLoadingUser = true;

  Timer? _debounce;
  int? resumeId;

  @override
  void initState() {
    super.initState();
    getJobs();
    loadUser();
  }

  Future<void> getJobs() async {
    final result = await jobsRepo.getAllJobs();

    setState(() {
      jobs = result;
      allJobs = result;
      isLoading = false;
    });
  }

  Future<void> loadUser() async {
    try {
      final user = await repo.getUser();
      final resume = await profileRepo.getLastResume();

      setState(() {
        userName = user.firstName ?? '';
        if (resume != null && resume['id'] != null) {
          resumeId = resume['id'];
        } else {
          resumeId = null;
        }
        isLoadingUser = false;
      });
    } catch (e) {
      isLoadingUser = false;
    }
  }

  void onSearch(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (value.trim().isEmpty) {
        setState(() {
          jobs = allJobs;
        });
        return;
      }

      final result = await jobsRepo.searchJobs(value);

      setState(() {
        jobs = result;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: RefreshIndicator(
                onRefresh: getJobs,
                child: CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      automaticallyImplyLeading: false,
                      elevation: 0,
                      pinned: true,
                      toolbarHeight: 135,
                      backgroundColor: Colors.transparent,
                      flexibleSpace: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xff2D236A), Color(0xff5845D0)],
                          ),
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.circular(20),
                          ),
                        ),
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: const [
                                        CustomText(
                                          text: 'Browse Jobs',
                                          color: Colors.white,
                                          weight: FontWeight.bold,
                                          size: 30,
                                        ),
                                        CustomText(
                                          text:
                                              'Discover Your Next Opportunity',
                                          color: Colors.white,
                                          weight: FontWeight.w400,
                                          size: 16,
                                        ),
                                      ],
                                    ),

                                    // CircleAvatar(
                                    //   radius: 22,
                                    //   backgroundColor: Colors.white,
                                    //   child: isLoadingUser
                                    //       ? const SizedBox(
                                    //           height: 15,
                                    //           width: 15,
                                    //           child: CircularProgressIndicator(
                                    //             strokeWidth: 2,
                                    //           ),
                                    //         )
                                    //       : Text(
                                    //           userName.isNotEmpty
                                    //               ? userName[0].toUpperCase()
                                    //               : '?',
                                    //           style: TextStyle(
                                    //             color: AppColors.primary,
                                    //             fontWeight: FontWeight.bold,
                                    //             fontSize: 28,
                                    //           ),
                                    //         ),
                                    // ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (v) {
                                              return NotificationView();
                                            },
                                          ),
                                        );
                                      },
                                      child: CircleAvatar(
                                        radius: 20,
                                        backgroundColor: Colors.white,
                                        child: Icon(
                                          CupertinoIcons.bell,
                                          size: 26,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 5),

                                SearchField(onChanged: onSearch),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 20)),

                    jobs.isEmpty
                        ? SliverToBoxAdapter(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 100),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.search_off,
                                      size: 60,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(height: 10),
                                    Text("No jobs found"),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final job = jobs[index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                  bottom: 15,
                                ),
                                child: Dismissible(
                                  key: Key(job.id.toString()),

                                  background: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.only(left: 20),
                                    decoration: BoxDecoration(
                                      color: job.jobSource == 'external'
                                          ? Colors.red.shade200
                                          : Colors.green.shade400,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      CupertinoIcons.arrow_up_circle_fill,
                                      color: Colors.white,
                                    ),
                                  ),

                                  secondaryBackground: Container(
                                    alignment: Alignment.centerRight,
                                    padding: EdgeInsets.only(right: 20),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade500,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      Icons.bookmark,
                                      color: Colors.white,
                                    ),
                                  ),

                                  confirmDismiss: (direction) async {
                                    if (direction ==
                                        DismissDirection.startToEnd) {
                                      if (job.jobSource.toLowerCase() ==
                                          'external') {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "Applying to external jobs is not supported.",
                                            ),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return false;
                                      }

                                      if (resumeId == null) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "Please upload your resume first",
                                            ),
                                          ),
                                        );
                                        return false;
                                      }

                                      try {
                                        await ApplicationRepo().applyToJob(
                                          jobId: job.id,
                                          resumeId: resumeId!,
                                        );

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "Applied successfully 🚀",
                                            ),
                                          ),
                                        );
                                      } catch (e) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text("Failed to apply"),
                                          ),
                                        );
                                      }

                                      return false;
                                    } else {
                                      await BookmarkRepo().addBookmark(job.id);

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text("Saved successfully"),
                                        ),
                                      );

                                      return false;
                                    }
                                  },

                                  child: JobCard(
                                    jobId: job.id,
                                    title: job.title,
                                    status: job.status,
                                    company: job.organizationName,
                                    location: job.location,
                                    type: job.type,
                                    model: job.model,
                                    createdDate: job.createdDate,
                                    jobSource: (job.jobSource ?? 'internal')
                                        .toLowerCase(),
                                  ),
                                ),
                              );
                            }, childCount: jobs.length),
                          ),
                  ],
                ),
              ),
            ),
    );
  }
}
