import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';

class ResetSuccessView extends StatelessWidget {
  const ResetSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/Confirmation.png', width: 290),

              SizedBox(height: 30),

              CustomText(
                text: 'Confirmation',
                color: Colors.black,
                weight: FontWeight.bold,
                size: 28,
              ),

              SizedBox(height: 20),

              Text(
                'Your password has been changed. Please \nlog in with your new password.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w400,
                  fontSize: 17,
                ),
              ),

              SizedBox(height: 30),

              CustomBut(
                backgroundColor: AppColors.primary,
                colorBorder: AppColors.primary,
                Text: 'Log in',
                colorText: Colors.white,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginView()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
