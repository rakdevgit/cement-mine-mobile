import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/widgets/dashboard_top.dart';
import 'package:oremetrics/widgets/line_chart_card.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:resize/resize.dart';

import '../../const/custom_snackbar.dart';
import '../../const/notify.dart';
import '../../data/line_chart_data.dart';
import '../../widgets/box_icon.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/liner_progess.dart';
import '../drawer_screen/custom_drawer.dart';

class ProcessingProductDashboard extends ConsumerWidget {
  const ProcessingProductDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = LineData();
    DateTime? lastBackPressTime;

    Future<bool> handleBackButtonPress() async {
      DateTime currentTime = DateTime.now();
      bool backButtonPressedOnce = lastBackPressTime == null ||
          currentTime.difference(lastBackPressTime!) >
              const Duration(seconds: 2);

      if (backButtonPressedOnce) {
        lastBackPressTime = currentTime;
        mySnackBar(text: 'Press back again to exit', context: context);
        return false; // Don't pop the route, just show the Snackbar
      }

      return true; // Allow popping the route (exiting the app)
    }

    // WillPopScope(
    //   onWillPop: handleBackButtonPress,

    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu), // The menu icon for the drawer
              onPressed: () {
                Scaffold.of(context).openDrawer(); // This opens the drawer
              },
            );
          },
        ),
      ),
      drawer: const Drawer(
        child: CustomDrawer(), // Your custom drawer widget
      ),
      body: Screen(
        children: [
          // const SizedBox(height: 19),
          const DashboardTopWidget(),
          SizedBox(height: 20.h),
          const Text(
            'Overview',
            style: TextStyle(
              color: Color(0xFF303030),
              fontSize: 22,
              fontWeight: FontWeight.w600,
              height: 0,
            ),
          ),
          SizedBox(height: 15.h),
          // const DashboardTargetCard(),
          CustomCardWidget(
            height: 190.h,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                        top: 5.h,
                        left: 10.w,
                      ),
                      child: const BoxIconWidget(
                          color: Color.fromARGB(255, 255, 240, 222),
                          iconPath: 'assets/icons/Crusher.svg'),
                    ),
                    SizedBox(
                      width: 150.w,
                      child: const Text(
                        'TARGET',
                        style: TextStyle(
                          color: Color(0x19303030),
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                          height: 0,
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 6),
                const LinearProgressWidget(
                    text: 'Total Target',
                    color: Color(0xFF00D09C),
                    value: 50,
                    progress: 1),
                const SizedBox(height: 20),
                const LinearProgressWidget(
                    text: 'Completed',
                    color: Color(0xFF0091E7),
                    value: 33,
                    progress: 33 / 50),
                const SizedBox(height: 10),
                Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                        margin: EdgeInsets.only(
                          top: 9.h,
                          left: 14.w,
                        ),
                        child: const Text(
                          "Material Type",
                          style: TextStyle(
                            color: Color(0xFF909090),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 0,
                          ),
                        )),
                    Container(
                      margin: EdgeInsets.only(
                        left: 40.w,
                        top: 9.h,
                      ),
                      child: const Text(
                        'ROM-1',
                        style: TextStyle(
                          color: Color.fromARGB(255, 48, 48, 48),
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          height: 0,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          // const SizedBox(height: 10),
          // Row(
          //   children: [
          //     DashboardMaterialCardWidget(
          //       title: 'material',
          //       iconPath: 'assets/icons/stone.svg',
          //       value: 23,
          //       boxColor: const Color(0xFFFFF6DD),
          //       textColor: const Color(0xFFFFC000),
          //     ),
          //     const SizedBox(width: 10),
          //     const DashboardMaterialCardWidget(
          //       title: 'Waste',
          //       iconPath: 'assets/icons/waste.svg',
          //       value: 10,
          //       boxColor: Color(0xFFFFF3E1),
          //       textColor: Color(0xFFE78800),
          //     ),
          //   ],
          // ),
          SizedBox(height: 25.h),
          const Text(
            'Production Rate (Ton/Hr)',
            style: TextStyle(
              color: Color(0xFF303030),
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 0,
            ),
          ),
          SizedBox(height: 15.h),
          Container(
            height: 300.h,
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(
                    color: Color.fromARGB(255, 236, 234, 234),
                    width: 2.0), // Add a border
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: BarChart(
              BarChartData(
                // alignment: BarChartAlignment.spaceAround,
                maxY: 320,
                minY: 0,
                groupsSpace: 12,
                barTouchData: BarTouchData(
                  enabled: true,
                ),
                backgroundColor: Colors.white,
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return data.barBottomTitle[value.toInt()] != null
                            ? SideTitleWidget(
                                axisSide: meta.axisSide,
                                child: Text(
                                    data.barBottomTitle[value.toInt()]
                                        .toString(),
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey[400])),
                              )
                            : const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return data.barLeftTitle[value.toInt()] != null
                            ? Text(data.barLeftTitle[value.toInt()].toString(),
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey[400]))
                            : const SizedBox();
                      },
                      showTitles: true,
                      interval: 1,
                      reservedSize: 40,
                    ),
                  ),
                ),
                gridData: const FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 25),
                borderData: FlBorderData(show: false),
                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [
                      BarChartRodData(
                          toY: 50,
                          color: Colors.blue,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  ),
                  BarChartGroupData(
                    x: 20,
                    barRods: [
                      BarChartRodData(
                          toY: 100,
                          color: Colors.green,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  ),
                  BarChartGroupData(
                    x: 40,
                    barRods: [
                      BarChartRodData(
                          toY: 150,
                          color: Colors.purple,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  ),
                  BarChartGroupData(
                    x: 60,
                    barRods: [
                      BarChartRodData(
                          toY: 200,
                          color: Colors.orange,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  )
                ],
              ),
            ),
          ),

          SizedBox(height: 25.h),

          const Text(
            'Grade wise Tonnage',
            style: TextStyle(
              color: Color(0xFF303030),
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 0,
            ),
          ),

          SizedBox(height: 15.h),

          Container(
            height: 300.h,
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(
                    color: Color.fromARGB(255, 236, 234, 234),
                    width: 2.0), // Add a border
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: BarChart(
              BarChartData(
                // alignment: BarChartAlignment.spaceAround,
                maxY: 320,
                minY: 0,
                groupsSpace: 12,
                barTouchData: BarTouchData(
                  enabled: true,
                ),
                backgroundColor: Colors.white,
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return data.barBottomTitle[value.toInt()] != null
                            ? SideTitleWidget(
                                axisSide: meta.axisSide,
                                child: Text(
                                    data.barBottomTitle[value.toInt()]
                                        .toString(),
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey[400])),
                              )
                            : const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      getTitlesWidget: (double value, TitleMeta meta) {
                        return data.barLeftTitle[value.toInt()] != null
                            ? Text(data.barLeftTitle[value.toInt()].toString(),
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey[400]))
                            : const SizedBox();
                      },
                      showTitles: true,
                      interval: 1,
                      reservedSize: 40,
                    ),
                  ),
                ),
                gridData: const FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 25),
                borderData: FlBorderData(show: false),
                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [
                      BarChartRodData(
                          toY: 50,
                          color: Colors.blue,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  ),
                  BarChartGroupData(
                    x: 20,
                    barRods: [
                      BarChartRodData(
                          toY: 100,
                          color: Colors.green,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  ),
                  BarChartGroupData(
                    x: 40,
                    barRods: [
                      BarChartRodData(
                          toY: 150,
                          color: Colors.purple,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  ),
                  BarChartGroupData(
                    x: 60,
                    barRods: [
                      BarChartRodData(
                          toY: 200,
                          color: Colors.orange,
                          width: 35.h,
                          borderRadius: BorderRadius.zero),
                    ],
                  )
                ],
              ),
            ),
          ),

          SizedBox(height: 15.h),

          const Text(
            'Actual vs. Planned Feeding',
            style: TextStyle(
              color: Color(0xFF303030),
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 0,
            ),
          ),

          SizedBox(height: 15.h),

          const LineChartCard(),

          SizedBox(height: 15.h),
        ],
      ),
    );
  }
}
