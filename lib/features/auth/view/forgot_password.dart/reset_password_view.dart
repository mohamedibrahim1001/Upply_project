import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/auth/data/auth_repo.dart';
import 'package:upply_app/features/auth/view/forgot_password.dart/reset_success_view.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormfield_login_Or_logup.dart';

class ResetPasswordView extends StatefulWidget {
  final String token;

  const ResetPasswordView({super.key, required this.token});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  late TextEditingController passwordController;
  late TextEditingController confirmpasswordController;

  bool isLoading = false;

  Future<void> resetPassword() async {
    if (passwordController.text.isEmpty ||
        confirmpasswordController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("All fields are required")));
      return;
    }

    if (passwordController.text != confirmpasswordController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Passwords do not match")));
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await AuthRepo().resetPassword(
        passwordController.text.trim(),
        widget.token,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Password changed successfully"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ResetSuccessView()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Something went wrong")));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmpasswordController = TextEditingController();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
          
              
          
              
          
              Image.asset('assets/images/logo/logo2.png', height: 70),
          
              SizedBox(height: 10),
          
              CustomText(
                text: 'Reset Password',
                color: Colors.black,
                weight: FontWeight.bold,
                size: 30,
              ),
          
              SizedBox(height: 5),
          
              Text(
                'Enter and confirm your new password',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w400,
                  fontSize: 17,
                ),
              ),
          
              SizedBox(height: 20),
          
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
          
              SizedBox(height: 15),
          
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
          
              SizedBox(height: 30),
          
              CustomBut(
                backgroundColor: AppColors.primary,
                colorBorder: AppColors.primary,
                Text: isLoading ? 'Loading...' : 'Reset Password',
                colorText: Colors.white,
                onTap: resetPassword,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
