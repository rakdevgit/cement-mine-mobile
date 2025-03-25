import 'package:flutter/material.dart';
import 'package:oremetrics/screens/drawer_screen/custom_drawer.dart';
import 'package:oremetrics/screens/plant_unloading_supervisor_screen/start_shift_screen.dart';


class DashboardScreen extends StatelessWidget {
  
   final String selectedShift;
   final String formattedTime;
   
   
  const DashboardScreen({super.key, required this.selectedShift, required String machineStartTime, required this.formattedTime});
  
  
  


  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
       drawer: const Drawer(
        child: CustomDrawer(),
      ),
      body: SingleChildScrollView (
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //====================================================================== Top Section (Hello, Paul Kane + Last Sync)
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello,",
                            style: TextStyle(fontSize: 14, color: Color(0xaaa4a4a4)),
                          ),
                          Text(
                            "Paul Kane",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Last sync",
                                style: TextStyle(fontSize: 10, color: Color(0xaaa4a4a4)),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.sync, color: Color(0xaaFFC000)),
                                  Text(
                                    "01:12 PM",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
          
                  //========================================================================================================= Title
                  const Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: Text(
                      "Plant Unloading Dashboard",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w400),
                    ),
                  ),
          
                  //======================================================================== Main Content (Container with Image and Text)
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        //======================================================================================V Conteiner for Minerals
                        child: Container(
                          width: 158,
                          height: 120,
                          // padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey,width: 1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset('assets/images/Group 210.png'),
          
                               
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    
                                    Text(
                                      "Total Minerals",
                                      textAlign: TextAlign.start,
                                    ),
                                    
                                    Text(
                                      "Received",
                                      textAlign: TextAlign.start,
                                    ),
                                    
                                    SizedBox(height: 7),
                                    Text(
                                      '1000T',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFFF7CA40),
                                        fontSize: 26,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      //======================================================================================H Conteiner for Trips
                      Container(
                        width: 158,
                        height: 120,
                        // padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey,width: 1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset('assets/images/Group 308.png'),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Text on the first line
                                  Text( 
                                    "Total Trips",
                                    textAlign: TextAlign.start,
                                  ),
                                  // Text on the second line
                                  Text(
                                    "Received",
                                    textAlign: TextAlign.start,
                                  ),
                                  SizedBox(height: 2),
                                  Text( 
                                    '70',
                                    textAlign: TextAlign.start, style: TextStyle(fontSize: 26,fontWeight: FontWeight.w500),
                                  ),
                                  // SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Text('50',style: TextStyle(color: Color(0xFF43BF57),fontSize: 16,),),
                                      Text('/20',style: TextStyle(color: Color(0xFFE76100),fontSize: 16,),),
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  //======================================================================================V Conteiner for Materials
                  Container(
                     width: double.infinity,
                     height: 126,
                  // padding: const EdgeInsets.all(49),
                  decoration: BoxDecoration(
                    border: Border.all( color: Colors.grey,width: 1,),
                    borderRadius: BorderRadius.circular(8),
                    
                  
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     Image.asset('assets/images/Group 307.png'),
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                        const Text('  Grade wise Material Received', style: TextStyle(fontSize: 16)),
                         const SizedBox(height: 10),
                       Row(
                         children: [
                           const Column(
                              children: [
                                Text('400T ', style: TextStyle(fontSize: 22,color: Color(0xFFF7CA40),fontWeight: FontWeight.w500)),
                                Text('ROM 1',style: TextStyle(fontSize: 12,color: Color(0xFF606060),),),
                                Text('Stockpile 1',style: TextStyle(fontSize: 12,color: Color(0xFF606060),),),
                              ],
                              
                            ),
                             const SizedBox(width: 5), // Spacing
                             Container(width: 1, height: 60, color: const Color(0xFFB2B2B2)), // Vertical Line
                            const SizedBox(width: 5),
                            const Column(
                          children: [
                            Text('400T ', style: TextStyle(fontSize: 22,color: Color(0xFF8C5F00),fontWeight: FontWeight.w500)),
                            Text('ROM 2',style: TextStyle(fontSize: 12,color: Color(0xFF606060),),),
                            Text('Stockpile 2',style: TextStyle(fontSize: 12,color: Color(0xFF606060),),),
                          ],
                          
                        ),
                        const SizedBox(width: 5),
                        Container(width: 1, height: 60, color: const Color(0xFFB2B2B2)), 
                        const SizedBox(width: 10),
                        const Column(
                          children: [
                            Text('200T ', style: TextStyle(fontSize: 22,color: Color(0xFFF76140),fontWeight: FontWeight.w500)),
                            Text('ROM 3',style: TextStyle(fontSize: 12,color: Color(0xFF606060),),),
                            Text('Stockpile 3',style: TextStyle(fontSize: 12,color: Color(0xFF606060),),),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          
                          children: [
                            //SizedBox(width: 5),
                             Image.asset('assets/images/group.png')
                          ],
                        )
                         ],
                         
                       ),
                        
                       ],
                       
                       
                   ),
                 ],
               )
          
                  
                    
                  ),
                
                  ),
                 const SizedBox(height: 14),
                    //======================================================================================V Conteiner for Trips
                 Container(
                  width:double.infinity,
                     height: 120,
                     decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset('assets/images/Group 313.png'),
                        Column(
                          children: [
                            const Text('  Grade wise Trips Received', style: TextStyle(fontSize: 16)),
                            const SizedBox(height: 10),
                            Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                             children: [
                             const Column(
                             children: [
                             Text('00', style: TextStyle(color: Color(0xFFA6946B), fontSize: 22)),
                             Text('ROM 1', style: TextStyle(fontSize: 12, color: Color(0xFF606060))),
                             Text('Stockpile 1', style: TextStyle(fontSize: 12, color: Color(0xFF606060))),
                            ],
                          ),
          
                            // Vertical Line After First Column
                            const SizedBox(width: 20), // Spacing
                            Container(width: 1, height: 60, color: const Color(0xFFB2B2B2)), // Vertical Line
                            const SizedBox(width: 20), // Spacing
          
                            const Column(
                             children: [
                             Text('00', style: TextStyle(color: Color(0xFFC1A15B), fontSize: 22)),
                             Text('ROM 2', style: TextStyle(fontSize: 12, color: Color(0xFF606060))),
                             Text('Stockpile 2', style: TextStyle(fontSize: 12, color: Color(0xFF606060))),
                             ],
                           ),
          
              
                           const SizedBox(width: 20), 
                           Container(width: 1, height: 60, color: const Color(0xFFB2B2B2)), 
                           const SizedBox(width: 20), 
          
                            const Column(
                            children: [
                             Text('00', style: TextStyle(color: Color(0xFFC1A15B), fontSize: 22)),
                             Text('ROM 3', style: TextStyle(fontSize: 12, color: Color(0xFF606060))),
                             Text('Stockpile 3', style: TextStyle(fontSize: 12, color: Color(0xFF606060))),
                           ],
                         ),
                       ],
                     ),
                        
            
        
        
        
        
        
        
                            
                          ],
                        ),
                      ],
                    ),
                  ),
                 ),
                 const SizedBox(height: 10),
                
               
       Column(
      children: [
        // Using ExpansionTile for the expandable content
        Container(
          
          width: double.infinity,
          decoration: BoxDecoration(
            //color: Color(0xFFFFC000),
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ExpansionTile(
            // Title is just the selected shift
            title: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                selectedShift,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
            // When expanded, the children content will be shown
            children: [
              // Additional content when expanded
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('START SHIFT'),
                  ],
                ),
              ),
              const SizedBox(height: 3),
              Container(
                height: 0.5,
                width: double.infinity,
                color: Colors.grey,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset('assets/images/carbon_time.png'),
                  ),
                  Text(formattedTime, style: const TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 3),
              Container(
                height: 0.5,
                width: double.infinity,
                color: Colors.grey,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 35,
                  width: 200,
                  child: TextButton(
                    onPressed: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => const StartShiftPage()));
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      side: WidgetStateProperty.all(
                        const BorderSide(
                          color: Color(0xFFFFC000),
                          width: 2.0,
                        ),
                      ),
                    ),
                    child: const Text('Stop', style: TextStyle(color: Color(0xFF000000))),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
        
                    
                    
                    
          //====================================================================================================================Navigation                
                  
           
          ]  ),
                     
                
                
                       ),
           
              ),
            ),
      ),
      );
      

        
    
  }

  
  
  
  buildShiftOption(String s) {}
  
  void setState(Null Function() param0) {}
}

class $formattedTime {
}
//================================================================================================= Receive the shift from SecondScreen
class NewScreen extends StatelessWidget {
  final String selectedShift; 

  const NewScreen({Key? key, required this.selectedShift}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Selected Shift")),
      body: Center(
        child: Text(
          "Selected Shift: $selectedShift", // Display the correct shift
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
    
  }
}






