import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/auth/view/login_view.dart';
import 'first_screen_view.dart';
import 'second_screen_view.dart';
import 'third_screen_view.dart';

class MainWelcomeView extends StatefulWidget {
  const MainWelcomeView({super.key});

  @override
  State<MainWelcomeView> createState() => _MainWelcomeViewState();
}

class _MainWelcomeViewState extends State<MainWelcomeView> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  void nextPage() {
  if (currentIndex < 2) {
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => LoginView(),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          /// 🔥 الصفحات
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              children: const [
                FirstScreenView(),
                SecondScreenView(),
                ThirdScreenView(),
              ],
            ),
          ),

          /// 🔵 dots indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: currentIndex == index ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentIndex == index
                      ? AppColors.primary
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),

          const SizedBox(height: 20),

         
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              onPressed: nextPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                currentIndex == 2 ? "Get Started" : "Next",
                style: const TextStyle(fontSize: 18,color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}