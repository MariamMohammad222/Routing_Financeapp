import 'package:flutter/material.dart';
import 'package:flutter_application_3/constants/app_colors.dart';
import 'package:flutter_application_3/constants/text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
class Staticspage extends StatefulWidget {
  
  const Staticspage({super.key});

  @override
  State<Staticspage> createState() => _StaticspageState();
}

class _StaticspageState extends State<Staticspage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column( 
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Align(
                  alignment: Alignment.centerLeft,
                  child: Container( 
                    width: 48.w,
                    height: 48.h,
                  decoration: BoxDecoration(
                    color: Color(0xffE8ECF4),
                    //borderRadius: BorderRadius.circular(10.r),
                    shape: BoxShape.circle
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios_new, size: 16.sp, color:AppColors.black ,),
                  ),
                  ),
                ),
                Text("Reload",style: AppTextStyle.textStyle2,),
                 Align(
                  alignment: Alignment.centerLeft,
                  child: Container( 
                    width: 48.w,
                    height: 48.h,
                  decoration: BoxDecoration(
                    color: Color(0xffE8ECF4),
                    //borderRadius: BorderRadius.circular(10.r),
                    shape: BoxShape.circle
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.more_horiz, size: 16.sp, color:AppColors.black ,),
                  ),
                  ),
                ),
              ]
               
            ),
            SizedBox(height: 24.h,),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                height: 400.h,
                child: BarChart(
                      BarChartData(
                        barTouchData: barTouchData,
                        titlesData: titlesData,
                        borderData: borderData,
                        barGroups: barGroups,
                        gridData: const FlGridData(show: true),
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 20,
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarTouchData get barTouchData => BarTouchData(
        enabled: false,
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (group) => Colors.transparent,
          tooltipPadding: EdgeInsets.zero,
          tooltipMargin: 8,
          getTooltipItem: (
            BarChartGroupData group,
            int groupIndex,
            BarChartRodData rod,
            int rodIndex,
          ) {
          
          },
        ),
      );

  Widget getTitles(double value, TitleMeta meta) {
    final style = TextStyle(
      color: Colors.blueAccent,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    String text = switch (value.toInt()) {
      0 => 'Mn',
      1 => 'Te',
      2 => 'Wd',
      3 => 'Tu',
      4 => 'Fr',
      5 => 'St',
      6 => 'Sn',
      _ => '',
    };
    return SideTitleWidget(
      meta:meta,
      space: 10,
      child: Text(text, style: style),
    );
  }

  FlTitlesData get titlesData => FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: getTitles,
          ),
        ),
       leftTitles: AxisTitles(
  sideTitles: SideTitles(
    showTitles: true,
    interval: 2,     // كل كام رقم يظهر (0، 2، 4، 6...)
    reservedSize: 40, // مساحة تكفي للأرقام
    getTitlesWidget: (value, meta) {
      return Text(
        value.toInt().toString(),
        style: TextStyle(
          color: Colors.black,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      );
    },
  ),
),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        rightTitles:  AxisTitles(
          sideTitleAlignment:SideTitleAlignment.border,
          sideTitles: SideTitles(showTitles: false),
        ),
      );

  FlBorderData get borderData => FlBorderData(
        show: false,
      );

  

  List<BarChartGroupData> get barGroups => [
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(
              toY: 8,
              width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
            ),
            BarChartRodData(
              toY: 10,
              color: Colors.amber,
               width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
              
            
            )
          ],
          showingTooltipIndicators: [0],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [
            BarChartRodData(
              toY: 8,
              width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
            ),
            BarChartRodData(
              toY: 10,
              color: Colors.amber,
               width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
              
            
            )
          ],
          showingTooltipIndicators: [0],
        ),
        BarChartGroupData(
          x: 2,
          barRods: [
            BarChartRodData(
              toY: 8,
              width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
            ),
            BarChartRodData(
              toY: 10,
              color: Colors.amber,
               width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
              
            
            )
          ],
          showingTooltipIndicators: [0],
        ),
        BarChartGroupData(
          x: 3,
          barRods: [
            BarChartRodData(
              toY: 8,
              width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
            ),
            BarChartRodData(
              toY: 10,
              color: Colors.amber,
               width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
              
            
            )
          ],
          showingTooltipIndicators: [0],
        ),
        BarChartGroupData(
          x: 4,
          barRods: [
            BarChartRodData(
              toY: 8,
              width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
            ),
            BarChartRodData(
              toY: 10,
              color: Colors.amber,
               width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
              
            
            )
          ],
          showingTooltipIndicators: [0],
        ),
       
        BarChartGroupData(
          x: 6,
          barRods: [
            BarChartRodData(
              toY: 8,
              width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
            ),
            BarChartRodData(
              toY: 10,
              color: Colors.amber,
               width: 18,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
             
              
            
            )
          ],
          showingTooltipIndicators: [0],
        ),
      ];
}



          

   