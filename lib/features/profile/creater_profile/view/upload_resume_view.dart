import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:open_file/open_file.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/profile/creater_profile/data/profile_repo.dart';
import 'package:upply_app/features/profile/creater_profile/view/communication_links.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/root.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';

class UploadResumeView extends StatefulWidget {
  const UploadResumeView({super.key});

  @override
  State<UploadResumeView> createState() => _UploadResumeViewState();
}

final repo = ProfileRepo();

class _UploadResumeViewState extends State<UploadResumeView> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  String? _fileName;
  String? _filePath;
  String? _createdAt;

  Future<void> _pickFile() async {
    final file = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (file != null && file.files.single.name.isNotEmpty) {
      setState(() {
        _fileName = file.files.single.name;
        _filePath = file.files.single.path;
      });
    }
  }

  //view file
  void _openFile(String? path) {
    OpenFile.open(path);
  }

  String formatDate(String date) {
    final parsed = DateTime.parse(date);
    return "${parsed.day}/${parsed.month}/${parsed.year}";
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.primary2,

        appBar: CustomAppbar(
          text: 'Create Profile',
          onTap: () {
            Navigator.pop(context);
          },
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 30),

                        CustomText(
                          text: 'Upload Resume',
                          color: AppColors.primary,
                          weight: FontWeight.w600,
                          size: 22,
                        ),

                        SizedBox(height: 20),

                        // DottedBorder(
                        //   borderType: BorderType.RRect,
                        //   radius: Radius.circular(12),
                        //   dashPattern: [6, 4],
                        //   color: Colors.grey,
                        //   strokeWidth: 2,
                        //   child: Container(
                        //     height: 150,
                        //     width: double.infinity,
                        //     alignment: Alignment.center,
                        //     child: Column(
                        //       mainAxisAlignment: MainAxisAlignment.center,
                        //       children: [
                        //         Icon(
                        //           Icons.upload_file,
                        //           size: 38,
                        //           color: Colors.grey,
                        //         ),

                        //         SizedBox(height: 5),
                        //         GestureDetector(
                        //           onTap: _pickFile,
                        //           child: Container(
                        //             height: 35,
                        //             width: 160,
                        //             decoration: BoxDecoration(
                        //               color: AppColors.primary,
                        //               borderRadius: BorderRadius.circular(8),
                        //             ),
                        //             child: Center(
                        //               child: CustomText(
                        //                 text: 'Upload',
                        //                 color: Colors.white,
                        //                 weight: FontWeight.w600,
                        //                 size: 17,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //         SizedBox(height: 8),
                        //         CustomText(
                        //           text: 'Maximum size: 10MB • Format: PDF only',
                        //           color: Colors.grey,
                        //           weight: FontWeight.w400,
                        //           size: 14,
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        Container(
                          height: 65,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: _fileName == null
                            ?Colors.grey.shade200
                            :Colors.red.shade100
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                child: _fileName == null
                                    ? Icon(
                                        Icons.upload_file,
                                        size: 40,
                                        color: Colors.red,
                                      )
                                    : Image.asset(
                                        'assets/images/logo/PDF.png',
                                        width: 45,
                                      ),
                              ),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomText(
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      text: _fileName ?? 'Upload Resume',
                                      color: Colors.black,
                                      weight: FontWeight.bold,
                                      size: 16,
                                    ),

                                    CustomText(
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      text:
                                          _fileName == null ||
                                              _createdAt == null
                                          ? 'PDF only • Max 10 MB'
                                          : formatDate(_createdAt!),
                                      color: Colors.grey.shade600,
                                      weight: FontWeight.w500,
                                      size: 12,
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(width: 8),

                              PopupMenuButton(
                                iconSize: 24,
                                color: Colors.white,
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    onTap: _pickFile,
                                    child: Center(
                                      child: CustomText(
                                        text: 'Upload',
                                        color: Colors.black,
                                        weight: FontWeight.w600,
                                        size: 18,
                                      ),
                                    ),
                                  ),

                                  PopupMenuItem(
                                    onTap: _pickFile,
                                    child: Center(
                                      child: CustomText(
                                        text: 'Change',
                                        color: Colors.black,
                                        weight: FontWeight.w600,
                                        size: 18,
                                      ),
                                    ),
                                  ),

                                  PopupMenuItem(
                                    onTap: () {
                                      if (_filePath != null)
                                        _openFile(_filePath);
                                    },
                                    child: Center(
                                      child: CustomText(
                                        text: 'View',
                                        color: Colors.black,
                                        weight: FontWeight.w600,
                                        size: 18,
                                      ),
                                    ),
                                  ),

                                  PopupMenuItem(
                                    onTap: () {
                                      setState(() {
                                        _fileName = null;
                                        _filePath = null;
                                        _createdAt = null;
                                      });
                                    },
                                    child: Center(
                                      child: CustomText(
                                        text: 'Delete',
                                        color: Colors.red,
                                        weight: FontWeight.w600,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                CustomBut(
                  onTap: () async {
                    if (_filePath == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Please select a PDF file")),
                      );
                      return;
                    }

                    try {
                      final res = await repo.uploadResume(_filePath!);

                      setState(() {
                        _createdAt = res['createdAt'] ?? DateTime.now().toIso8601String();
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Uploaded successfully")),
                      );

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Root(initialIndex: 4),
                        ),
                        (route) => false,
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Upload failed")));
                    }
                  },
                  backgroundColor: AppColors.primary,
                  colorBorder: AppColors.primary,
                  Text: 'Continue',
                  colorText: Colors.white,
                ),
                SizedBox(height: 15),
                CustomBut(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Root(initialIndex: 4),
                      ),
                      (route) => false,
                    );
                  },
                  backgroundColor: AppColors.primary2,
                  colorBorder: AppColors.primary,
                  Text: 'Skip',
                  colorText: AppColors.primary,
                ),
                SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
