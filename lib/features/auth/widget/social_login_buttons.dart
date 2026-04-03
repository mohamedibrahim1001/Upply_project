import 'package:flutter/material.dart';
import 'package:upply_app/shared/custom_text.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key, required this.text, required this.image, this.onTap});

  final String text;
  final String image;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        height: 60,
      
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
      
          border: Border.all(color: Color(0xffE5E4E3), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Image.asset(image, width: 28,height: 28,),
            ),
            CustomText(
              text: text,
              color: Color(0xff337EFE),
              weight: FontWeight.bold,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
