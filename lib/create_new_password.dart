import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_application_3/routing/Approutes.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_application_3/widgets/customTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CreateNewPassword extends StatefulWidget {
  const CreateNewPassword({super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}
TextEditingController newPasswordController = TextEditingController();
TextEditingController confirmPasswordController = TextEditingController();
final _formKey = GlobalKey<FormState>();
class _CreateNewPasswordState extends State<CreateNewPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column( 
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Create New Password" ,style: AppTextStyle.textStyle2,),
                SizedBox(height: 20,),
                SizedBox(
                  width: 331.w,
                  child: Text("Your new password must be different from previous used passwords.", style: AppTextStyle.textStyle5)),
                SizedBox(height: 20,),
               Customtextfield(
                
                 text: "New Password", 
                 colortext: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Urbanist',
            
                 ),
                 controller: newPasswordController,
                 validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your new password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters long';
                  }
                  return null;
                 },
                 colorbutton: Color(0xffE8ECF4),
                 borderRadius: 10.r,
                 obscureText: true,
                 width: 331.w,
                  height: 51.h,
            
                     
                 onChanged: null,),
                SizedBox(height: 20,),
                 Customtextfield(
                
                 text: "Confirm Password", 
                 colortext: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Urbanist',
                 ),
                 colorbutton: Color(0xffE8ECF4),
                 borderRadius: 10.r,
                 obscureText: true,
                 width: 331.w,
                  height: 51.h,
            
                  controller: confirmPasswordController,
                 validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  if (value != newPasswordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                 },
                  onChanged: null,),
                 SizedBox(height: 20,),
                 MyBbutton( 
                    text: "Submit",
                    colortext: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Urbanist',
                    ),
                    colorbutton: AppColors.primary,
                    width: 331.w,
                    height: 51.h,
                    borderRadius: 10.r,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        GoRouter.of(context).pushNamed(AppRoutes.confirmPassword);
                      }
                    },
            
                    ) 
              ],
            ),
          ),
        ),
      )
    );
  }
}