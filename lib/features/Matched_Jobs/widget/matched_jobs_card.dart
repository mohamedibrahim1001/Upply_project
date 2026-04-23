import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_text.dart';

class MatchedJobsCard extends StatefulWidget {
  const MatchedJobsCard({super.key});

  @override
  State<MatchedJobsCard> createState() => _MatchedJobsCardState();
}

class _MatchedJobsCardState extends State<MatchedJobsCard> {
  @override
  Widget build(BuildContext context) {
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
                    height: 80,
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
                                text: 'Best match',
                                color: Colors.blue,
                                weight: FontWeight.bold,
                                size: 24,
                              ),
                              CustomText(
                                text: '90%',
                                color: Colors.blue,
                                weight: FontWeight.bold,
                                size: 24,
                              ),
                            ],
                          ),
                          CustomText(
                            text: 'Aligned with your profile and experience',
                            color: Colors.blue.shade400,
                            weight: FontWeight.w500,
                            size: 18,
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
                          text: 'Junior Full Stack Developer',
                          color: Colors.black,
                          weight: FontWeight.bold,
                          size: 20,
                        ),

                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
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
                                  constraints: BoxConstraints(maxWidth: 160),
                                  child: CustomText(
                                    text: 'superteams.ai',
                                    color: Colors.grey.shade500,
                                    weight: FontWeight.w500,
                                    size: 15,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(width: 20),

                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  color: Colors.grey.shade500,
                                  size: 19,
                                ),

                                ConstrainedBox(
                                  constraints: BoxConstraints(maxWidth: 160),
                                  child: CustomText(
                                    text: '6th of October',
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
                        ),

                        SizedBox(height: 8),

                        Row(
                          children: [
                            Icon(CupertinoIcons.globe, color: Colors.orange),
                            CustomText(
                              text: 'EXTERNAL',
                              color: Colors.orange,
                              weight: FontWeight.bold,
                              size: 17,
                            ),
                          ],
                        ),

                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 30,
                              width: 110,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.grey,
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 3),
                                      child: Icon(
                                        Icons.business_center,
                                        color: Colors.grey,
                                        size: 22,
                                      ),
                                    ),
                                    CustomText(
                                      text: 'full-time',
                                      color: Colors.grey,
                                      weight: FontWeight.bold,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(width: 10),
                            Container(
                              height: 30,
                              width: 95,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.grey,
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 3),
                                      child: Icon(
                                        Icons.trending_up,
                                        color: Colors.grey,
                                        size: 22,
                                      ),
                                    ),
                                    CustomText(
                                      text: 'junior',
                                      color: Colors.grey,
                                      weight: FontWeight.bold,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(width: 10),
                            Container(
                              height: 30,
                              width: 95,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.grey,
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 3),
                                      child: Icon(
                                        CupertinoIcons.globe,
                                        color: Colors.grey,
                                        size: 22,
                                      ),
                                    ),
                                    CustomText(
                                      text: 'onsite',
                                      color: Colors.grey,
                                      weight: FontWeight.bold,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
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
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: CustomText(
                              text:
                                  'Junior Application Support Engineer is needed for immediate hiring for a Multinational Company located in Heliopolis. With Flexible Working Hours, Benefits and Competitive Salary. Qualifications.........',
                              color: Colors.grey,
                              weight: FontWeight.w400,
                              size: 12,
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

                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 28,
                              width: 70,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.blue,
                                ),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: 'node.js',
                                  color: Colors.blue,
                                  weight: FontWeight.w500,
                                  size: 15,
                                ),
                              ),
                            ),

                            SizedBox(width: 10),

                            Container(
                              height: 28,
                              width: 70,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.blue,
                                ),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: 'react.js',
                                  color: Colors.blue,
                                  weight: FontWeight.w500,
                                  size: 15,
                                ),
                              ),
                            ),

                            SizedBox(width: 10),

                            Container(
                              height: 28,
                              width: 95,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.blue,
                                ),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: 'restful apis',
                                  color: Colors.blue,
                                  weight: FontWeight.w500,
                                  size: 15,
                                ),
                              ),
                            ),

                            SizedBox(width: 10),

                            Container(
                              height: 28,
                              width: 55,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: Colors.blue,
                                ),
                              ),
                              child: Center(
                                child: CustomText(
                                  text: 'SQL',
                                  color: Colors.blue,
                                  weight: FontWeight.w500,
                                  size: 15,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 25),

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
                                  child: Icon(
                                    Icons.bookmark_border_outlined,
                                    size: 33,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),

                            Expanded(
                              child: Container(
                                height: 45,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(8),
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
                          ],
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
}
