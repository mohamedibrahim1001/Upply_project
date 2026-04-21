import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/job_details.dart/view/root_job_details.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/shared/custom_text.dart';

class JobCardSave extends StatefulWidget {
  const JobCardSave({
    super.key,
    required this.title,
    required this.company,
    required this.location,
    required this.type,
    required this.model,
    required this.createdDate,
    required this.jobId,
    required this.onRemoved,
    required this.jobSource,
  });

  final String title;
  final String company;
  final String location;
  final String type;
  final String model;
  final String createdDate;
  final int jobId;
  final VoidCallback onRemoved;
  final String jobSource;

  @override
  State<JobCardSave> createState() => _JobCardSaveState();
}

class _JobCardSaveState extends State<JobCardSave> {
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
    final isInternal =
        (widget.jobSource.isEmpty || widget.jobSource.toLowerCase() == 'internal');

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (v) => RootJobDetails(jobId: widget.jobId),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: isInternal
              ? Colors.green.shade400
              : Colors.orange.shade400,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: Offset(1, 1),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 Top Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Title
                            CustomText(
                              text: widget.title,
                              color: Colors.black,
                              weight: FontWeight.bold,
                              size: 19,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            SizedBox(height: 4),

                            /// Company + Source
                            Wrap(
                              spacing: 20,
                              runSpacing: 6,
                              children: [
                                if (widget.company.isNotEmpty)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        CupertinoIcons.building_2_fill,
                                        size: 19,
                                        color: Colors.grey.shade500,
                                      ),
                                      SizedBox(width: 4),
                                      CustomText(
                                        text: widget.company,
                                        color: Colors.grey.shade500,
                                        weight: FontWeight.bold,
                                        size: 15,
                                      ),
                                    ],
                                  ),

                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isInternal
                                          ? Icons.apartment_outlined
                                          : CupertinoIcons.globe,
                                      size: 20,
                                      color: Colors.grey.shade500,
                                    ),
                                    SizedBox(width: 4),
                                    CustomText(
                                      text: isInternal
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

                      /// 🔥 Remove Bookmark Button (زي ما هو)
                      IconButton(
                        onPressed: () async {
                          await bookmarkRepo.removeBookmark(widget.jobId);
                          widget.onRemoved();
                        },
                        icon: Icon(
                          Icons.bookmark,
                          size: 30,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 6),

                  /// Divider
                  Container(
                    height: 1,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                  ),

                  SizedBox(height: 8),

                  /// Location + Type
                  Wrap(
                    spacing: 20,
                    runSpacing: 6,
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
                            CustomText(
                              text: widget.location,
                              color: Colors.grey,
                              weight: FontWeight.w400,
                              size: 15,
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

                  SizedBox(height: 8),

                  /// Date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.access_time_outlined,
                        size: 20,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 4),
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
            ),
          ),
        ),
      ),
    );
  }
}