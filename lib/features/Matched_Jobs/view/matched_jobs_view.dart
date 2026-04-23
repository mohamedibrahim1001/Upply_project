import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/Matched_Jobs/widget/matched_jobs_card.dart';
import 'package:upply_app/shared/custom_text.dart';

class MatchedJobsView extends StatefulWidget {
  const MatchedJobsView({super.key});

  @override
  State<MatchedJobsView> createState() => _MatchedJobsViewState();
}

class _MatchedJobsViewState extends State<MatchedJobsView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,

      body: CustomScrollView(
        physics: NeverScrollableScrollPhysics(),
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            elevation: 0,
            pinned: true,
            toolbarHeight: 90,
            backgroundColor: Colors.transparent,

            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xff2D236A), Color(0xff5845D0)],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),

              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/images/icons/artificial-intelligence-08.svg",
                            width: 30,
                            height: 30,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),

                          CustomText(
                            text: 'Recommended Jobs',
                            color: Colors.white,
                            weight: FontWeight.bold,
                            size: 26,
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      CustomText(
                        text: 'Top picks based on your unique skill set',
                        color: Colors.white,
                        weight: FontWeight.w400,
                        size: 17,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: true,

            child: Directionality(
              textDirection: TextDirection.ltr,

              child: PageView.builder(
                reverse: true,
                scrollDirection: Axis.horizontal,
                controller: PageController(viewportFraction: 1),

                itemCount: 10,
                itemBuilder: (context, index) {
                  return Center(child: MatchedJobsCard());
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
