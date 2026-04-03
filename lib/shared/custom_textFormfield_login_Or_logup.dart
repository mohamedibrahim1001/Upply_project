import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';

class CustomTextformfieldLoginOrLogup extends StatefulWidget {
  const CustomTextformfieldLoginOrLogup({
    super.key,
    required this.hint,
    required this.ispassword,
    required this.controller,
    required this.validatorText,
    this.validator, this.width,
  });

  final String hint;
  final bool ispassword;
  final TextEditingController controller;
  final String validatorText;
  final double? width;
  final String? Function(String?)? validator;
  @override
  State<CustomTextformfieldLoginOrLogup> createState() =>
      _CustomTextformfieldLoginOrLogupState();
}

class _CustomTextformfieldLoginOrLogupState
    extends State<CustomTextformfieldLoginOrLogup> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.ispassword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      child: TextFormField(
        
        controller: widget.controller,
      
        cursorColor: AppColors.primary, // الخط اللي بيظهر لما اجي اكتب
        validator:
            widget.validator ??
            (value) {
              if (value == null || value.isEmpty) {
                return widget.validatorText;
              }
              return null;
            },
      
        obscureText:
            _obscureText, // بستخدمها في الباسورد عشان بتحول التكست  اللي نجوم
        cursorHeight: 20, // لو عاوز اغير حجم الخط االلي بيظهر لما اجي اكتب
        decoration: InputDecoration(
          suffixIcon: widget.ispassword
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  child: Icon(Icons.visibility),
                )
              : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 1.25, color: Colors.grey),
          ),
      
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(width: 1.25, color: AppColors.primary),
          ),
          hintText: widget.hint,
        ),
      ),
    );
  }
}
