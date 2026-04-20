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
    if (diff.inDays > 0) return "${diff.inDays} days ago";
    if (diff.inHours > 0) return "${diff.inHours} hours ago";
    return "Just now";
  }

  @override
  Widget build(BuildContext context) {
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
                              widget.jobSource.toLowerCase() == 'internal'
                                  ? Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(right: 2),
                                          child: Icon(Icons.apartment_outlined,
                                              size: 20, color: Colors.grey.shade500),
                                        ),
                                        CustomText(
                                          text: 'INTERNAL',
                                          color: Colors.grey.shade500,
                                          weight: FontWeight.bold,
                                          size: 14,
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(right: 2),
                                          child: Icon(CupertinoIcons.globe,
                                              size: 20, color: Colors.grey.shade500),
                                        ),
                                        CustomText(
                                          text: 'EXTERNAL',
                                          color: Colors.grey.shade500,
                                          weight: FontWeight.bold,
                                          size: 14,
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
                      await bookmarkRepo.removeBookmark(widget.jobId);
                      widget.onRemoved();
                    },
                    icon: Icon(Icons.bookmark, size: 30, color: AppColors.primary),
                  ),
                ],
              ),

              SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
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
                  if (widget.location.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on_outlined, color: Colors.grey, size: 19),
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
                        Icon(CupertinoIcons.briefcase, size: 19, color: Colors.grey),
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
                  Icon(Icons.access_time_outlined, size: 20, color: Colors.grey),
                  SizedBox(width: 2),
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
    );
  }
}