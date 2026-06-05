import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/utils/pref_helper.dart';
import 'package:upply_app/deep_link_handler.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'package:upply_app/root.dart';

import 'package:upply_app/welcome/view/main_welcome_view.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  void checkLogin() async {
    final token = await PrefHelper.getToken();
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('isFirstTime') ?? true;

    await Future.delayed(Duration(seconds: 2));

    if (!mounted) return;

    if (token != null && token.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Root(initialIndex: 0)),
      );
    } else if (isFirstTime) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MainWelcomeView()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginView()),
      );
    }
  }

  @override
  @override
  void initState() {
    super.initState();

    checkLogin();
    getToken(); 
    DeepLinkHandler.init(context);
  }

  void getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("TOKEN: $token");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Container(
        height: double.infinity,
        width: double.infinity,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff6B58DF), Color(0xff2D236A)],
          ),
        ),
        child: Center(
          child: Image.asset('assets/images/logo/logo.png', height: 190),
        ),
      ),
    );
  }
}
