import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/data/job_model.dart';
import 'package:upply_app/features/home/data/jobs_repo.dart';
import 'package:upply_app/features/home/widget/job_card.dart';
import 'package:upply_app/features/home/widget/search_field.dart';
import 'package:upply_app/features/profile/data/Profile_view_repo.dart';
import 'package:upply_app/shared/custom_text.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<JobModel> jobs = [];
  bool isLoading = true;

  JobsRepo jobsRepo = JobsRepo();

  Future<void> getJobs() async {
    final result = await jobsRepo.getJobs();

    setState(() {
      jobs = result;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getJobs();
    loadUser();
  }

  final repo = ProfileViewRepo();

  String userName = '';
  bool isLoadingUser = true;

  Future<void> loadUser() async {
    try {
      final user = await repo.getUser();

      setState(() {
        userName = user.firstName ?? user.firstName ?? '';
        isLoadingUser = false;
      });
    } catch (e) {
      setState(() {
        isLoadingUser = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   elevation: 5,
      //   shadowColor: Colors.black.withOpacity(1),
      //   toolbarHeight: 110,
      //   backgroundColor: AppColors.primary,
      //   shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadiusGeometry.only(
      //     bottomLeft: Radius.circular(12),
      //     bottomRight: Radius.circular(9),
      //   ),
      // ),

      // ),
      backgroundColor: AppColors.primary2,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : jobs.isEmpty
          ? const Center(child: Text("No jobs available"))
          : GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: RefreshIndicator(
                onRefresh: getJobs,
                child: CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      automaticallyImplyLeading: false,
                      elevation: 0,
                      floating: false,
                      pinned: true,
                      scrolledUnderElevation: 0,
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
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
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
                                    CircleAvatar(
                                      radius: 22,
                                      backgroundColor: Colors.white,
                                      child: isLoadingUser
                                          ? SizedBox(
                                              height: 15,
                                              width: 15,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : Text(
                                              userName.isNotEmpty
                                                  ? userName[0].toUpperCase()
                                                  : '?',
                                              style: TextStyle(
                                                color: AppColors.primary,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 28,
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5),
                                SearchField(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SliverToBoxAdapter(child: SizedBox(height: 20)),
                    SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final job = jobs[index];
                        return Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            right: 15,
                            bottom: 15,
                          ),
                          child: JobCard(
                            jobId: job.id,
                            title: job.title,
                            company: job.organizationName,
                            location: job.location,
                            type: job.type,
                            model: job.model,
                            createdDate: job.createdDate,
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
