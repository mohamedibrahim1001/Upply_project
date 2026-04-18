import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';

class CustomTextformfield extends StatefulWidget {
  const CustomTextformfield({
    super.key,
    this.width,
    required this.hint,
    required this.isPassword,
    required this.controller,
    this.icon,

    this.validatorText,
    this.maxLine,
    this.sizeBorder,
    this.color,
  });

  final double? width;
  final IconData? icon;
  final String? validatorText;
  final String hint;
  final bool isPassword;
  final TextEditingController controller;
  final int? maxLine;
  final double? sizeBorder;
  final Color? color;

  @override
  State<CustomTextformfield> createState() => _CustomTextformfieldState();
}

class _CustomTextformfieldState extends State<CustomTextformfield> {
  late bool _obscureText;
  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      child: TextFormField(
        maxLines: widget.maxLine,
        controller: widget.controller,
        cursorColor: Colors.grey,

        // validator: (v) {
        //   if (v == null || v.isEmpty) {
        //     return widget.validatorText;
        //   }
        //   return null;
        // },
        validator: (v) {
          if (widget.validatorText == null) return null;

          if (v == null || v.isEmpty) {
            return widget.validatorText;
          }
          return null;
        },
        obscureText: _obscureText,
        decoration: InputDecoration(
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 10,
          ),
          suffixIcon: widget.isPassword
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  child: Icon(widget.icon),
                )
              : null,

          fillColor: widget.color ?? Colors.white,
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.sizeBorder ?? 8.0),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.sizeBorder ?? 8.0),
            borderSide: BorderSide(color: AppColors.primary),
          ),
          hintText: widget.hint,
        ),
      ),
    );
  }
}
