import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oremetrics/screens/plant_unloading_supervisor_screen/dashboard_screen.dart';
import 'package:oremetrics/screens/plant_unloading_supervisor_screen/trips_ongoing_screen.dart';
import 'package:oremetrics/screens/profile_screen.dart';
import '../../const/constant.dart';

class TabsScreen extends StatefulWidget {
  final String selectedShift;
  final String machineStartTime;
  final String formattedTime;

  const TabsScreen({
    super.key,
    required this.selectedShift,
    required this.machineStartTime,
    required this.formattedTime,
  });

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;

 late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      DashboardScreen(
        selectedShift: widget.selectedShift,
        machineStartTime: widget.machineStartTime,
        formattedTime: widget.formattedTime,
      ),
      const OngoingScreen(),
      const ProfilePage(),
    ];
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  'assets/icons/dumper.svg',
                  colorFilter: ColorFilter.mode(
                      _selectedPageIndex == 1 ? primaryColor : grey, // Fixed index check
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
    );
  }
}
