import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/job_details.dart/view/root_job_details.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';

class ApplicationStagesView extends StatelessWidget {
  const ApplicationStagesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        text: 'Application Stages',
        onTap: () {
          Navigator.pop(context);
        },
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 30),

            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40),

                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: Colors.white,

                      border: Border.all(
                        color: Colors.grey.shade400,
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'T',
                        color: Colors.black,
                        weight: FontWeight.bold,
                        size: 40,
                      ),
                    ),
                  ),

                  SizedBox(height: 5),

                  CustomText(
                    text: 'Flutter Developer',
                    color: Colors.black,
                    weight: FontWeight.bold,
                    size: 24,
                  ),

                  CustomText(
                    text: 'Techzone',
                    color: Colors.grey.shade600,
                    weight: FontWeight.w500,
                    size: 20,
                  ),

                  SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Container(
                      height: 1,
                      width: double.infinity,
                      color: Colors.grey.shade400,
                    ),
                  ),

                  SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 30,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Center(
                          child: CustomText(
                            text: 'Cairo,Egypt',
                            color: Colors.grey.shade600,
                            weight: FontWeight.w500,
                            size: 12,
                          ),
                        ),
                      ),

                      Container(
                        height: 30,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Center(
                          child: CustomText(
                            text: 'Full Time',
                            color: Colors.grey.shade600,
                            weight: FontWeight.w500,
                            size: 12,
                          ),
                        ),
                      ),

                      Container(
                        height: 30,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Center(
                          child: CustomText(
                            text: '2 days ago',
                            color: Colors.grey.shade600,
                            weight: FontWeight.w500,
                            size: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 40),
                ],
              ),
            ),

            SizedBox(height: 30),

            Container(
              height: 1,
              width: double.infinity,
              color: Colors.grey.shade400,
            ),

            SizedBox(height: 25),

            CustomText(
              text: 'You Application Status',
              color: Colors.grey.shade600,
              weight: FontWeight.w600,
              size: 20,
            ),

            SizedBox(height: 20),

            CustomBut(
              backgroundColor: Color(0xffEAFAF2),
              colorBorder: Color(0xffEAFAF2),
              Text: 'Application Accepted',
              colorText: Color(0xff01E17B),
            ),

            SizedBox(height: 20),

            CustomBut(
              backgroundColor: Colors.white,
              colorBorder: AppColors.primary,
              Text: 'View Details',
              colorText: AppColors.primary,
              onTap: ()
                {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (v) {
                          return RootJobDetails(jobId: 0);
                        },
                      ),
                    );
                  
              },
            ),
          ],
        ),
      ),
    );
  }
}
