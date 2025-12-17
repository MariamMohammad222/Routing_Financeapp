import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_application_3/routing/Approutes.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_application_3/widgets/customTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({super.key});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}
bool obscureText = false;
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
final _formKey = GlobalKey<FormState>();

class _OtpVerificationState extends State<OtpVerification> {
  @override
  Widget build(BuildContext context) {
     return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
            
              crossAxisAlignment: CrossAxisAlignment.start,
             children: [
              SizedBox(height: 20.h,),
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
              SizedBox(height: 20.h),
              SizedBox(
              width: 280.w,
              
              child: Text("OTP Verification", style: TextStyle(
                color: AppColors.primary,
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Urbanist'    
              ),),  
              
              ),
              SizedBox(height: 20.h),
              Text("Enter the verification code we just sent on your email address", style: AppTextStyle.textStyle5,),
              
              SizedBox(height: 22.h),

             OtpTextField(
              numberOfFields: 4,
              borderColor: AppColors.primary,
              fieldWidth: 70.w,
              fieldHeight: 60.h,
              borderRadius: BorderRadius.circular(8.r),
              focusedBorderColor: AppColors.primary,
              disabledBorderColor:Colors.grey,
              enabledBorderColor: AppColors.black,
              decoration: InputDecoration(
                fillColor: Color(0xffE8ECF4),
              ),
              
              textStyle: AppTextStyle.textStyle2,

              onCodeChanged: (String code) {
                //handle validation or checks here
              },
              onSubmit: (String verificationCode){
              
              }, // end onSubmit
             ),
             
              SizedBox(height: 20.h

             ),
             
              MyBbutton( 
                text: "Verify",
                colorbutton: AppColors.primary,
                colortext: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Urbanist',
                ),
                    
                width: 331.w,
                height: 51.h,
                borderRadius: 10.r,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // If the form is valid, display a snackbar. In a real app,
                    // you'd often call a server or save the information in a database.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Processing Data')),
                    );
                  }
                },
              ),
              SizedBox(height: 20.h),
              
             ],
            ),
          ),
        ),
      ),
    );
  }
}