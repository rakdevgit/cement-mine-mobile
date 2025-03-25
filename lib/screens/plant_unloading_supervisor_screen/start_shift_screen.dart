import 'dart:async';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:oremetrics/screens/plant_unloading_supervisor_screen/shift_selection_screen.dart';

class StartShiftPage extends StatefulWidget {
  const StartShiftPage({super.key});

  @override
  _StartShiftPageState createState() => _StartShiftPageState();
}
//================================================================================================================Timer
class _StartShiftPageState extends State<StartShiftPage> {
  String _currentTime = "";

  @override
  void initState() {
    super.initState();
    _updateTime();
    Timer.periodic(const Duration(seconds: 1), (Timer t) => _updateTime());
  }

  void _updateTime() {
    final now = DateTime.now();
    setState(() {
      _currentTime = DateFormat('hh:mm: a').format(now); // Update live time
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //========================================================================= Top Section (Hello, Paul Kane + Last Sync)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello,",
                        style: TextStyle(fontSize: 14, color: Color(0xAAA4A4A4)),
                      ),
                      Text(
                        "Paul Kane",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        "Last sync",
                        style: TextStyle(fontSize: 10, color: Color(0xAAA4A4A4)),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.sync, color: Color(0xAAFFC000)),
                          const SizedBox(width: 5),
                          Text(
                            _currentTime, // Live updating time
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
//========================================================================================================Center Image
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(child: Image.asset('assets/images/Group 258.png')),
                    const Text("Please press 'Start Shift' button ", style: TextStyle(fontSize: 14)),
                    const Text('to start new shift', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
//========================================================================================================= Strat Shift Button    
              Center(
                child: SizedBox(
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
                     Navigator.push(context, MaterialPageRoute(builder: (context) => const FirstScreen()));
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Start Shift",
                          style: TextStyle(fontSize: 18, color: Colors.black),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.play_arrow, color: Colors.black),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}



