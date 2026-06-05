import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.color,
    required this.weight,
    required this.size,
    this.maxLines,
    this.overflow,
    this.textAlign, this.fontFamily
    
  });

  final String text;
  final Color color;
  final FontWeight weight;
  final double size;
   final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final String? fontFamily;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign ?? TextAlign.start,
      style: TextStyle(
         fontFamily: fontFamily,
        color: color,
        fontWeight: weight,
        fontSize: size,
      ),
    );
  }
}