import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../const/constant.dart';
import '../profile_screen.dart';
import 'processing_plant_Trips_screen.dart';
import 'processing_plant_dashboard.dart';
import 'processing_plant_newtaskpage_screen.dart';

class ProcessingPlantTabScreen extends ConsumerStatefulWidget {
  const ProcessingPlantTabScreen({super.key});

  @override
  ConsumerState<ProcessingPlantTabScreen> createState() =>
      _ProcessingPlantTabScreenState();
}

class _ProcessingPlantTabScreenState
    extends ConsumerState<ProcessingPlantTabScreen> {
  int _selectedPageIndex = 0;

  final List<Widget> _pages = [
    const ProcessingPlantDashboard(),
    const ProcessingPlantNewTaskPage(),
    const ProcessingPlantTripsScreen(),
    const ProfilePage(),
  ];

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
              const BottomNavigationBarItem(
                icon: Icon(Icons.add_box),
                label: 'Feeding',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  'assets/icons/TrackIcon.svg',
                  colorFilter: ColorFilter.mode(
                      _selectedPageIndex == 2 ? primaryColor : grey,
                      BlendMode.srcIn),
                ),
                label: 'Track',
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
