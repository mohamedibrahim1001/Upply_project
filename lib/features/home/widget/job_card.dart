import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/job_details.dart/view/root_job_details.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/shared/custom_text.dart';

class JobCard extends StatefulWidget {
  const JobCard({
    super.key,
    required this.title,
    required this.company,
    required this.location,
    required this.type,
    required this.model,
    required this.createdDate,
    required this.jobId,
  });

  final String title;
  final String company;
  final String location;
  final String type;
  final String model;
  final String createdDate;
  final int jobId;

  @override
  State<JobCard> createState() => _JobCardState();
}

class _JobCardState extends State<JobCard> {
  bool isBookmarked = false;

  final bookmarkRepo = BookmarkRepo();

  String formatDate(String date) {
    final parsed = DateTime.parse(date);
    final diff = DateTime.now().difference(parsed);

    if (diff.inDays > 0) {
      return "${diff.inDays} days ago";
    } else if (diff.inHours > 0) {
      return "${diff.inHours} hours ago";
    } else {
      return "Just now";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: 0,
            offset: Offset(1, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: CustomText(
                              text: widget.company.isNotEmpty
                                  ? widget.company[0].toUpperCase()
                                  : '?',
                              color: Colors.black,
                              weight: FontWeight.bold,
                              size: 28,
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: widget.title,
                              color: Colors.black,
                              weight: FontWeight.bold,
                              size: 17,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.apartment_outlined,
                                  size: 20,
                                  color: Colors.grey,
                                ),
                                CustomText(
                                  text: widget.company,
                                  color: Colors.grey,
                                  weight: FontWeight.w400,
                                  size: 15,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () async {
                    if (isBookmarked) {
                      await bookmarkRepo.removeBookmark(widget.jobId);
                    } else {
                      await bookmarkRepo.addBookmark(widget.jobId);
                    }

                    setState(() {
                      isBookmarked = !isBookmarked;
                    });
                  },
                  
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
                    size: 30,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Container(
                height: 1,
                width: double.infinity,
                color: Colors.grey.shade300,
              ),
            ),

            Wrap(
              spacing: 40,
              runSpacing: 5,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: Colors.grey,
                      size: 19,
                    ),
                   
                    CustomText(
                      text: widget.location,
                      color: Colors.grey,
                      weight: FontWeight.w400,
                      size: 15,
                    ),
                  ],
                ),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      CupertinoIcons.briefcase,
                      size: 19,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 4),
                    CustomText(
                      text: widget.type,
                      color: Colors.grey,
                      weight: FontWeight.w400,
                      size: 15,
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (v) {
                          return RootJobDetails(jobId: widget.jobId);
                        },
                      ),
                    );
                  },
                  child: CustomText(
                    text: 'View Details',
                    color: AppColors.primary,
                    weight: FontWeight.bold,
                    size: 18,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 2),
                      child: Icon(
                        Icons.access_time_outlined,
                        size: 20,
                        color: Colors.grey,
                      ),
                    ),
                    CustomText(
                      text: formatDate(widget.createdDate),
                      color: Colors.grey,
                      weight: FontWeight.w400,
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
