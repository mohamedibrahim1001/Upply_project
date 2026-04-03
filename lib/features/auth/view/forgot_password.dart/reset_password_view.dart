import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormfield_login_Or_logup.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {

   late TextEditingController passwordController;
  late TextEditingController confirmpasswordController;

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmpasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              'Enter your new password and confirm the \nnew password to reset',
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
                    text: 'New Password',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  CustomTextformfieldLoginOrLogup(
                    hint: 'Enter password',
                    ispassword: true,
                    controller: passwordController,
                    validatorText: 'Password is required',
                  ),
                ],
              ),

              SizedBox(
                height: 15,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Confirm new password',
                    color: Colors.black,
                    weight: FontWeight.w500,
                    size: 18,
                  ),
                  CustomTextformfieldLoginOrLogup(
                    hint: 'repeat password',
                    ispassword: true,
                    controller: confirmpasswordController,
                    validatorText: 'Confirm password is required',
                  ),
                ],
              ),


              SizedBox(
                height: 30,
              ),

              CustomBut(backgroundColor: AppColors.primary, colorBorder: AppColors.primary, Text: 'Reset Password', colorText: Colors.white)
          ],
        ),
      ),
    );
  }
}