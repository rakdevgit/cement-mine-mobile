// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:oremetrics/const/constant.dart';
// import 'package:oremetrics/screens/login_screen.dart';
// import 'package:oremetrics/widgets/text_field_widget.dart';
// import 'package:resize/resize.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class StockpileWeighbridgeProfile extends StatelessWidget {
//   const StockpileWeighbridgeProfile({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: SingleChildScrollView(
//           child: Stack(
//             alignment: AlignmentDirectional.topEnd,
//             children: [ 
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Stack(
//                     alignment: AlignmentDirectional.bottomCenter,
//                     children: [
//                       SizedBox(
//                         height: 190.h,
//                         child: Container(
//                           width: 360.w,
//                           height: 190.h,
//                           padding: EdgeInsets.only(bottom: 40.h),
//                           decoration: const BoxDecoration(
//                             borderRadius: BorderRadius.only(
//                               bottomLeft: Radius.circular(20),
//                               bottomRight: Radius.circular(20),
//                             ),
//                           ),
//                           child: Image.asset(
//                             'assets/images/profilebackground.png',
//                             fit: BoxFit.cover,
//                             alignment: Alignment.bottomLeft,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         height: 100,
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.white, width: 2),
//                           shape: BoxShape.circle,
//                           image: const DecorationImage(
//                               image: AssetImage('assets/images/dp.jpg')),
//                         ),
//                       )
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const Text(
//                     'Prajwal Pandey',
//                     style: TextStyle(
//                       color: Color(0xFF1E1E1E),
//                       fontSize: 20,
//                       fontFamily: 'Lato',
//                       fontWeight: FontWeight.w500,
//                       height: 0,
//                     ),
//                   ),
//                   const Text(
//                     'Stockpile Weighbridge Supervisor | Department of Mining',
//                     style: TextStyle(
//                       color: Color(0xFF898989),
//                       fontSize: 12,
//                       fontFamily: 'Lato',
//                       fontWeight: FontWeight.w400,
//                       height: 0,
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 40,
//                   ),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 20.w),
//                     child: Column(
//                       children: [
//                         const TextFieldWidget(hint: 'Mine ID', text: '665321'),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         TextFieldWidget(
//                             icon: Icon(
//                               Icons.mail_outline,
//                               color: primaryColor,
//                             ),
//                             hint: 'Email',
//                             text: 'Rahulp@gmail.com'),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         TextFieldWidget(
//                             icon: Icon(
//                               Icons.call_outlined,
//                               color: primaryColor,
//                             ),
//                             text: '9234567890'),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         TextFieldWidget(
//                             icon: Icon(
//                               Icons.location_on_outlined,
//                               color: primaryColor,
//                             ),
//                             hint: 'Email',
//                             text: '251, London Street, Nagpur, 440033'),
//                         const SizedBox(height: 30),
//                         AspectRatio(
//                           aspectRatio: 1.5,
//                           child: Image.asset(
//                             'assets/images/map.jpg',
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: IconButton(
//                     onPressed: () async {
//                       SharedPreferences.getInstance().then((prefs) {
//                         prefs.remove('loginData');
//                       });
//                       Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const LoginScreen()));
//                     },
//                     icon: Icon(
//                       Icons.logout,
//                       color: primaryColor,
//                       size: 30,
//                     )),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
