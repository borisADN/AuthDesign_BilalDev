import 'package:application/theme.dart';
import 'package:flutter/material.dart';

class InputField extends StatelessWidget {

   InputField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.suffixIcon,
    required this.controller,
  });

  final String hintText;
  final bool obscureText;
  final Widget suffixIcon;
  final TextEditingController controller;

  TextInputType? keyBoardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: textWhiteGrey,
        borderRadius: BorderRadius.circular(14.0),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyBoardType,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: heading6.copyWith(color: textGrey),
          border: OutlineInputBorder(borderSide: BorderSide.none),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
