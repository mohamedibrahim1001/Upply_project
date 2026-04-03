

import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/job_details.dart/view/root_job_details.dart';
import 'package:upply_app/shared/custom_text.dart';

class JobCardSave extends StatelessWidget {
  const JobCardSave({super.key});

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
                Row(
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
                            text: 'T',
                            color: Colors.black,
                            weight: FontWeight.bold,
                            size: 28,
                          ),
                        ),
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Flutter Developer',
                          color: Colors.black,
                          weight: FontWeight.bold,
                          size: 17,
                        ),
                        CustomText(
                          text: 'Techzone',
                          color: Colors.grey,
                          weight: FontWeight.w400,
                          size: 15,
                        ),
                      ],
                    ),
                  ],
                ),

                Icon(
                  Icons.bookmark,
                  size: 30,
                  color: AppColors.primary,
                ),
              ],
            ),
            SizedBox(height: 5),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
              child: Container(
                height: 1,
                width: double.infinity,
                color: Colors.grey.shade300,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.location_on_outlined, color: Colors.grey, size: 20),
                CustomText(
                  text: 'remote',
                  color: Colors.grey,
                  weight: FontWeight.w400,
                  size: 15,
                ),

                SizedBox(width: 40),

                CustomText(
                  text: 'full time',
                  color: Colors.grey,
                  weight: FontWeight.w400,
                  size: 15,
                ),
              ],
            ),

            SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (v) {
                          return RootJobDetails(jobId: 0);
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

                CustomText(
                  text: '2 days ago',
                  color: Colors.grey,
                  weight: FontWeight.w400,
                  size: 12,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}