import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';

import 'package:upply_app/features/notifications/view/application_stages_view.dart';
import 'package:upply_app/shared/custom_text.dart';

class ApplicationsCard extends StatefulWidget {
  final String jobTitle;
  final String coverLetter;
  final String status;

  const ApplicationsCard({
    super.key,
    required this.jobTitle,
    required this.coverLetter,
    required this.status,
  });

  @override
  State<ApplicationsCard> createState() => _ApplicationsCardState();
}

class _ApplicationsCardState extends State<ApplicationsCard> {
  Color getStatusColor(String status) {
    switch (status) {
      case 'SUBMITTED':
        return AppColors.primary;
      case 'PENDING':
        return Color(0xffFCCD16);
      case 'REJECTED':
        return Color(0xffD81C1C);
      case 'ACCEPTED':
        return Color(0xff6AE57F);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        // color: Color(0xffFCCD16),
        // color: Color(0xffD81C1C),
        // color: Color(0xff6AE57F),
        color: getStatusColor(widget.status),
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
      child: Padding(
        padding: const EdgeInsets.only(left: 6),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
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
                        //         text: 'T',
                        //         color: Colors.black,
                        //         weight: FontWeight.bold,
                        //         size: 28,
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: widget.jobTitle,
                              color: Colors.black,
                              weight: FontWeight.bold,
                              size: 17,
                            ),
                            CustomText(
                              text: widget.coverLetter.isEmpty
                                  ? "No cover letter"
                                  : widget.coverLetter,
                              color: Colors.grey,
                              weight: FontWeight.w400,
                              size: 15,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 10,
                  ),
                  child: Container(
                    height: 1,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(
                                // color: Color(0xffFCCD16),//y
                                // color: Color(0xffD81C1C),//r
                                // color: Color(0xff6AE57F),//g
                                color: getStatusColor(widget.status),
                                width: 3,
                              ),
                            ),
                            child: Center(
                              child: Container(
                                width: 9,
                                height: 9,
                                decoration: BoxDecoration(
                                  // color: Color(0xffFCCD16),
                                  // color: Color(0xffD81C1C),
                                  // color: Color(0xff6AE57F),
                                  color: getStatusColor(widget.status),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ),
                        CustomText(
                          // text: 'Pending',
                          // text: 'Rejected',
                          text: widget.status,
                          // color: Color(0xffFCCD16),
                          // color: Color(0xffD81C1C),
                          // color: Color(0xff6AE57F),
                          color: getStatusColor(widget.status),
                          weight: FontWeight.bold,
                          size: 16,
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 5),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (v) {
                                    return ApplicationStagesView();
                                  },
                                ),
                              );
                            },
                            child: CustomText(
                              text: 'View Details',
                              color: AppColors.primary,
                              weight: FontWeight.bold,
                              size: 17,
                            ),
                          ),
                        ),

                        Icon(
                          Icons.arrow_forward,
                          size: 25,
                          color: AppColors.primary,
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
    );
  }
}
