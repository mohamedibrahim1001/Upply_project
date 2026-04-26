import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/network/api_service.dart';
import 'package:upply_app/features/home/job_details.dart/view/root_job_details.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/shared/custom_text.dart';

class MatchedJobsCard extends StatefulWidget {
  final Map job;
  const MatchedJobsCard({super.key, required this.job});

  @override
  State<MatchedJobsCard> createState() => _MatchedJobsCardState();
}

class _MatchedJobsCardState extends State<MatchedJobsCard> {
  String getMatchTitle(int percentage) {
    if (percentage >= 80) return "Best match";
    if (percentage >= 60) return "Strong match";
    return "Good match";
  }

  Color getMatchColor(int percentage) {
    if (percentage >= 80) return Colors.green;
    if (percentage >= 60) return Colors.blue;
    return Colors.orange;
  }

  String formatText(String text) {
    if (text.isEmpty) return '';

    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  Map<String, dynamic>? jobDetails;
  bool isLoadingDetails = true;

  Future<void> loadDetails() async {
    final data = await ApiService().get('/jobs/${widget.job['id']}');

    if (!mounted) return;

    setState(() {
      jobDetails = data;
      isLoadingDetails = false;
    });
  }

  bool isBookmarked = false;
  final bookmarkRepo = BookmarkRepo();

  Future<void> checkIfBookmarked() async {
    final bookmarks = await bookmarkRepo.getBookmarks();
    final found = bookmarks.any((b) => b['id'] == widget.job['id']);

    if (mounted) {
      setState(() {
        isBookmarked = found;
      });
    }
  }

  

  

  @override
  void initState() {
    super.initState();
    loadDetails();
    checkIfBookmarked();
  }

  @override
  Widget build(BuildContext context) {
    final int percentage = widget.job['matchPercentage'] ?? 0;
    final double score = (widget.job['matchScore'] ?? 0).toDouble();

    final String source = (widget.job['jobSource'] ?? 'internal').toLowerCase();

    final bool isInternal = source == 'internal';

    final rawDescription = (jobDetails?['description'] ?? '').toString();

    final cleanDescription = rawDescription
        .split('\n')
        .where((line) => line.toString().trim().isNotEmpty)
        .join('\n');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 6,
                    spreadRadius: 0,
                    offset: Offset(1, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                text: getMatchTitle(percentage),
                                color: getMatchColor(percentage),
                                weight: FontWeight.bold,
                                size: 24,
                              ),
                              CustomText(
                                text: '$percentage%',
                                color: getMatchColor(percentage),
                                weight: FontWeight.bold,
                                size: 24,
                              ),
                            ],
                          ),

                          // CustomText(
                          //   text: 'Aligned with your profile and experience',
                          //   color: Colors.blue.shade400,
                          //   weight: FontWeight.w500,
                          //   size: 18,
                          // ),
                          SizedBox(height: 5),
                          SizedBox(
                            height: 6,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: score,
                                minHeight: 8,
                                backgroundColor: Colors.grey.shade300,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  getMatchColor(percentage),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                      right: 10,
                      top: 10,
                      bottom: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.job['title'] ?? '',
                          color: Colors.black,
                          weight: FontWeight.bold,
                          size: 20,
                        ),

                        SizedBox(height: 5),
                        Row(
                          children: [
                            if ((widget.job['organizationName'] ?? '')
                                .toString()
                                .isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(right: 15),
                                child: Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.building_2_fill,
                                      color: Colors.grey.shade500,
                                      size: 19,
                                    ),
                                    SizedBox(width: 2),
                                    CustomText(
                                      text: widget.job['organizationName'],
                                      color: Colors.grey.shade500,
                                      weight: FontWeight.w500,
                                      size: 15,
                                    ),
                                  ],
                                ),
                              ),

                            if ((widget.job['location'] ?? '')
                                .toString()
                                .isNotEmpty) ...[
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.grey.shade500,
                                    size: 19,
                                  ),

                                  ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: 140),
                                    child: CustomText(
                                      text: widget.job['location'],
                                      color: Colors.grey.shade500,
                                      weight: FontWeight.w500,
                                      size: 15,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),

                        SizedBox(height: 8),

                        Row(
                          children: [
                            Icon(
                              isInternal
                                  ? Icons.apartment_outlined
                                  : CupertinoIcons.globe,
                              size: 20,
                              color: isInternal ? Colors.blue : Colors.orange,
                            ),
                            SizedBox(width: 5),
                            CustomText(
                              text: isInternal ? 'BY UPPLY' : 'EXTERNAL',
                              color: isInternal ? Colors.blue : Colors.orange,
                              weight: FontWeight.bold,
                              size: 16,
                            ),
                          ],
                        ),

                        SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if ((widget.job['type'] ?? '')
                                .toString()
                                .isNotEmpty)
                              _buildSmallBox(
                                icon: Icons.business_center,
                                text: widget.job['type'],
                              ),

                            if ((widget.job['seniority'] ?? '')
                                .toString()
                                .isNotEmpty)
                              _buildSmallBox(
                                icon: Icons.trending_up,
                                text: formatText(widget.job['seniority']),
                              ),

                            if ((widget.job['model'] ?? '')
                                .toString()
                                .isNotEmpty)
                              _buildSmallBox(
                                icon: CupertinoIcons.globe,
                                text: formatText(widget.job['model']),
                              ),
                          ],
                        ),

                        SizedBox(height: 15),
                        CustomText(
                          text: 'Description',
                          color: Colors.black,
                          weight: FontWeight.bold,
                          size: 19,
                        ),
                        SizedBox(height: 5),
                        Container(
                          width: double.infinity,

                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: CustomText(
                              text: cleanDescription,
                              maxLines: 4,
                              weight: FontWeight.w400,
                              overflow: TextOverflow.ellipsis,
                              color: Colors.grey,
                              size: 13,
                            ),
                          ),
                        ),

                        SizedBox(height: 10),

                        CustomText(
                          text: 'Required Skills',
                          color: Colors.black,
                          weight: FontWeight.bold,
                          size: 19,
                        ),
                        SizedBox(height: 5),

                        Builder(
                          builder: (context) {
                            final allSkills = jobDetails?['skills'] ?? [];
                            final displayedSkills = allSkills.take(3).toList();

                            return Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                ...displayedSkills.map<Widget>((skill) {
                                  final skillName = skill['skillName'] ?? '';

                                  return Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade50,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.blue),
                                    ),
                                    child: CustomText(
                                      text: skillName,
                                      color: Colors.blue,
                                      weight: FontWeight.w500,
                                      size: 13,
                                    ),
                                  );
                                }),

                                if (allSkills.length > 4)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: CustomText(
                                      text: '+${allSkills.length - 4}',
                                      color: Colors.grey,
                                      weight: FontWeight.w500,
                                      size: 13,
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),

                        SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Container(
                                height: 45,
                                width: 45,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(8),

                                  border: Border.all(
                                    width: 1,
                                    color: Colors.grey.shade300,
                                  ),

                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),

                                child: Center(
                                  child: GestureDetector(
                                    onTap: () async {
                                      if (isBookmarked) {
                                        await bookmarkRepo.removeBookmark(
                                          widget.job['id'],
                                        );
                                      } else {
                                        await bookmarkRepo.addBookmark(
                                          widget.job['id'],
                                        );
                                      }

                                      setState(() {
                                        isBookmarked = !isBookmarked;
                                      });

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            isBookmarked
                                                ? "Saved successfully"
                                                : "Removed from saved",
                                          ),
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isBookmarked
                                          ? Icons.bookmark
                                          : Icons.bookmark_border_outlined,
                                      size: 33,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => RootJobDetails(
                                        jobId: widget.job['id'],
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 45,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(8),

                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 10,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: CustomText(
                                      text: 'View Details',
                                      color: Colors.white,
                                      weight: FontWeight.bold,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        Container(
                          height: 45,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              width: 1,
                              color: AppColors.primary,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/images/icons/artificial-intelligence-08.svg",
                                width: 28,
                                height: 28,
                                color: AppColors.primary,
                              ),
                              CustomText(
                                text: 'Analyze My Resume',
                                color: AppColors.primary,
                                weight: FontWeight.bold,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget _buildSmallBox({required IconData icon, required String text}) {
    if (text.trim().isEmpty) return SizedBox();

    return Container(
      height: 28,
      padding: EdgeInsets.symmetric(horizontal: 10),
      margin: EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
