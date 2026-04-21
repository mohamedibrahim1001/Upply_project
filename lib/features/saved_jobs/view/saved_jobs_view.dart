import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/saved_jobs/data/book_mark_Repo.dart';
import 'package:upply_app/features/saved_jobs/widget/job_card_save.dart';
import 'package:upply_app/shared/custom_appbar_main.dart';

class SavedJobsView extends StatefulWidget {
  const SavedJobsView({super.key});

  @override
  State<SavedJobsView> createState() => _SavedJobsViewState();
}

class _SavedJobsViewState extends State<SavedJobsView> {
  final bookmarkRepo = BookmarkRepo();
  List bookmarks = [];
  bool isLoading = true;

  Future<void> getBookmarks() async {
    final result = await bookmarkRepo.getBookmarks();
    setState(() {
      bookmarks = result;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getBookmarks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,
      appBar: CustomAppbarMain(text: 'Saved Jobs'),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : bookmarks.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: SvgPicture.asset(
                    'assets/images/logo/empty_saved.svg',
                    height: 250,
                  ),
                ),
              ],
            )
          : RefreshIndicator(
              onRefresh: getBookmarks,
              child: ListView.builder(
                itemCount: bookmarks.length,
                itemBuilder: (context, index) {
                  final job = bookmarks[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: 15,
                      top: index == 0 ? 20 : 0,
                      left: 15,
                      right: 15,
                    ),
                    child: JobCardSave(
                      jobId: job['id'],
                      title: job['title'] ?? '',
                      jobSource: job['jobSource'] ?? 'internal',
                      company: job['organizationName'] ?? '',
                      location: job['location'] ?? '',
                      type: job['type'] ?? '',
                      model: job['model'] ?? '',
                      createdDate:
                          job['createdDate'] ??
                          DateTime.now().toIso8601String(),
                      onRemoved: () {
                        setState(() {
                          bookmarks.removeAt(index);
                        });
                      },
                    ),
                  );
                },
              ),
            ),
    );
  }
}
