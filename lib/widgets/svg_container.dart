import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SvgContainerer extends StatelessWidget {
  String svgPath;
   SvgContainerer({Key? key,  required this.svgPath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container( 
                width: 100.w,
                height: 56.h,
                
              decoration: BoxDecoration(
               // color: Color(0xffE8ECF4),
                borderRadius: BorderRadius.circular(10.r),
                
              ),
              
              child:SvgPicture.asset(
                //fit: BoxFit.scaleDown,
                svgPath)
              );
  }
}