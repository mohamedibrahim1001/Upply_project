import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormfield_login_Or_logup.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {

  late TextEditingController emailAddController;

  @override
  void initState() {
    super.initState();
    emailAddController = TextEditingController();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 45,
                    width: 45,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.primary),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 80),

            Image.asset('assets/images/logo/logo2.png', height: 70),

            SizedBox(height: 10),

            CustomText(
              text: 'Forgot password?',
              color: Colors.black,
              weight: FontWeight.bold,
              size: 30,
            ),

            SizedBox(height: 5),

            Text(
              'Enter your email, we will send you a \nverification code',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w400,
                fontSize: 17,
              ),
            ),

            SizedBox(
              height: 20,
            ),

            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Email Address',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  CustomTextformfieldLoginOrLogup(
                    hint: 'Enter your email',
                    ispassword: false,
                    controller: emailAddController,
                    validatorText: 'Email address is required',
                  ),
                ],
              ),


              SizedBox(
                height: 30,
              ),

              CustomBut(backgroundColor: AppColors.primary, colorBorder: AppColors.primary, Text: 'Send Code', colorText: Colors.white)
          ],
        ),
      ),
    );
  }
}
