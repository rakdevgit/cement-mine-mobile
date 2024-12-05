// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:oremetrics/Provider/edit_mode_provider.dart';
// import 'package:oremetrics/Provider/initial_form_provider.dart';
// import 'package:oremetrics/Provider/trips_provider.dart';
// import 'package:oremetrics/widgets/button_widget.dart';
// import 'package:oremetrics/widgets/dashboard_material_card.dart';
// import 'package:oremetrics/widgets/dashboard_target_card.dart';
// import 'package:oremetrics/widgets/dashboard_top.dart';
// import 'package:oremetrics/widgets/drop_down_widget.dart';
// import 'package:oremetrics/widgets/line_chart_card.dart';
// import 'package:oremetrics/widgets/page.dart';
// import 'package:oremetrics/widgets/text_field_widget.dart';
// import 'package:oremetrics/widgets/timer_frame_widget.dart';
// import 'package:intl/intl.dart';
// import 'package:resize/resize.dart';

// import '../../const/constant.dart';
// import 'dispatch_weighbridge_dashboard.dart';
// import 'dispatch_weighbridge_newtaskpage_screen.dart';
// import 'dispatch_weighbridge_profile_screen.dart';
// import 'dispatch_weighbridge_trips_screen.dart';

// class DispatchWeighbridgeTabScreen extends ConsumerStatefulWidget {
//   const DispatchWeighbridgeTabScreen({super.key});

//   @override
//   ConsumerState<DispatchWeighbridgeTabScreen> createState() =>
//       _DispatchWeighbridgeTabScreenState();
// }

// class _DispatchWeighbridgeTabScreenState
//     extends ConsumerState<DispatchWeighbridgeTabScreen> {
//   int _selectedPageIndex = 0;

//   final List<Widget> _pages = [
//     const DispatchWeighbridgeDashboard(),
//     const DispatchWeighbridgeNewTaskPage(),
//     const DispatchWeighbridgeTripsScreen(),
//     const DispatchWeighbridgeProfile(),
//   ];

//   void _selectPage(int index) {
//     setState(() {
//       _selectedPageIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(
//         index: _selectedPageIndex,
//         children: _pages,
//       ),
//       bottomNavigationBar: Container(
//         decoration: const BoxDecoration(
//           borderRadius: BorderRadius.only(
//               topRight: Radius.circular(20), topLeft: Radius.circular(20)),
//           boxShadow: [
//             BoxShadow(color: Colors.black12, spreadRadius: 0, blurRadius: 10),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(20),
//             topRight: Radius.circular(20),
//           ),
//           child: BottomNavigationBar(
//             onTap: _selectPage,
//             currentIndex: _selectedPageIndex,
//             type: BottomNavigationBarType.fixed,
//             unselectedItemColor: grey,
//             selectedItemColor: primaryColor,
//             items: [
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.dashboard_outlined),
//                 activeIcon: Icon(Icons.dashboard),
//                 label: 'Dashboard',
//               ),
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.add_box),
//                 label: 'Add Task',
//               ),
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset(
//                   'assets/icons/dumper.svg',
//                   colorFilter: ColorFilter.mode(
//                       _selectedPageIndex == 2 ? primaryColor : grey,
//                       BlendMode.srcIn),
//                 ),
//                 label: 'Trips',
//               ),
//               const BottomNavigationBarItem(
//                 icon: Icon(Icons.person_outlined),
//                 activeIcon: Icon(Icons.person),
//                 label: 'My Profile',
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
