import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ConfirmPasswordChande extends StatelessWidget {
  const ConfirmPasswordChande({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset( "assets/icons/Successmark.svg"),
          SizedBox(height: 20,),
            Text(" Password Changed!",style: AppTextStyle.textStyle4.copyWith(fontSize: 26),),
          SizedBox(height: 8,),
          SizedBox(
            width: 231.w,
            height: 46.h,
            child: Text(
            
              "Your password has been successfully changed.", style: AppTextStyle.textStyle5.copyWith(fontSize: 15
            
            ),
              textAlign: TextAlign.center,
                    
            ),
          ),
          SizedBox(height: 20,),
          MyBbutton(
            text: "Back to Login",
            onPressed: () {},
            colorbutton: Color(0xff2563EB),
            colortext: AppTextStyle.textStyle,
            borderRadius: 10,
            width: 331,
            height: 51,
          )
          ],
        ),
      ),
    );
  }
}