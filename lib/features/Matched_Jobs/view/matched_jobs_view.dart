import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/Matched_Jobs/data/matched_jobs_repo.dart';
import 'package:upply_app/features/Matched_Jobs/widget/matched_jobs_card.dart';
import 'package:upply_app/shared/custom_text.dart';

class MatchedJobsView extends StatefulWidget {
  const MatchedJobsView({super.key});

  @override
  State<MatchedJobsView> createState() => _MatchedJobsViewState();
}

class _MatchedJobsViewState extends State<MatchedJobsView> {
  final repo = MatchedJobsRepo();

  List jobs = [];
  bool isLoading = true;

  Future<void> loadMatchedJobs() async {
    final result = await repo.getMatchedJobs();

    setState(() {
      jobs = result;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadMatchedJobs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,

      body: CustomScrollView(
        physics: NeverScrollableScrollPhysics(),
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            elevation: 0,
            pinned: true,
            toolbarHeight: 80,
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/images/icons/artificial-intelligence-08.svg",
                            width: 30,
                            height: 30,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),

                          CustomText(
                            text: 'Recommended Jobs',
                            color: Colors.white,
                            weight: FontWeight.bold,
                            size: 26,
                          ),
                        ],
                      ),

                      CustomText(
                        text: 'Top picks based on your unique skill set',
                        color: Colors.white,
                        weight: FontWeight.w400,
                        size: 17,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: true,
            child: isLoading
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  )
                : PageView.builder(
                    reverse: true,
                    controller: PageController(viewportFraction: 1),
                    itemCount: jobs.length,
                    itemBuilder: (context, index) {
                      final job = jobs[index];

                      final isExternal =
                          (job['jobSource'] ?? '').toLowerCase() == 'external';

                      return Dismissible(
                        key: Key(job['id'].toString()),
                        direction: DismissDirection.up,

                        
                        background: Container(
                          alignment: Alignment.topCenter,
                          padding: const EdgeInsets.only(top: 40),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            color: isExternal
                                ? Colors.red.shade200
                                : Colors.green.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            isExternal
                                ? Icons.close
                                : CupertinoIcons.arrow_up_circle_fill,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),

                        
                        confirmDismiss: (direction) async {
                          if (isExternal) {
                            HapticFeedback.mediumImpact();

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Open details to apply externally"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return false;
                          }

                          try {
                            await ApiService().post('/applications', {
                              "jobId": job['id'],
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Applied successfully 🚀"),
                              ),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Failed to apply")),
                            );
                          }

                          return false;
                        },

                        
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                
                              ),
                              child: MatchedJobsCard(job: job),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
