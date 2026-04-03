import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'package:upply_app/features/auth/view/register_view.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            SizedBox(height: 150),

            Image.asset('assets/images/welcome.png',height: 300,),

            SizedBox(height: 70,),
            CustomText(text: 'Find the right job. Hire the right talent.', color: Colors.grey, weight: FontWeight.w400, size: 16),
            SizedBox(height: 50,),
            CustomBut(
              onTap: (){
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (v) {
                      return LoginView();
                    },
                  ),
                );
              },
              backgroundColor: AppColors.primary,
              colorBorder: AppColors.primary,
              Text: 'Login',
              colorText: Colors.white,
            ),

            SizedBox(height: 15),

            CustomBut(
              onTap: (){
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (v) {
                      return RegisterView();
                    },
                  ),
                );
              },
              backgroundColor: Colors.white,
              colorBorder: AppColors.primary,
              Text: 'Register',
              colorText: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
