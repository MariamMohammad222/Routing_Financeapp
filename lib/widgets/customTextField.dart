import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Customtextfield extends StatelessWidget {
   String ?text;
 TextStyle ?colortext;
  Color ?colorbutton;
  Widget ?suffixIcon;
  bool ?obscureText;
  double ?width;
  double ?height;
  double ? borderRadius;
  VoidCallback ?onPressed;
  void Function(String)? onChanged;
  Icon ?icon;
  TextEditingController ?controller;
  
  String? Function(String?)? validator;


  Customtextfield({super.key,this.text, this.colortext, this.colorbutton, this.suffixIcon, this.obscureText,    this.width, this.height, this.borderRadius,this.onPressed,this.icon,this.controller,this.validator,this.onChanged});
   
  @override
  Widget build(BuildContext context) {
    return TextFormField( 
      controller: controller,
      validator: validator,
      onChanged: onChanged,

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Color(0xffE8ECF4),
            width: 1,
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color:AppColors.primary,
            width: 1
          )
        ),
        hintText: text,
        hintStyle: TextStyle( 
          color: Color(0xff8391A1),
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
          fontFamily: 'Urbanist',
        ),
        fillColor:Color(0xffE8ECF4),
        filled: true,
        
        suffixIcon: suffixIcon != null
    ? IconButton(
        onPressed: onPressed,
        icon: suffixIcon!,
      )
    : null,

        

      ),
      obscureText: obscureText ?? false,

    );
  }
}