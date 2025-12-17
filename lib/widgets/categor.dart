import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Container(
        height: 120.h,
        width: 156.w,
        
        decoration: BoxDecoration(
         
           
          
          color: Color(0xffFDFDFD),
          border: Border.all( width: 1, color: Color(0xffE3E9ED)),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            SizedBox(height: 20.h,),
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: Color(0xFFECF1F6),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(  
                Icons.send,
                size: 20.sp,
                color: AppColors.primary),
            ),
            SizedBox(height: 30.h,),
            Text("send money",style: AppTextStyle.textStyle3.copyWith(fontSize: 16),),
            SizedBox(height: 10.h,),
            Text("Lorem ipsum ",style: AppTextStyle.textStyle5.copyWith(fontWeight: FontWeight.w500,fontSize: 14),),
          
          ],
        ),
      ),
    );
  }
}