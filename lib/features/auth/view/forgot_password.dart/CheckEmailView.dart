import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:url_launcher/url_launcher.dart';

class CheckEmailView extends StatelessWidget {
  const CheckEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 📩 Icon
            Icon(
              Icons.mark_email_read_outlined,
              size: 80,
              color: AppColors.primary,
            ),

            const SizedBox(height: 30),

            // Title
            CustomText(
              text: "Check your email",
              color: Colors.black,
              weight: FontWeight.bold,
              size: 28,
            ),

            const SizedBox(height: 10),

            // Description
            Text(
              "We sent you a password reset link.\nPlease check your inbox and follow the instructions.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 20),

            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Remembered it?',
                    color: Colors.grey,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => LoginView()),
                      );
                    },

                    child: CustomText(
                      text: ' Sign In',
                      color: AppColors.primary,
                      weight: FontWeight.w700,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),

            // Button
          ],
        ),
      ),
    );
  }
}
