// import 'package:flutter/material.dart';
// import 'package:oremetrics/screens/plant_unloading_supervisor_screen/trips_ongoing_screen.dart';


// class TripsCompletedScreen extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//      return Scaffold(
//       backgroundColor: Colors.white,
//      appBar: AppBar(
//       title: Row(
//         children: [
//           const Text("Ongoing Trips", style: TextStyle(color: Colors.black)),
//           SizedBox(width: 140,),
//           Image.asset('assets/images/ri_search-line.png'),
          
//         ],
//       ),
//      ),
//      body: SafeArea(
//        child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           //===========================================================================================Expanded Button 
//           child: Column( // Using Column to stack widgets vertically
//             children: [
//               Row(
//                 children: [
//                   Expanded(
//                     child: SizedBox(
//                       height: 35,
//                       child: ElevatedButton(
//                         onPressed: () {
//                            Navigator.push(context, MaterialPageRoute(builder: (context) => OngoingScreen(),)
//                         );
//                         },
//                         child: Text("Incoming"),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 10),
//                   Expanded(
//                     child: SizedBox(
//                       height: 35,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.push(context, MaterialPageRoute(builder: (context) => TripsCompletedScreen(),)
//                         );
//                         },
//                         child: const Text("Completed"),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20), // Space between buttons and the SizedBox
//               //=================================================================================================Conteiner Complated
//               Container(
//                 height: 203,
//                 width: 328,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Color(0xFFEBEBEB), width: 2), // Border with color and width
//                   borderRadius: BorderRadius.circular(8), // Optional rounded corners
//                 ),
               
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             const Text(
//                               "ZXX-AS21",
//                               style: TextStyle(color: Colors.black , fontSize: 16),
//                             ),
//                             const SizedBox(width: 116,),
//                             SizedBox(
//                               height: 20,
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFF43BF57),
                                  
//                                 ),
                                
//                                                     onPressed: () {
//                                                       null;
//                                                     },
//                                                     child: const Text("Complated"),
//                                                   ),
                                                
//                             ),
//                             SizedBox(height: 48,)
//                          ],
//                         ),
//                         const SizedBox(width: 100,),
//                          Container(
//                          height: 0.5, 
//                          width: double.infinity, 
//                          color: Colors.grey, 
//                         ),
//                          Row(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Image.asset('assets/images/tabler_location.png',),
                          
//                         ),
//                         Text('Source'),
//                         SizedBox(width: 125,),
//                         Image.asset('assets/images/carbon_location.png'),
//                         SizedBox(width: 8,),
//                         Text('Destination'),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Row(
//                             children: [
//                               Image.asset('assets/images/material-symbols_weight-outline.png'),
//                               SizedBox(width: 8),
//                               Text('5OT'),
//                             ],
//                           ), 
//                         ),
//                          Row(
//                            children: [
//                              Padding(
//                                padding: const EdgeInsets.all(8.0),
//                                child: Image.asset('assets/images/bi_person.png'),
//                              ),
//                              Text('R V Malu', style: TextStyle(color: Color(0xFFA4A4A4)),)
//                            ],
//                          ),
//                          Row(
//                            children: [
//                              Padding(
//                                padding: const EdgeInsets.all(8.0),
//                                child: Image.asset('assets/images/carbon_time.png'),
//                              ),
//                              Text('12:00PM',style: TextStyle(color: Color(0xFFA4A4A4))),
//                              SizedBox(width: 130,),
//                              Image.asset('assets/images/carbon_time.png'),
//                              Text('01:00PM',style: TextStyle(color: Color(0xFFA4A4A4))),
//                            ],
//                          ),
                         
//                       ],
//                     )
                
//                       ]
//                     ),
//                   ),
//               ),
//               SizedBox(height: 10,),
//               //========================================================================================================Conteiner 50h
//               Container(
//                 height: 50,
//                 width: 328,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Color(0xFFEBEBEB), width: 2), // Border with color and width
//                   borderRadius: BorderRadius.circular(8), // Optional rounded corners
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//                     children: [
//                       Text('ZXX_AS21',style: TextStyle(fontSize: 16),),
//                       SizedBox(width: 110,),
//                       SizedBox(
//                         height: 20,
//                         child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFF43BF57),
//                         ),
//                         onPressed: (){
//                           null;
//                         }, child: Text('Complated')),
//                         )
                      
//                     ],
//                   ),
//                 ),
//                 ),

//                 SizedBox(height: 10,),
//                 //========================================================================================================Conteiner 50h
//               Container(
//                 height: 50,
//                 width: 328,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Color(0xFFEBEBEB), width: 2), // Border with color and width
//                   borderRadius: BorderRadius.circular(8), // Optional rounded corners
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//                     children: [
//                       Text('ZXX_AS20',style: TextStyle(fontSize: 16),),
//                       SizedBox(width: 110,),
//                       SizedBox(
//                         height: 20,
//                         child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFF43BF57),
//                         ),
//                         onPressed: (){
//                           null;
//                         }, child: Text('Complated')),
//                         )
                      
//                     ],
//                   ),
//                 ),
//                 ),
//             ]
     
//                   ),
//      ),
//               ),
//      );

          
//   }
// }
