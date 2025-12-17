import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/routing/Approutes.dart';
import 'package:flutter_application_3/widgets/Row_svg.dart';
import 'package:flutter_application_3/widgets/button.dart';
import 'package:flutter_application_3/widgets/customTextField.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
bool obscureText = false;
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
final _formKey = GlobalKey<FormState>();

class _LoginState extends State<Login> {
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
              
              child: Text("Welcome back Again!", style: TextStyle(
                color: AppColors.primary,
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Urbanist'    
              ),),  
              
              ),
              SizedBox(height: 20.h),
              Customtextfield( 
                text: "enter your email",
               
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
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    GoRouter.of(context).push(AppRoutes.ForgetPassword);
                  },
                  child: Text("forget password?", style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    
                  )),
                ),
              ),
              SizedBox(height: 40.h),
              MyBbutton( 
                text: "Login",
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
               svgpicture()
             ],
            ),
          ),
        ),
      ),
    );
  }
}