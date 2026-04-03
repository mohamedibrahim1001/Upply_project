import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';

class CustomDateTextformfield extends StatefulWidget {
  const CustomDateTextformfield({
    super.key,
    this.width,
    required this.hint,
    required this.controller,
    required this.validatorText,
    this.onDateSelected, // 👈 الجديد
  });

  final double? width;
  final String hint;
  final String validatorText;
  final TextEditingController controller;
  final Function(DateTime)? onDateSelected; // 👈 الجديد

  @override
  State<CustomDateTextformfield> createState() =>
      _CustomDateTextformfieldState();
}

class _CustomDateTextformfieldState extends State<CustomDateTextformfield> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      child: TextFormField(
        controller: widget.controller,
        readOnly: true,

        validator: (v) {
          if (v == null || v.isEmpty) {
            return widget.validatorText;
          }
          return null;
        },

        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 10,
          ),

          hintText: widget.hint,

          suffixIcon: const Icon(Icons.calendar_today),

          fillColor: Colors.white,
          filled: true,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide(color: Colors.grey.shade700),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide(color: AppColors.primary),
          ),
        ),

        onTap: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );

          if (pickedDate != null) {
            // 👇 ده الشكل اللي المستخدم يشوفه
            widget.controller.text =
                "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";

            // 👇 ده اللي نرجعه بره (الأهم)
            widget.onDateSelected?.call(pickedDate);
          }
        },
      ),
    );
  }
}
