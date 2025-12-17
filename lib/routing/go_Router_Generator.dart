import 'package:flutter_application_3/confirm_password_chande.dart';
import 'package:flutter_application_3/create_new_password.dart';
import 'package:flutter_application_3/forget_password.dart';
import 'package:flutter_application_3/onboarding.dart';
import 'package:flutter_application_3/routing/Approutes.dart';
import 'package:flutter_application_3/login.dart';
import 'package:flutter_application_3/widgets/screen3.dart';
import 'package:go_router/go_router.dart';
class GoRouterGenerator {
  static GoRouter router = GoRouter(
    initialLocation: AppRoutes.onboarding,
    routes: [
      GoRoute(    
        path: AppRoutes.onboarding,
        name: AppRoutes.onboarding,
        builder: (context, state) =>  Screen1(),
      ),
      GoRoute(
        path: AppRoutes.Login,
        name: AppRoutes.Login,
        builder: (context, state) => Login(),
      ),
      GoRoute(
        path: AppRoutes.Signup,
        name: AppRoutes.Signup,
        builder: (context, state) => SIGNUP(),  
      ),
     
      GoRoute(
        path: AppRoutes.ForgetPassword,
        name: AppRoutes.ForgetPassword,
        builder: (context, state) => ForgetPassword(),
      ),
      GoRoute(
                path: AppRoutes.CreateNewPassword,
                name: AppRoutes.CreateNewPassword,
                builder: (context, state) => CreateNewPassword(),
      ),
      GoRoute(
        path: AppRoutes.confirmPassword
        ,
        name: AppRoutes.confirmPassword,
        builder: (context, state) => ConfirmPasswordChande(),
      ),  
    ],
  );
}