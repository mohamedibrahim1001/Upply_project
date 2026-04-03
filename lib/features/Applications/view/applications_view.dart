import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/Applications/widget/applications_card.dart';
import 'package:upply_app/shared/custom_appbar_main.dart';


class ApplicationsView extends StatefulWidget {
  const ApplicationsView({super.key});

  @override
  State<ApplicationsView> createState() => _ApplicationsViewState();
}

class _ApplicationsViewState extends State<ApplicationsView> {

  final int itemCount = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,

      appBar: CustomAppbarMain(text: 'Applications'),

      body: Column(
        children: [
      
          Expanded(
            child: ListView.builder(
              itemCount: itemCount,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 15,top: index ==0 ?20 :0,left: 15,right: 15),
                  child: ApplicationsCard(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
