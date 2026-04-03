import 'package:flutter/material.dart';
import 'package:upply_app/features/auth/view/forgot_password.dart/reset_password_view.dart';
import 'package:upply_app/features/auth/view/forgot_password.dart/reset_success_view.dart';
import 'package:upply_app/features/home/view/home_view.dart';
import 'package:upply_app/features/profile/creater_profile/view/personal_Info.dart';
import 'package:upply_app/features/profile/creater_profile/view/upload_resume_view.dart';
import 'package:upply_app/root.dart';
import 'package:upply_app/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(),
      home:Splash(),
      // home:UploadResumeView(),
    );
  }
}

