import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Balancecard extends StatelessWidget {
  const Balancecard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        
        width: 207.w,
        height: 263.h,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 40.h,
              left: 16.w,
             
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("x-card",style: AppTextStyle.textStyle.copyWith(fontSize: 12),),
                 // SizedBox(height: 10.h,),
                  //Text("45 x 20",style: AppTextStyle.textStyle4.copyWith(fontSize: 12),),
                  SizedBox(height: 40.h,),
                  Text("Balance",style: AppTextStyle.textStyle.copyWith(fontSize: 14,fontWeight: FontWeight.w500,),), 
                   SizedBox(height: 10.h,),
                   Text("2000",style: AppTextStyle.textStyle.copyWith(fontSize: 24,),),
                   SizedBox(height: 50.h,),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("x-card",style: AppTextStyle.textStyle.copyWith(fontSize: 12,fontWeight: FontWeight.w500),),
                      SizedBox(width: 70.w,),
                      Text("45 x 20",style: AppTextStyle.textStyle.copyWith(fontSize: 12,fontWeight: FontWeight.w800),),
                   ])
                ],
              )
            ),
            Positioned(
              
              bottom: 0,
              left: 0,
              child: Image.asset( "assets/images/Ellipse 14.png",width: 200.w,height: 200.h,fit: BoxFit.fill,),),
              Positioned(
                bottom: 0,
                left: 0,
                child: Image.asset( "assets/images/Ellipse 15.png",width: 140.w,height: 140.h,fit: BoxFit.fill,),
                
                ),
          ],
        ),
      ),
    );
  }
}