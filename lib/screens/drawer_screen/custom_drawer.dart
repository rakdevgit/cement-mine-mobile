import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/screens/tab_screen.dart';

import '../Processing Plant Feeding Screen/processing_plant_tab_screen.dart';
import '../Processing Plant Feeding Screen/shift_dashboard_feeding.dart';
import '../Processing Plant Product Supervisor Screen/processing_product_tab_screen.dart';
import '../Stockpile Supervisor Screen/stockpile_shift_dashboard_screen.dart';
import '../Stockpile Supervisor Screen/stockpile_tab_screens.dart';
import '../Weighbridge Supervisor Screen/weighbridge_shift_dashboard_screen.dart';

class CustomDrawer extends ConsumerStatefulWidget {
  const CustomDrawer({
    super.key,
  });

  @override
  ConsumerState<CustomDrawer> createState() => _CustomDrawer();
}

class _CustomDrawer extends ConsumerState<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: EdgeInsets.only(top: 20),
      child: ListView(
        children: <Widget>[
          ListTile(
            title: const Text(
              'Material extraction',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF717171),
                fontFamily: 'Robotobold',
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TabsScreen()),
              );
            },
          ),
          // const SizedBox(height: 1),
          ListTile(
            title: const Text(
              'Weighbridge',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF717171),
                fontFamily: 'Robotobold',
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const WeighbridgeShiftDashboard()),
              );
            },
          ),
          ListTile(
            title: const Text(
              'Stockpile',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF717171),
                fontFamily: 'Robotobold',
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const StockpileShiftDashboard()),
              );
            },
          ),
          ListTile(
            title: const Text(
              'Weighbridge 2',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF717171),
                fontFamily: 'Robotobold',
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const WeighbridgeShiftDashboard()),
              );
            },
          ),
          const SizedBox(height: 1),
          ListTile(
            title: const Text(
              'Plant Feeding',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF717171),
                fontFamily: 'Robotobold',
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const PlantFeedingShiftDashboard()),
              );
            },
          ),
          // const SizedBox(height: 1),
          // ListTile(
          //   title: const Text(
          //     'Processing Plant Product',
          //     style: TextStyle(
          //       fontSize: 15,
          //       color: Color(0xFF717171),
          //       fontFamily: 'Robotobold',
          //     ),
          //   ),
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //           builder: (context) => const ProcessingProductTabScreen()),
          //     );
          //   },
          // ),
          // const SizedBox(height: 1),
          // ListTile(
          //   title: const Text(
          //     'Dispatch Weighbridge',
          //     style: TextStyle(
          //       fontSize: 15,
          //       color: Color(0xFF717171),
          //       fontFamily: 'Robotobold',
          //     ),
          //   ),
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //           builder: (context) => const DispatchWeighbridgeTabScreen()),
          //     );
          //   },
          // ),
          // const SizedBox(height: 1),
          // ListTile(
          //   title: const Text(
          //     'Mine Check Out Post',
          //     style: TextStyle(
          //       fontSize: 15,
          //       color: Color(0xFF717171),
          //       fontFamily: 'Robotobold',
          //     ),
          //   ),
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //           builder: (context) => MineCheckOutPostTabScreen()),
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
