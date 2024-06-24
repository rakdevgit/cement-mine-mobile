import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:oremetrics/widgets/line_chart_card.dart';
import 'package:resize/resize.dart';


import '../data/dummy_data.dart';
import '../widgets/dashboard_material_card.dart';
import '../widgets/dashboard_target_card.dart';
import '../widgets/dashboard_top.dart';
import '../widgets/page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Screen(
      children: [
        const SizedBox(height: 19),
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
        const DashboardTargetCard(),
        const SizedBox(height: 10),
         Row(
          children: [
            DashboardMaterialCardWidget(
              title: material[0],
              iconPath: 'assets/icons/stone.svg',
              value: 23,
              boxColor: const Color(0xFFFFF6DD),
              textColor: const Color(0xFFFFC000),
            ),
            const SizedBox(width: 10),
            const DashboardMaterialCardWidget(
              title: 'Waste',
              iconPath: 'assets/icons/waste.svg',
              value: 10,
              boxColor: Color(0xFFFFF3E1),
              textColor: Color(0xFFE78800),
            ),
          ],
        ),
        SizedBox(height: 40.h),
        const Text(
          'Actual vs. Planned Extraction',
          style: TextStyle(
            color: Color(0xFF303030),
            fontSize: 18,
            fontWeight: FontWeight.w600,
            height: 0,
          ),
        ),
        SizedBox(height: 15.h),
        const LineChartCard()
      ],
    );
  }
}
