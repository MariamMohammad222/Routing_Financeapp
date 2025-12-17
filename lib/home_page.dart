import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/widgets/appbar.dart';
import 'package:flutter_application_3/widgets/balanceCard.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter_application_3/widgets/categor.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
List<Balancecard>balanceCards=[
  Balancecard(),
  Balancecard(),
  Balancecard(),
  Balancecard(),


];
int currentIndexx=0;
int indexx=0;

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     bottomNavigationBar: BottomNavigationBar(
      
     type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
        currentIndex: indexx,
        onTap: (index) {
          setState(() {
            indexx = index;
            
          });
        },
       items:  <BottomNavigationBarItem>[
         BottomNavigationBarItem(
           icon: Icon(Icons.home),
           label: 'Home',
         ),
         BottomNavigationBarItem(
           icon: Icon( Icons.stacked_bar_chart,),
           label: 'statics',
         ),
        
         BottomNavigationBarItem(
           icon: Container(
             height: 56.h,
             width: 56.w,
             
             decoration: BoxDecoration(
              shape: BoxShape.circle,
               color: AppColors.primary,
              // borderRadius: BorderRadius.circular(50.r),
             ),
             child: Container(
              height: 30.h,
              width: 30.w,
              //color: Colors.white,
              decoration: BoxDecoration(
                
                //color: Colors.white,
                 borderRadius: BorderRadius.circular(15.r), 
              ),
              child: Icon(Icons.add,size: 20.sp,color: Colors.white,),),
           ),
           label: 'wallet',
         ),
          BottomNavigationBarItem(
           icon: Icon(Icons.card_giftcard),
           label: 'card',
         ),
          BottomNavigationBarItem(
           icon: Icon(Icons.person),
           label: 'profile',
         ),
       ],
     ),
      body: 
          
             
               SafeArea(
                 child: Padding(
                   padding: const EdgeInsets.all(16.0),
                   
                     child: SingleChildScrollView(
                       child: Column(
                       mainAxisAlignment: MainAxisAlignment.start,
                                           //crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                          Appbar(),
                           SizedBox(height: 10.h,),
                           Align(
                             alignment: Alignment.centerLeft,
                             child: SizedBox(
                              height: 287.h,
                              
                               child: CarouselSlider(
                                  items: balanceCards,
                                  options: CarouselOptions(
                                    padEnds: false,
                                     height: 300.h,
                                     aspectRatio:3,
                                     viewportFraction: 0.70,
                                     initialPage: 0,
                                    enableInfiniteScroll: false,
                                    // reverse: true,
                                    // autoPlay: true,
                                   
                                    // autoPlayCurve: Curves.bounceIn,
                                     enlargeCenterPage: true,
                                     enlargeFactor: 0.22,
                                   
                                     scrollDirection: Axis.horizontal,
                                    onPageChanged: (index, reason) {
                                      setState(() {
                                        currentIndexx = index;
                                      });
                                    },
                                  )
                                ),
                             ),
                           ),
                           DotsIndicator(
                          
                         dotsCount: balanceCards.length,
                         position: currentIndexx.toDouble(),
                       
                         
                         
                         decorator: DotsDecorator(
                           size: const Size.square(9.0),
                           activeSize: const Size(18.0, 9.0),
                           activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0.r)),
                         ),
                       ),
                       SizedBox(height:10,),
                       SizedBox(
                         height:400.h,
                         
                         child: GridView.builder(
                          shrinkWrap: false,
                           itemCount: 4,
                           gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2), itemBuilder:(context, index) {
                           return Category();
                         },),
                       )
                          
                         ],
                       ),
                     ),
                   ),
                 ),
               
             
          
        
      
    );
  }
}