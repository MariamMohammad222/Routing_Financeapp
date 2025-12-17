import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_application_3/widgets/Row_svg.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_application_3/widgets/customTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SIGNUP extends StatefulWidget {
  const SIGNUP({super.key});

  @override
  State<SIGNUP> createState() => _SIGNUPState();
}
bool obscureText = false;
bool obscureText1 = false;
TextEditingController usernameController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
final _formKey = GlobalKey<FormState>();
String ? Password;

class _SIGNUPState extends State<SIGNUP> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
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
                width: 331.w,
                
                child: Text("Hello! Register to get started", style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Urbanist'    
                ),),  
                
                ),
                SizedBox(height: 20.h),
                Customtextfield(
                  text:"Username",
                  controller: usernameController,
                  validator: (p0) => p0 == null || p0.isEmpty ? 'Please enter your username' : null,
                   width: 331.w,
                  height: 56.h,
                  borderRadius: 8.r,
              
                  
                ),
                SizedBox(height: 20.h),
                Customtextfield( 
                  text: "Email",
                 
                controller: emailController,
                validator: (p0) => p0 == null || p0.isEmpty ? 'Please enter your email' : null,
              
                  obscureText: false,
                  width: 331.w,
                  height: 56.h,
                  borderRadius: 8.r,
              
              
                ),
                SizedBox(height: 20.h),
                Customtextfield( 
                  controller: passwordController,
                  validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Please enter your password';
                    }
                   
                    if (p0.length < 6) {
                      return 'Password must be at least 6 characters long';
                    }
                    return null;
                  },
                  text: "enter your password",
                
                  width: 331.w,
                  height: 56.h,
                  borderRadius: 8.r,
                  suffixIcon: Icon(
                    
                  obscureText ? Icons.visibility_off : Icons.visibility, color: Color(0xff8391A1), size: 20.sp,),
                  onPressed: () {
                   setState(() {
                     obscureText = !obscureText;
                   });
                  
               
              
                  },
                    obscureText: obscureText,
              
                ),
                SizedBox(height: 20.h),
                Customtextfield(
                  text:"Confirm Password",
                  controller: passwordController,
                  onChanged: (p0) => Password = p0,
                   validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (p0 != Password) {
                      return 'Passwords do not match';
                    }
                   
                  },  
                   width: 331.w,
                  height: 56.h,
                  borderRadius: 8.r,
                  suffixIcon: Icon(
                  obscureText1 ? Icons.visibility_off : Icons.visibility, color: Color(0xff8391A1), size: 20.sp,),
                  onPressed: () {
                   setState(() {
                     obscureText1 = !obscureText1;
                   });
                  },
                    obscureText: obscureText1,
              
              
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text("forget password?", style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    
                  )),
                ),
                SizedBox(height: 40.h),
                MyBbutton( 
                  text: "Register",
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Divider( color
                      : Colors.black,
                      thickness: 1,
                     
                      height: 1.h,
                    ),
                    Text("or register with", style: AppTextStyle.textStyle3,),
                    Divider(
                      color: Colors.black,
                      thickness: 1,
                      
                      height: 1.h,
                    ),
                  ],
                ),
                 svgpicture(),
                 SizedBox(height: 20.h),
                 RichText(text:   TextSpan(
                  text: "Already have an account? ",
                  style: AppTextStyle.textStyle3,
                  children: [
                    TextSpan(
                      text: "Terms & Conditions",
                      style: AppTextStyle.textStyle3.copyWith(
                        color: Colors.black,
                      )
                    ),
                  ]
                 ))
               ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}