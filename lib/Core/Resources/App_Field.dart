import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:flutter/material.dart';
class AppField extends StatelessWidget {
  const AppField({
    super.key,
    this.obsecureText=false,
    required this.endIcon,
    required this.hintText,
    this.controller
  });

  final bool obsecureText;
  final Widget endIcon;
  final String hintText;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obsecureText,
      decoration: InputDecoration(
          suffixIcon: endIcon,
          filled: true,
          fillColor: Color(0xFFF3F3F3),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent)
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Mycolor.primaryColor,
                width: 2,
              )
          ),
          hintText: hintText,
          hintStyle: TextStyle(color: Mycolor.secondry)
      ),
    );
  }
}