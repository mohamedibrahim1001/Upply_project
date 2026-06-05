import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/Applications/data/my_applications_repo.dart';
import 'package:upply_app/features/Applications/widget/applications_card.dart';
import 'package:upply_app/shared/custom_appbar_main.dart';

class ApplicationsView extends StatefulWidget {
  const ApplicationsView({super.key});

  @override
  State<ApplicationsView> createState() => _ApplicationsViewState();
}

class _ApplicationsViewState extends State<ApplicationsView> {
  final repo = MyApplicationsRepo();
  List applications = [];
  bool isLoading = true;

  Future<void> loadApplications() async {
  final result = await repo.getMyApplications();

  setState(() {
    applications = result;
    isLoading = false;
  });
}@override
void initState() {
  super.initState();
  loadApplications();
}

  final int itemCount = 10;

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.primary2,
    appBar: CustomAppbarMain(text: 'Applications'),

    body: isLoading
        ? Center(child: CircularProgressIndicator())
        : applications.isEmpty
            ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: SvgPicture.asset(
                    'assets/images/logo/empty_applications.svg',
                    height: 250,
                  ),
                ),
              ],
            )
            : ListView.builder(
                itemCount: applications.length,
                itemBuilder: (context, index) {
                  final app = applications[index]; 

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: 15,
                      top: index == 0 ? 20 : 0,
                      left: 15,
                      right: 15,
                    ),
                    child: ApplicationsCard(
                      jobTitle: app['jobTitle'] ?? '',
                      coverLetter: app['coverLetter'] ?? '',
                      status: app['status'] ?? '',
                       jobId: app['jobId'],
                    ),
                  );
                },
              ),
  );
}
}
