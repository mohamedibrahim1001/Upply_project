import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/core/network/api_erroe.dart';
import 'package:upply_app/features/auth/data/auth_repo.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'package:upply_app/features/auth/widget/social_login_buttons.dart';
import 'package:upply_app/shared/custom_but.dart';
import 'package:upply_app/shared/custom_text.dart';
import 'package:upply_app/shared/custom_textFormfield_login_Or_logup.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late TextEditingController emailAddController;
  late TextEditingController passwordController;

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  bool isLoading = false;
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  AuthRepo authRepo = AuthRepo();

  Future<void> register() async {
    try {
      setState(() {
        isLoading = true;
      });

      await authRepo.register(
        firstNameController.text.trim(),
        lastNameController.text.trim(),
        emailAddController.text.trim(),
        passwordController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginView()),
      );
    } catch (e) {
      String errorMas = "Register failed";

      if (e is ApiError) {
        errorMas = e.message;
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade900,
          content: Row(
            children: [
              const Icon(CupertinoIcons.info, color: Colors.white),
              const SizedBox(width: 10),
              CustomText(
                text: errorMas,
                color: Colors.white,
                weight: FontWeight.w400,
                size: 16,
              ),
            ],
          ),
        ),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    emailAddController = TextEditingController();
    passwordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 100),

                Image.asset('assets/images/logo/logo2.png', height: 70),

                CustomText(
                  text: 'Create your Account',
                  color: Colors.black,
                  weight: FontWeight.bold,
                  size: 26,
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'First Name',
                          color: Colors.black,
                          weight: FontWeight.w500,
                          size: 18,
                        ),

                        CustomTextformfieldLoginOrLogup(
                          hint: 'First Name',
                          ispassword: false,
                          controller: firstNameController,
                          validatorText: 'First name is required',
                          width: 160,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "First name is required";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Last Name',
                          color: Colors.black,
                          weight: FontWeight.w500,
                          size: 18,
                        ),

                        CustomTextformfieldLoginOrLogup(
                          hint: 'Last Name',
                          ispassword: false,
                          controller: lastNameController,
                          validatorText: 'Last name is required',
                          width: 160,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Last name is required";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 15),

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
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        }
                        if (!value.contains("@")) {
                          return "Enter valid email";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Password',
                      color: Colors.black,
                      weight: FontWeight.w500,
                      size: 18,
                    ),
                    CustomTextformfieldLoginOrLogup(
                      hint: 'Enter your password',
                      ispassword: true,
                      controller: passwordController,
                      validatorText: 'Password is required',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        if (value.length < 8) {
                          return "Password must be at least 8 characters";
                        }
                        return null;
                      },
                    ),
                  ],
                ),

                SizedBox(height: 30),

                //register
                isLoading
                    ? Center(
                        child: CupertinoActivityIndicator(
                          color: AppColors.primary,
                        ),
                      )
                    : CustomBut(
                        backgroundColor: AppColors.primary,
                        colorBorder: AppColors.primary,
                        Text: 'Register',
                        colorText: Colors.white,
                        onTap: () async {
                          if (_formkey.currentState!.validate()) {
                            await register();
                          }
                        },
                      ),

                SizedBox(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: Container(height: 1, color: Color(0xffE5E4E3)),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CustomText(
                        text: 'or',
                        color: Colors.grey,
                        weight: FontWeight.w300,
                        size: 16,
                      ),
                    ),

                    Expanded(
                      child: Container(height: 1, color: Color(0xffE5E4E3)),
                    ),
                  ],
                ),

                SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 9),
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/logo/google.png',
                            width: 30,
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 9),
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/images/logo/Facebook_f_logo_(2019).svg.webp',
                            width: 34,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(child: SizedBox()),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: 'Already have an account? ',
                      color: Colors.grey.shade900,
                      weight: FontWeight.w400,
                      size: 16,
                    ),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (v) {
                              return LoginView();
                            },
                          ),
                        );
                      },
                      child: CustomText(
                        text: 'Log in',
                        color: AppColors.primary,
                        weight: FontWeight.w800,
                        size: 16,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
