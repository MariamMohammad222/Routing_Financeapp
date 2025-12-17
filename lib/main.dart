import 'package:flutter/material.dart';
import 'package:flutter_application_3/home_page.dart';


import 'package:flutter_application_3/routing/go_Router_Generator.dart';
import 'package:flutter_application_3/staticsPage.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(
  const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) 
      {

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Staticspage(),
        );
      },
    );
  }
}

