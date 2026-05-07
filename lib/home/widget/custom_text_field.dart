import 'package:evently/utils/app_colors.dart';
import 'package:flutter/material.dart';


typedef Onchanged = void Function(String)?;
typedef OnValidator = String? Function(String?)?;
class CustomTextField extends StatelessWidget {
  bool? filled ;
  Color? fillColor;
  Color borderColor;
  Widget? prefixIcon;
  Widget? suffixIcon;
  String? hintText;
  TextStyle? hintStyle;
  String? labelText;
  TextStyle? labelStyle;
  int? maxLines ;
  TextEditingController ? controller;
  Onchanged onchanged;
  OnValidator validator ;
  bool obscureText ;
  TextInputType keyboardType ;
  CustomTextField({super.key ,
    required this.filled ,
    required this.fillColor ,
    required this.borderColor ,
    this.prefixIcon ,
    this.suffixIcon ,
    this.hintText ,
    this.hintStyle ,
    this.labelText ,
    this.labelStyle ,
    this.maxLines ,
    this.controller ,
    this.onchanged ,
    this.validator ,
    this.obscureText = false ,
    this.keyboardType = TextInputType.text});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines?? 1,
      controller: controller,
      onChanged: onchanged,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType ,
      style: TextStyle(color: AppColors.greyColor , fontSize: 16),
      decoration: InputDecoration(
        enabledBorder: builtDecorationBorder(borderColor: borderColor,
            redius: 16) ,
        focusedBorder:builtDecorationBorder(borderColor: borderColor,
            redius: 16) ,
        errorBorder:builtDecorationBorder(borderColor: AppColors.redColor,
            redius: 16) ,
        focusedErrorBorder:builtDecorationBorder(borderColor: AppColors.redColor,
            redius: 16) ,
        filled: filled,
        fillColor:fillColor,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText ,
        hintStyle:hintStyle ,
        labelText: labelText,
        labelStyle: labelStyle,
      ),
    );
  }
  OutlineInputBorder builtDecorationBorder({required borderColor , required double redius}){
    return OutlineInputBorder(
      borderRadius:BorderRadius.circular(redius),
      borderSide: BorderSide(color:borderColor , width:2 ),
    );
  }
}
