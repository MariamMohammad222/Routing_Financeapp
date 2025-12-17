import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyBbutton extends StatelessWidget {
  String ?text;
 TextStyle ?colortext;
  Color ?colorbutton;
  Function() ?onPressed;
  double ?width;
  double ?height;
  double ? borderRadius;
  BorderSide ?borderSide;
   MyBbutton({super.key, this.text, this.colortext, this.colorbutton, this.onPressed, this.width, this.height, this.borderRadius, this.borderSide});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      
      onPressed: onPressed ,
    

    
      style: ElevatedButton.styleFrom(
        side: borderSide,
        
        backgroundColor: colorbutton,
        padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 15.h),
        shape: RoundedRectangleBorder(
          
          borderRadius: BorderRadius.circular(
            
            borderRadius ?? 10..r),
        ),
        fixedSize: Size(width ?? 331.w, height ?? 51.h)
        ,
        
      ) ,
      child: Text(text ?? 'helo' ,style: colortext));
  }
}