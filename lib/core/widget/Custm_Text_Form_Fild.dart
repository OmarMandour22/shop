



import 'package:flutter/material.dart';
import '../utils/app_colore.dart';

class CustmTextFormFild extends StatelessWidget {
  CustmTextFormFild({super.key,  required this.controller, required this.prefixIcon, required this.suffixIcon,
    required this.hintText, required this.obscureText, this.validator,});

  final TextEditingController controller;
  final Widget prefixIcon;
  final Widget? suffixIcon;
  final String hintText;
  final String? Function(String?)? validator ;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator : validator ,
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(
        color: AppColors.black,
        fontSize: 14,
        fontWeight: FontWeight.w200,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText : hintText,
        helperStyle:TextStyle(
          fontWeight: FontWeight.w100,
          color: AppColors.grey,
        ),
        border: borderBuilder(),
        enabledBorder:borderBuilder(),
        focusedBorder: borderBuilder( color: AppColors.primary),
        focusedErrorBorder: borderBuilder(color: AppColors.primary),
        errorBorder: borderBuilder(color: AppColors.red),
      ),
    );
  }
  InputBorder borderBuilder({Color color = AppColors.lightGrey})=>OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: BorderSide(
      color: AppColors.lightGrey,
    ),
  );
}
