import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Appbar extends StatelessWidget {
  const Appbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      
      children: [
        ClipOval(

          child: Container(
            height: 60.h,
            width: 50.w,
            
           
            child:Image.asset(fit: BoxFit.cover, "assets/images/13eaf16f-5c8e-4056-af96-420f656fdc3a.jpeg"),
          ),
        ),
        SizedBox(width: 12.w,),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
          
          Text("John Doe",style: AppTextStyle.textStyle3.copyWith(fontSize:12,fontWeight: FontWeight.w500),)
          , SizedBox(height: 4.h,),
          Text("mariam mohamed",style: AppTextStyle.textStyle3.copyWith(fontSize:18,fontWeight: FontWeight.w600),)
          ]
          
          ),
          SizedBox(width: 60.w,),
          ClipOval(
            child: Container(
              width: 58.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: Color(0xFFECF1F6),
                borderRadius: BorderRadius.circular(10.r),
               
              ),
              child: Icon(  
                Icons.notifications_none_rounded,
                size: 20.sp,
                color: AppColors.primary,),
            ),
          ),
      ],
    );
  }
}