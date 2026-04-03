import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/notifications/view/application_stages_view.dart';
import 'package:upply_app/shared/custom_text.dart';

class NotificationsCard extends StatelessWidget {
  const NotificationsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (v) {
                          return ApplicationStagesView();
                        },
                      ),
                    );
                  },
      child: Container(
        width: double.infinity,
      
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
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
          padding: const EdgeInsets.all(12),
          child: Column(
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
      
                  Expanded(
                    child: Column(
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
      
                        SizedBox(height: 5),
      
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 22,
                                  width: 22,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: Colors.green.shade100,
                                  ),
                                  child: Center(
                                    child: Container(
                                      height: 15,
                                      width: 15,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors.green,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        size: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
      
                                SizedBox(width: 3),
      
                                CustomText(
                                  text: 'Application Accepted',
                                  color: Colors.green,
                                  weight: FontWeight.w600,
                                  size: 14,
                                ),
                              ],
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
