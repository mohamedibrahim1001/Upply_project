import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/Applications/view/applications_view.dart';
import 'package:upply_app/features/Matched_Jobs/view/matched_jobs_view.dart';
import 'package:upply_app/features/home/view/home_view.dart';
import 'package:upply_app/features/notifications/view/notification_view.dart';
import 'package:upply_app/features/profile/view/profile_view.dart';
import 'package:upply_app/features/saved_jobs/view/saved_jobs_view.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Root extends StatefulWidget {
  final int initialIndex;

  const Root({super.key, this.initialIndex = 0});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController controller;

  late List<Widget> screens;
  late int currentScreen;

  @override
  void initState() {
    super.initState();

    currentScreen = widget.initialIndex;

    screens = [
      HomeView(),
      ApplicationsView(),
      MatchedJobsView(),
      SavedJobsView(),
      ProfileView(),
    ];

    controller = PageController(initialPage: currentScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        physics: NeverScrollableScrollPhysics(),
        children: List.generate(screens.length, (index) => screens[index]),
      ),

      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        currentIndex: currentScreen,

        onTap: (index) {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 35),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.briefcase_fill, size: 30),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/icons/artificial-intelligence-08.svg",
              width: 35,
              height: 35,
              color: Colors.grey,
            ),

            activeIcon: SvgPicture.asset(
              "assets/images/icons/elements.svg",
              width: 35,
              height: 35,
              color: AppColors.primary,
            ),

            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark, size: 35),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_crop_circle_fill, size: 35),
            label: 'Home',
          ),
        ],
      ),
    );
  }
}
