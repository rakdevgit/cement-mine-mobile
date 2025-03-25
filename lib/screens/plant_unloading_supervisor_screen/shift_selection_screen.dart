import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:oremetrics/screens/plant_unloading_supervisor_screen/dashboard_tab_screen.dart';


class FirstScreen extends StatefulWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _FirstScreenState createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  String? selectedShift; // Stores user-selected shift
  List<String> shifts = ["Shift 1", "Shift 2", "Shift 3"];
  
  
  @override
  Widget build(BuildContext context) {
    // Get current date and time
    String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    String formattedTime = DateFormat('hh:mm a').format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Start Shift", style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //============================================================================================ Instruction Text
            const Text(
              "Please enter the following details",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            //=========================================================================================== Shift Selection Dropdown
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedShift,
                  icon: const Icon(Icons.expand_more),
                  isExpanded: true,
                  hint: const Text("Select Shift"),
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedShift = newValue; //======================================================== Update shift selection
                    });
                  },
                  items: shifts.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),

            //================================================================================================== Machine Start Time Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Machine start time:",
                        style: TextStyle(fontSize: 15, color: Colors.grey),
                      
                      ),
                     const SizedBox(width:20),
                      Text(
                        "$formattedTime,$formattedDate ", // Shows both date and time
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                
                ],
              ),
            ),

            const Spacer(),

            //========================================================================================== Continue Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  if (selectedShift != null) {
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TabsScreen( selectedShift: selectedShift!,
      machineStartTime: '',
      formattedTime: formattedTime,)
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please select a shift first')),
                    );
                  }
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
