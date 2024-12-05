// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:oremetrics/models/task_model.dart';
// import 'package:oremetrics/screens/trip_detail_screen.dart';
// import 'package:oremetrics/widgets/page.dart';
// import 'package:oremetrics/widgets/trips_filter_widget.dart';
// import 'package:resize/resize.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class CustomeTabBar extends ConsumerStatefulWidget {
//   const CustomeTabBar({super.key});

//   @override
//   ConsumerState<CustomeTabBar> createState() => _CustomeTabBarState();
// }

// class _CustomeTabBarState extends ConsumerState<CustomeTabBar> {
//   bool setIsActive = true;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           GestureDetector(
//             onTap: () {
//               setState(() {
//                 setIsActive = true;
//               });
//             },
//             child: Container(
//               // height: 4.h,
//               // width: 36.w,
//               // margin: EdgeInsets.only(right: 3.h, top: 2.h),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(18.sp),
//                 color: setIsActive == true
//                     ? const Color.fromARGB(255, 213, 255, 223)
//                     : const Color.fromARGB(255, 80, 80, 80),
//               ),
//               alignment: Alignment.center,
//               child: Text(
//                 'Add Open Price Item',
//                 style: TextStyle(
//                   fontFamily: 'Lato',
//                   fontWeight: FontWeight.w500,
//                   height: 0,
//                   fontSize: 9.sp,
//                   color: setIsActive == true
//                       ? const Color.fromARGB(255, 5, 206, 50)
//                       : Colors.white,
//                 ),
//               ),
//             ),
//           ),
//           GestureDetector(
//             onTap: () {
//               setState(() {
//                 setIsActive = false;
//               });
//             },
//             child: Container(
//               // height: 4.h,
//               // width: 36.w,
//               // margin: EdgeInsets.only(right: 60.w, top: 2.h),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(18.sp),
//                 color: setIsActive == false
//                     ? const Color.fromARGB(255, 255, 249, 197)
//                     : const Color.fromARGB(255, 80, 80, 80),
//               ),
//               alignment: Alignment.center,
//               child: Text(
//                 'Add Fixed Price Item',
//                 style: TextStyle(
//                   fontSize: 9.sp,
//                   color: setIsActive == false
//                       ? const Color.fromARGB(255, 198, 178, 0)
//                       : Colors.white,
//                   fontFamily: 'Robotomedium',
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
