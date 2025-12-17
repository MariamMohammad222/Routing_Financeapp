import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_application_3/routing/Approutes.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_application_3/widgets/customTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class Screen1 extends StatefulWidget {
   Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(0.w),
        
          child: Column( 
            
          //mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [ 
              Image.asset(  
                "assets/images/generated-7577945_1280 1.png",
                width: double.infinity,
                height: 570.h,
                fit: BoxFit.fill
                ),
                SizedBox(height: 20.h,),
                 MyBbutton( 
                  text: "login",
                  colorbutton: AppColors.primary,
                  colortext: AppTextStyle.textStyle,
                      
                  width: 331.w,
                  height: 51.h,
                  borderRadius: 10.r,
                  onPressed: () => {
                    GoRouter.of(context).push(AppRoutes.Login)
                  },
                ),
              SizedBox(height: 20.h,),
              MyBbutton(
                  text: "register",
                  colorbutton: AppColors.background,
                  colortext: AppTextStyle.textStyle4,
                      
                  width: 331.w,
                  height: 51.h,
                  borderRadius: 10.r, 
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: 1.w
                  ),
                  onPressed: 
                  () {
                    GoRouter.of(context).push(AppRoutes.Signup);
                  }
                      
                    
                  
              ),
              SizedBox(height: 20.h,),

              Text(
                "Forgot Password?",
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  
                  //ntFamily: 'Urbanist',
                  decoration: TextDecoration.underline,
                ),
                
                )
             
            ],
          ),
        ),
      
    );
  }
}