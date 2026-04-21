// import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
    required this.jobSource,
    required this.status,
  });

  final String title;
  final String company;
  final String location;
  final String type;
  final String model;
  final String createdDate;
  final int jobId;
  final String jobSource;
  final String status;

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
    return GestureDetector(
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
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: widget.jobSource.toLowerCase() == 'internal'
              ? Colors.green.shade400
              : Colors.orange.shade400,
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
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            // Padding(
                            //   padding: const EdgeInsets.only(right: 10),
                            //   child: Container(
                            //     height: 45,
                            //     width: 45,
                            //     decoration: BoxDecoration(
                            //       color: Colors.grey.shade100,
                            //       borderRadius: BorderRadius.circular(12),
                            //     ),
                            //     child: Center(
                            //       child: CustomText(
                            //         text: widget.company.isNotEmpty
                            //             ? widget.company[0].toUpperCase()
                            //             : '?',
                            //         color: Colors.black,
                            //         weight: FontWeight.bold,
                            //         size: 28,
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: widget.title,
                                    color: Colors.black,
                                    weight: FontWeight.bold,
                                    size: 19,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                  SizedBox(height: 2),
                                  Wrap(
                                    spacing: 20,
                                    runSpacing: 6,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      if (widget.company.isNotEmpty)
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              CupertinoIcons.building_2_fill,
                                              color: Colors.grey.shade500,
                                              size: 19,
                                            ),
                                            SizedBox(width: 4),
                                            ConstrainedBox(
                                              constraints: BoxConstraints(
                                                maxWidth: 160,
                                              ),
                                              child: CustomText(
                                                text: widget.company,
                                                color: Colors.grey.shade500,
                                                weight: FontWeight.bold,
                                                size: 15,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),

                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            (widget.jobSource.toLowerCase()) ==
                                                    'internal'
                                                ? Icons.apartment_outlined
                                                : CupertinoIcons.globe,
                                            size: 20,
                                            color: Colors.grey.shade500,
                                          ),
                                          SizedBox(width: 4),
                                          CustomText(
                                            text:
                                                (widget.jobSource
                                                        .toLowerCase()) ==
                                                    'internal'
                                                ? 'BY UPPLY'
                                                : 'EXTERNAL',
                                            color: Colors.grey.shade500,
                                            weight: FontWeight.bold,
                                            size: 14,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // IconButton(
                      //   onPressed: () async {
                      //     if (isBookmarked) {
                      //       await bookmarkRepo.removeBookmark(widget.jobId);
                      //     } else {
                      //       await bookmarkRepo.addBookmark(widget.jobId);
                      //     }

                      //     setState(() {
                      //       isBookmarked = !isBookmarked;
                      //     });
                      //   },

                      //   icon: Icon(
                      //     isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
                      //     size: 30,
                      //     color: AppColors.primary,
                      //   ),
                      // ),
                      widget.status.toLowerCase() == 'open'
                          ? Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Container(
                                height: 22,
                                width: 55,
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    width: 1.2,
                                    color: Colors.green.shade300,
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 2,
                                        ),
                                        child: CircleAvatar(
                                          backgroundColor:
                                              Colors.green.shade600,
                                          radius: 2,
                                        ),
                                      ),
                                      CustomText(
                                        text: 'Open',
                                        color: Colors.green.shade600,
                                        weight: FontWeight.w600,
                                        size: 12,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Container(
                                height: 22,
                                width: 55,
                                decoration: BoxDecoration(
                                  color: Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    width: 1.2,
                                    color: Colors.red.shade300,
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 2,
                                        ),
                                        child: CircleAvatar(
                                          backgroundColor: Colors.red.shade600,
                                          radius: 2,
                                        ),
                                      ),
                                      CustomText(
                                        text: 'Closed',
                                        color: Colors.red.shade600,
                                        weight: FontWeight.w600,
                                        size: 12,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                  SizedBox(height: 2),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 8,
                    ),
                    child: Container(
                      height: 1,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                    ),
                  ),

                  Wrap(
                    spacing: 20,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (widget.location.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.grey,
                              size: 19,
                            ),
                            SizedBox(width: 4),
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 160),
                              child: CustomText(
                                text: widget.location,
                                color: Colors.grey,
                                weight: FontWeight.w400,
                                size: 15,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                      if (widget.type.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.business_center,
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

                  SizedBox(height: 6),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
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
          ),
        ),
      ),
    );
  }
}
