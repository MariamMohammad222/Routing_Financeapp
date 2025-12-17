import 'package:flutter_application_3/widgets/svg_container.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
class svgpicture extends StatelessWidget {
  const svgpicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
       SvgContainerer(svgPath:'assets/icons/Google.svg'),
       SizedBox(width: 10,),
       SvgContainerer(svgPath:'assets/icons/Facebook.svg'),
        SizedBox(width: 10,),
        SvgContainerer(svgPath:'assets/icons/Apple.svg'),
        
    ]);
  }
}   