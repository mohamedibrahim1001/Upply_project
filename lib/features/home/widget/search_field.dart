import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
  elevation: 5,
  borderRadius: BorderRadius.circular(16),
  shadowColor: Colors.grey,
  child: TextField(
    style: TextStyle(fontSize: 14), // اختياري لتصغير النص
    decoration: InputDecoration(
      prefixIcon: Icon(CupertinoIcons.search, size: 20),
      suffixIcon: Icon(Icons.tune, size: 24),
      hintText: 'Search jobs, companies...',
      fillColor: Colors.white,
      filled: true,

      isDense: true, // مهم جدًا يقلل الارتفاع
      contentPadding: EdgeInsets.symmetric(
        vertical: 10, // قللها حسب ما تحب (8 - 12)
        horizontal: 12,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.white),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.white),
      ),
    ),
  ),
);

  }
}