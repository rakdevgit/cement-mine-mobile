// import 'package:flutter/material.dart';
// import 'package:flutter_application_figma/complate.dart';

// class TrackPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//      appBar: AppBar(
//       backgroundColor: Colors.white,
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
//           child: Column( //===========================================================================================Expanded Button 
//             children: [
//               Row(
//                 children: [
//                   Expanded(
                   
//                     child: SizedBox(
//                       height: 35,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           null;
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
//                           Navigator.push(context, MaterialPageRoute(builder: (context) => Complete(),)
//                         );
//                         },
//                         child: Text("Completed"),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20), // Space between buttons and the SizedBox
//               //==============================================================================================Inprogress Stop Conteiner
//               Container(
//                 height: 249,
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
//                             const SizedBox(width: 120,),
//                             SizedBox(
//                               height: 20,
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFFF49025),
                                  
//                                 ),
                                
//                                                     onPressed: () {
//                                                       null;
//                                                     },
//                                                     child: const Text("In Progres"),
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
//                            ],
//                          ),
//                          SizedBox(
//                           width: 400,
//                            child: ElevatedButton(
//                             onPressed:(){
//                               null;
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Color(0xFFFFE597),
//                               shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)
//                             ),
//                             ),
                           
//                              child: Text('Stop')
//                              ),
//                          )
//                       ],
//                     )
//                       ],
                      
//                     ),
                    
//                   ),
                  
//                 ),
//                 SizedBox(height: 10,),
//                 // Container(
//                 // width: double.infinity,
//                 //  height: 168,
//                 //  decoration: BoxDecoration(
//                 //     border: Border.all(color: Colors.grey, width: 1),
//                 //      borderRadius: BorderRadius.circular(8),
//                 //      ),
                    
//                 //     ),
//                 //=========================================================================================Inprogres Conteiner 50
//                 Container(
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
//                       Text('ZXX_AS23',style: TextStyle(fontSize: 16),),
//                       SizedBox(width: 110,),
//                       SizedBox(
//                         height: 20,
//                         child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFFF49025),
//                         ),
//                         onPressed: (){
//                           null;
//                         }, child: Text('In Progress')),
//                         )
                      
//                     ],
//                   ),
//                 ),
//                 ),

//                  SizedBox(height: 20,),
//                  //=========================================================================================Inprogres Conteiner 50
//                 Container(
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
//                       Text('ZXX_AS24',style: TextStyle(fontSize: 16),),
//                       SizedBox(width: 110,),
//                       SizedBox(
//                         height: 20,
//                         child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFFF49025),
//                         ),
//                         onPressed: (){
//                           null;
//                         }, child: Text('In Progress')),
//                         )
                      
//                     ],
//                   ),
//                 ),
//                 ),

//                  SizedBox(height: 20,),
//                  //=========================================================================================Inprogres Conteiner 50
//                 Container(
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
//                       Text('ZXX_AS25',style: TextStyle(fontSize: 16),),
//                       SizedBox(width: 110,),
//                       SizedBox(
//                         height: 20,
//                         child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFFF49025),
//                         ),
//                         onPressed: (){
//                           null;
//                         }, child: Text('In Progress')),
//                         )
                      
//                     ],
//                   ),
//                 ),
//                 ),
    
//                  SizedBox(height: 20,),
//                  //=========================================================================================Inprogres Conteiner 50
//                 Container(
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
//                       Text('ZXX_AS26',style: TextStyle(fontSize: 16),),
//                       SizedBox(width: 110,),
//                       SizedBox(
//                         height: 20,
//                         child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                                   backgroundColor:Color(0xFFF49025),
//                         ),
//                         onPressed: (){
//                           null;
//                         }, child: Text('In Progress')),
//                         )
                      
//                     ],
//                   ),
//                 ),
//                 ),
    
                 
    
//             ],
//           ),
          
//         ),
        
//     ),
//     );
//   }
// }
//==============================================================================================================================
//bottom column with $selectedshift
//  Column(
//           children: [
//             Container(
//         width: double.infinity,
//         height: 168,
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey, width: 1),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Column(
//           children: [
//            Container(
//           height: 40,
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey, width: 1),
//             borderRadius: BorderRadius.circular(8),
//             color: const Color(0xFFFFC000),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child:  Text(" $selectedShift", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
//           )
//            ),
//             const Row(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.all(8.0),
//                   child: Text('START SHIFT'),
//                 )
//               ],
//             ),
//             const SizedBox(height: 3),
//             Container(
//               height: 0.5,
//               width: double.infinity,
//               color: Colors.grey,
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Image.asset('assets/images/carbon_time.png'),
//                 ),
//               Text(formattedTime, style: const TextStyle(fontSize: 16)),
//               ],
//             ),
//             const SizedBox(height: 3),
//             Container(
//               height: 0.5,
//               width: double.infinity,
//               color: Colors.grey,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SizedBox(
//                 height: 35,
//                 width: 200,
//                 child: TextButton(
//                   onPressed: () {},
//                   style: ButtonStyle(
//                     shape: WidgetStateProperty.all(
//                       RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8.0),
//                       ),
//                     ),
//                     side: WidgetStateProperty.all(
//                       const BorderSide(
//                         color: Color(0xFFFFC000),
//                         width: 2.0,
//                       ),
//                     ),
//                   ),
//                   child: const Text('Stop', style: TextStyle(color: Color(0xFF000000))),
//                 ),
//               ),
//             ),
//           ],
//         ),
//             ),
         
        
        
//           ],
//         )