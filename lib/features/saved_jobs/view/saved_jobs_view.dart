import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/home/widget/job_card.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/features/saved_jobs/widget/job_card_save.dart';
import 'package:upply_app/shared/custom_appbar_main.dart';

class SavedJobsView extends StatefulWidget {
  const SavedJobsView({super.key});

  @override
  State<SavedJobsView> createState() => _SavedJobsViewState();
}

class _SavedJobsViewState extends State<SavedJobsView> {
  final int itemCount = 10;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,

      appBar: CustomAppbarMain(text: 'Saved Jobs'),

      body: Column(
        children: [
      
          Expanded(
            child: ListView.builder(
              itemCount: itemCount,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 15,top: index ==0 ?20 :0,left: 15,right: 15),
                  child: JobCardSave(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
