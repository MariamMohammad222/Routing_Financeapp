import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_application_3/routing/Approutes.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_application_3/widgets/customTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column( 
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
             Align(
                alignment: Alignment.centerLeft,
                child: Container( 
                  width: 41.w,
                  height: 41.h,
                decoration: BoxDecoration(
                  color: Color(0xffE8ECF4),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios_new, size: 16.sp, color:AppColors.primary ,),
                ),
                ),
              ),
              SizedBox(height: 20.h,),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
               
                "Forget Password " ,style: AppTextStyle.textStyle2,),
            ),
            SizedBox(height: 20,),
            SizedBox(
              width: 331.w,
              child: Text("Don't worry! It occurs. Please enter the email address linked with your account.", style: AppTextStyle.textStyle5)),
            SizedBox(height: 20,),
           Customtextfield(
              text: "Enter your email", 
              colortext: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Urbanist',
  
              ),
              colorbutton: Color(0xffE8ECF4),
              borderRadius: 10.r,
              obscureText: false,
              width: 331.w,
                height: 51.h,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  } else if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  } else if (!value.endsWith('.com')) {
                    return 'Please enter a valid email';
                    
                  } else {
                    return null;
                  }
                },
           ),
            SizedBox(height: 20,),
          MyBbutton(
            text: "Submit",
            onPressed: () {
              GoRouter.of(context).pushNamed(AppRoutes.CreateNewPassword);
            },
            colorbutton: AppColors.primary,
            colortext: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Urbanist',
                ),
            borderRadius: 10,
            width: 331.w,
            height: 51.h
          )
        
          ],
        ),
      )
    );
  }
}