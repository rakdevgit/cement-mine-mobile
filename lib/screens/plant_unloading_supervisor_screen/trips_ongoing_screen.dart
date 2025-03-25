import 'package:flutter/material.dart';

class OngoingScreen extends StatefulWidget {
  const OngoingScreen({super.key});

  @override
  _OngoingScreenState createState() => _OngoingScreenState();
}

class _OngoingScreenState extends State<OngoingScreen> {
  int _selectedIndex = 0; // 0: Incoming, 1: Completed
  
  Widget _incomingUI() {
    return 
      
       SizedBox(
        height: 250,
        
         child: Container(
                   
                    width: 350,
                    
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFEBEBEB), width: 2), // Border with color and width
                      borderRadius: BorderRadius.circular(8), // Optional rounded corners
                    ),
                   
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          
                          //crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            
                            // Row(
                            //   children: [
                            //     const Text(
                            //       "ZXX-AS21",
                            //       style: TextStyle(color: Colors.black , fontSize: 16),
                            //     ),
                            //     const SizedBox(width: 120,),
                            //     SizedBox(
                            //       height: 20,
                            //       child: ElevatedButton(
                            //         style: ElevatedButton.styleFrom(
                            //           backgroundColor:const Color(0xFFF49025),
                                      
                            //         ),
                                    
                            //                             onPressed: () {
                            //                               null;
                            //                             },
                            //                             child: const Text("In Progres"),
                            //                           ),
                                                    
                            //     ),
                            //     const SizedBox(height: 48,)
                            //  ],
                            // ),
                        //     const SizedBox(width: 100,),
                        //      Container(
                        //      height: 0.5, 
                        //      width: double.infinity, 
                        //      color: Colors.grey, 
                        //     ),
                        //      Row(
                        //   children: [
                        //     Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: Image.asset('assets/images/tabler_location.png',),
                              
                        //     ),
                        //     const Text('Source'),
                        //     const SizedBox(width: 125,),
                        //     Image.asset('assets/images/carbon_location.png'),
                        //     const SizedBox(width: 8,),
                        //     const Text('Destination'),
                        //   ],
                        // ),
                        // Column(
                        //   children: [
                        //     Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: Row(
                        //         children: [
                        //           Image.asset('assets/images/material-symbols_weight-outline.png'),
                        //           const SizedBox(width: 8),
                        //           const Text('5OT'),
                        //         ],
                        //       ), 
                        //     ),
                        //      Row(
                        //        children: [
                        //          Padding(
                        //            padding: const EdgeInsets.all(8.0),
                        //            child: Image.asset('assets/images/bi_person.png'),
                        //          ),
                        //          const Text('R V Malu', style: TextStyle(color: Color(0xFFA4A4A4)),)
                        //        ],
                        //      ),
                        //      Row(
                        //        children: [
                        //          Padding(
                        //            padding: const EdgeInsets.all(8.0),
                        //            child: Image.asset('assets/images/carbon_time.png'),
                        //          ),
                        //          const Text('12:00PM',style: TextStyle(color: Color(0xFFA4A4A4))),
                        //        ],
                        //      ),
                        //      SizedBox(
                        //       width: 400,
                        //        child: ElevatedButton(
                        //         onPressed:(){
                        //           null;
                        //         },
                        //         style: ElevatedButton.styleFrom(
                        //           backgroundColor: const Color(0xFFFFE597),
                        //           shape: RoundedRectangleBorder(
                        //           borderRadius: BorderRadius.circular(10)
                        //         ),
                        //         ),
                               
                        //          child: const Text('Stop')
                        //          ),
                        //      )
                        //   ],
                        // ),
                        const SizedBox(height: 50,),
         
                        
                        Container(
                  height: 50,
                  width: 328,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFEBEBEB), width: 2), // Border with color and width
                    borderRadius: BorderRadius.circular(8), // Optional rounded corners
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Text('ZXX_AS23',style: TextStyle(fontSize: 16),),
                        const SizedBox(width: 110,),
                        SizedBox(
                          height: 20,
                          child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                                    backgroundColor:const Color(0xFFF49025),
                          ),
                          onPressed: (){
                            null;
                          }, child: const Text('In Progress')),
                          )
                        
                      ],
                    ),
                  ),
                  ),
          const SizedBox(height: 20,),

                     Container(
                height: 50,
                width: 328,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFEBEBEB), width: 2), // Border with color and width
                  borderRadius: BorderRadius.circular(8), // Optional rounded corners
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Text('ZXX_AS24',style: TextStyle(fontSize: 16),),
                      const SizedBox(width: 110,),
                      SizedBox(
                        height: 20,
                        child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                                  backgroundColor:const Color(0xFFF49025),
                        ),
                        onPressed: (){
                          null;
                        }, child: const Text('In Progress')),
                        )
                      
                    ],
                  ),
                ),
                ),

                
                 const SizedBox(height: 20,),
                 //=========================================================================================Inprogres Conteiner 50
                Container(
                height: 50,
                width: 328,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFEBEBEB), width: 2), // Border with color and width
                  borderRadius: BorderRadius.circular(8), // Optional rounded corners
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Text('ZXX_AS25',style: TextStyle(fontSize: 16),),
                      const SizedBox(width: 110,),
                      SizedBox(
                        height: 20,
                        child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                                  backgroundColor:const Color(0xFFF49025),
                        ),
                        onPressed: (){
                          null;
                        }, child: const Text('In Progress')),
                        )
                      
                    ],
                  ),
                ),
                ),


                          ],
                          
                        ),
                        
                      ),   
                             
               ),
       );
      
    
  }

  Widget _completedUI() {
    return Center(
      child: Container(
        child:  Column(
            crossAxisAlignment: CrossAxisAlignment.center,
           // mainAxisAlignment: MainAxisAlignment.center,

            children: [
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row( 
                     
                      // children: [
                      //   const SizedBox(width: 15,),
                      // const Text(
                      //               "ZXX-AS21",
                      //               style: TextStyle(color: Colors.black , fontSize: 16),
                      //             ),
                      //              const SizedBox(width: 116,),
                      //             SizedBox(
                      //               height: 20,
                      //               child: ElevatedButton(
                      //                 style: ElevatedButton.styleFrom(
                      //                   backgroundColor:const Color(0xFF43BF57),
                                        
                      //                 ),
                                      
                      //                                     onPressed: () {
                      //                                       null;
                      //                                     },
                      //                                     child: const Text("Complated"),
                      //                                   ),
                                                      
                      //             ),
                      //             const SizedBox(height: 48,)
                      //          ],
                              ),
                  ),
                ),
              ),
                        const SizedBox(width: 120,),
                        //  Container(
                          
                        //  height: 0.5, 
                        //  width: double.infinity, 
                        //  color: Colors.grey, 
                        // ),
                         const Padding(
                           padding: EdgeInsets.all(8.0),
                           child: 
                           Row(
                           
                            //                      children: [
                            //                       const SizedBox(width: 15,),
                            //                        Padding(
                            // padding: const EdgeInsets.all(8.0),
                            // child: Image.asset('assets/images/tabler_location.png',),
                            
                            //                        ),
                            //                        const Text('Source'),
                            //                        const SizedBox(width: 125,),
                            //                        Image.asset('assets/images/carbon_location.png'),
                            //                        const SizedBox(width: 8,),
                            //                        const Text('Destination'),
                            //                      ],
                                               ),
                         ),
                    Column(
                      children: [
                        
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(8.0),
                        //     child:
                        //      Row(
                        //       mainAxisAlignment: MainAxisAlignment.start,
                        //       children: [
                        //         const SizedBox(width: 15,),
                        //         Image.asset('assets/images/material-symbols_weight-outline.png'),
                        //         const SizedBox(width: 8),
                        //         const Text('5OT'),
                        //       ],
                        //     ),
                        //   ), 
                        // ),
                        //  Padding(
                        //    padding: const EdgeInsets.all(8.0),
                        //    child: Row(
                        //      children: [
                        //       const SizedBox(width: 15,),
                        //        Padding(
                        //          padding: const EdgeInsets.all(8.0),
                        //          child: Image.asset('assets/images/bi_person.png'),
                        //        ),
                        //        const Text('R V Malu', style: TextStyle(color: Color(0xFFA4A4A4)),)
                        //      ],
                        //    ),
                        //  ),
                        //  Padding(
                        //    padding: const EdgeInsets.all(8.0),
                        //    child: Row(
                        //      children: [
                        //       const SizedBox(width: 15,),
                        //        Padding(
                        //          padding: const EdgeInsets.all(8.0),
                        //          child: Image.asset('assets/images/carbon_time.png'),
                        //        ),
                        //        const Text('12:00PM',style: TextStyle(color: Color(0xFFA4A4A4))),
                        //        const SizedBox(width: 130,),
                        //         Image.asset('assets/images/carbon_time.png'),
                        //        const Text('01:00PM',style: TextStyle(color: Color(0xFFA4A4A4))),
                        //      ],
                        //    ),
                        //  ),
                        







                         Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Container(
                            height: 50,
                                           width: 328,
                                           decoration: BoxDecoration(
                                             border: Border.all(color: const Color(0xFFEBEBEB), width: 2), // Border with color and width
                                             borderRadius: BorderRadius.circular(8), // Optional rounded corners
                                           ),
                                           child: Padding(
                                             padding: const EdgeInsets.all(8.0),
                                             child: Row(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               crossAxisAlignment: CrossAxisAlignment.center,
                                               children: [
                                                 const Text('ZXX_AS21',style: TextStyle(fontSize: 16),),
                                                 const SizedBox(width: 110,),
                                                 SizedBox(
                                                   height: 20,
                                                   child: ElevatedButton(
                                                   style: ElevatedButton.styleFrom(
                                    backgroundColor:const Color(0xFF43BF57),
                                                   ),
                                                   onPressed: (){
                            null;
                                                   }, child: const Text('Complated')),
                                                   )
                                                 
                                               ],
                                             ),
                                           ),
                           ),
                         ),
                         const SizedBox(height: 10,),
                      Container(
                         height: 50,
                width: 328,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFEBEBEB), width: 2), // Border with color and width
                  borderRadius: BorderRadius.circular(8), // Optional rounded corners
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      const Text('ZXX_AS20',style: TextStyle(fontSize: 16),),
                      const SizedBox(width: 110,),
                      SizedBox(
                        height: 20,
                        child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                                  backgroundColor:const Color(0xFF43BF57),
                        ),
                        onPressed: (){
                          null;
                        }, child: const Text('Complated')),
                        )
                      
                    ],
                  ),
                ),
                      )


                      ],
                    )
                
                      ]
                    ),
                  ),
              
             // const SizedBox(height: 10,),

    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Ongoing Screen'),
      ),
      body: Column(
        children: [
          // Buttons at the top of the screen
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedIndex = 0; // Select Incoming screen
                    });
                  },
                  child: const Text('Incoming'),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedIndex = 1; // Select Completed screen
                    });
                  },
                  child: const Text('Completed'),
                ),
              ),
            ],
          ),

          // UI that changes below the buttons
          Expanded(
            child: _selectedIndex == 0 ? _incomingUI() : _completedUI(),
          ),
        ],
      ),
    );
  }
}

