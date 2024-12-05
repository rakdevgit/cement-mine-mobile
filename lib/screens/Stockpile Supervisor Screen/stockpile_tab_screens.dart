import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../const/constant.dart';
import '../profile_screen.dart';
import 'stockpile_Trips_screen.dart';
import 'stockpile_dashboard.dart';
import 'stockpile_trip_Supervisor_screen.dart';

class StockpileTabScreen extends StatefulWidget {
  const StockpileTabScreen({super.key});

  @override
  State<StockpileTabScreen> createState() => _StockpileTabScreenState();
}

class _StockpileTabScreenState extends State<StockpileTabScreen> {
  int _selectedPageIndex = 0;

  final List<Widget> _pages = [
    const StockpileDashboard(),
    // const StockpileTripsScreen(),
    const StockpileAllTripScreen(),
    const ProfilePage(),
  ];

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: IndexedStack(
          index: _selectedPageIndex,
          children: _pages,
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(20), topLeft: Radius.circular(20)),
            boxShadow: [
              BoxShadow(color: Colors.black12, spreadRadius: 0, blurRadius: 10),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              onTap: _selectPage,
              currentIndex: _selectedPageIndex,
              type: BottomNavigationBarType.fixed,
              unselectedItemColor: grey,
              selectedItemColor: primaryColor,
              items: [
                const BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard_outlined),
                  activeIcon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                // const BottomNavigationBarItem(
                //   icon: Icon(Icons.add_box_outlined),
                //   label: 'Add Task',
                // ),
                // BottomNavigationBarItem(
                //   icon: SvgPicture.asset(
                //     'assets/icons/basil_add-outline.svg',
                //     colorFilter: ColorFilter.mode(
                //         _selectedPageIndex == 1 ? primaryColor : grey,
                //         BlendMode.srcIn),
                //   ),
                //   label: 'Tonnage',
                // ),
                // BottomNavigationBarItem(
                //   icon: Icon(
                //     Icons.add_box,
                //     color: _selectedPageIndex == 1 ? primaryColor : grey,
                //   ),
                //   label: 'Tonnage',
                // ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    'assets/icons/dumper.svg',
                    colorFilter: ColorFilter.mode(
                        _selectedPageIndex == 1 ? primaryColor : grey,
                        BlendMode.srcIn),
                  ),
                  label: 'Trips',
                ),

                const BottomNavigationBarItem(
                  icon: Icon(Icons.person_outlined),
                  activeIcon: Icon(Icons.person),
                  label: 'My Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
