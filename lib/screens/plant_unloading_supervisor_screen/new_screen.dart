// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: TripDetailsScreen(),
//     );
//   }
// }

// class TripDetailsScreen extends StatefulWidget {
//   const TripDetailsScreen({super.key});

//   @override
//   _TripDetailsScreenState createState() => _TripDetailsScreenState();
// }

// class _TripDetailsScreenState extends State<TripDetailsScreen> {
//   bool _isExpanded = false; // Track the expanded state

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Trip Details")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: () {
//                 setState(() {
//                   _isExpanded = !_isExpanded; // Toggle expansion
//                 });
//               },
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 curve: Curves.easeInOut,
//                 width: 350,
//                 padding: const EdgeInsets.all(12),
//                 height: _isExpanded ? 300 : 80, // Expands when clicked
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(15),
//                   boxShadow: const [
//                     BoxShadow(
//                         color: Colors.black26, blurRadius: 5, spreadRadius: 2),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Main trip row (Header)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           "Trip ID: ZXX-AS21",
//                           style: TextStyle(color: Colors.black, fontSize: 16),
//                         ),
//                         Row(
//                           children: [
//                             const Text("Completed", style: TextStyle(color: Colors.green)),
//                             Icon(
//                               _isExpanded
//                                   ? Icons.keyboard_arrow_up
//                                   : Icons.keyboard_arrow_down,
//                               color: Colors.black54,
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),

//                     if (_isExpanded) ...[
//                       const Divider(),

//                       // Source & Destination
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset('assets/images/tabler_location.png', width: 20),
//                               const SizedBox(width: 5),
//                               const Text("Source"),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Image.asset('assets/images/carbon_location.png', width: 20),
//                               const SizedBox(width: 5),
//                               const Text("Destination"),
//                             ],
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 10),

//                       // Weight
//                       Row(
//                         children: [
//                           Image.asset('assets/images/material-symbols_weight-outline.png',
//                               width: 20),
//                           const SizedBox(width: 8),
//                           const Text("5OT"),
//                         ],
//                       ),

//                       const SizedBox(height: 10),

//                       // Driver Information
//                       Row(
//                         children: [
//                           Image.asset('assets/images/bi_person.png', width: 20),
//                           const SizedBox(width: 8),
//                           const Text("Driver: R V Malu",
//                               style: TextStyle(color: Color(0xFFA4A4A4))),
//                         ],
//                       ),

//                       const SizedBox(height: 10),

//                       // Start & End Time
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset('assets/images/carbon_time.png', width: 20),
//                               const SizedBox(width: 5),
//                               const Text("Start: 12:00PM",
//                                   style: TextStyle(color: Color(0xFFA4A4A4))),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Image.asset('assets/images/carbon_time.png', width: 20),
//                               const SizedBox(width: 5),
//                               const Text("End: 01:00PM",
//                                   style: TextStyle(color: Color(0xFFA4A4A4))),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
