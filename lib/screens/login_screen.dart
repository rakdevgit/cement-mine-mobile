// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:oremetrics/api/api.dart';
import 'package:oremetrics/const/constant.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:resize/resize.dart';

import '../SharedPreference/shared_preference.dart';
import '../const/notify.dart';
import 'package:geolocator/geolocator.dart';

import '../const/resizing.dart';
import 'ShiftScreens/shift_dashboard_screen.dart';
import 'Stockpile Supervisor Screen/stockpile_shift_dashboard_screen.dart';
import 'Weighbridge Supervisor Screen/weighbridge_shift_dashboard_screen.dart';
import 'tab_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController empId = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool obsecureText = true;
  FocusNode passwordFocusNode = FocusNode();
  bool isLoading = false;
  Position? position;
  String myLocation = '';
  String myAddress = '';

  @override
  void initState() {
    init();
    super.initState();
  }

  @override
  dispose() {
    empId.dispose();
    password.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  init() async {
    await _requestLocationPermission();
    await _requestStoragePermission();
    // await _determinePosition();
  }

  // init() async {
  //   await _requestLocationPermission();
  //   await _requestStoragePermission();

  //   // Automatically start fetching the location once permission is grant
  // }

  Future<void> _requestLocationPermission() async {
    var status = await Permission.location.status;
    if (!status.isGranted) {
      await Permission.location.request();
    }
  }

  Future<void> _requestStoragePermission() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<void> getAddress(Position position) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      print('placemarks $placemarks');
      Placemark place = placemarks[0];
      myAddress =
          '${place.name}, ${place.street}, ${place.country} ${place.administrativeArea} ${place.locality} ${place.street}';
      setState(() {});
    } catch (e) {
      print('Error getting address: $e');
    }
  }

  login() async {
    setState(() {
      isLoading = true;
    });
    var api = ApiService();
    var response =
        await api.doLogin(empId: empId.text, password: password.text);

    setState(() {
      isLoading = false;
    });

    if (response == null) {
      notify(
          text: 'Invalid Credentials',
          color: const Color.fromARGB(255, 124, 8, 0),
          context: context);
      return;
    } else if (response.message ==
        "Supervisor is already logged in. Please log out before logging in again.") {
      notify(
          text:
              "Supervisor is already logged in. Please log out before logging in again.",
          color: const Color.fromARGB(255, 124, 8, 0),
          context: context);
      return;
    } else {
      // print("response $response");

      // setState(() {
      //   isLoading = false;
      // });

      // Map<String, dynamic> loginData = response.toJson();
      // await AppSharedPrefrence.appSharedPrefrence.setToken(response.token);
      // await AppSharedPrefrence.appSharedPrefrence
      //     .setSupervisorId(response.supervisorId);
      // AppSharedPrefrence.appSharedPrefrence.setUserLoginId(response.id ?? '');
      // await AppSharedPrefrence.appSharedPrefrence
      //     .setLoginData(jsonEncode(loginData));

      // await AppSharedPrefrence.appSharedPrefrence
      //     .setSupervisorName(response.name);

      print("response $response");
      setState(() {
        isLoading = false;
      });
      Map<String, dynamic> loginData = response.toJson();
      await AppSharedPrefrence.appSharedPrefrence.setToken(response.token);
      await AppSharedPrefrence.appSharedPrefrence
          .setSupervisorId(response.supervisorId);
      AppSharedPrefrence.appSharedPrefrence.setUserLoginId(response.id ?? '');
      await AppSharedPrefrence.appSharedPrefrence
          .setLoginData(jsonEncode(loginData));

      await AppSharedPrefrence.appSharedPrefrence
          .setSupervisorName(response.name);

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const ShiftDashboard()));

      // if (response.role == 'Material Extraction Supervisor') {
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setSupervisorId(response.supervisorId);
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setRole('Material Extraction Supervisor');

      //   // AppSharedPrefrence.appSharedPrefrence
      //   //     .settMaterialExtractionRole('Material Extraction Supervisor');
      //   Navigator.pushReplacement(context,
      //       MaterialPageRoute(builder: (context) => const ShiftDashboard()));
      // } else if (response.role == 'Weighbridge Supervisor') {
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setSupervisorId(response.supervisorId);
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setRole('Weighbridge Supervisor');

      //   // AppSharedPrefrence.appSharedPrefrence
      //   //     .setWeighbridgeRole('Weighbridge Supervisor');
      //   Navigator.pushReplacement(
      //       context,
      //       MaterialPageRoute(
      //           builder: (context) => const WeighbridgeShiftDashboard()));
      // } else if (response.role == 'Stockpile Supervisor') {
      //   AppSharedPrefrence.appSharedPrefrence
      //       .setStockpileRole('Stockpile Supervisor');
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setRole('Stockpile Supervisor');
      //   await AppSharedPrefrence.appSharedPrefrence
      //       .setSupervisorId(response.supervisorId);
      //   Navigator.pushReplacement(
      //       context,
      //       MaterialPageRoute(
      //           builder: (context) => const StockpileShiftDashboard()));
      // } else {
      //   notify(
      //       text: 'Invalid Credentials',
      //       color: const Color.fromARGB(255, 124, 8, 0),
      //       context: context);
      // }
    }
  }

  bool notvalid() {
    if (empId.text.trim().isEmpty || password.text.trim().isEmpty) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
    return Screen(
        isLoading: isLoading,
        safeArea: false,
        padding: EdgeInsets.only(top: 100.h),
        image: DecorationImage(
            image: const AssetImage('assets/images/login_bg.jpg'),
            alignment: Alignment.center,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.5), BlendMode.hardLight)),
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image.asset(
              //   'assets/images/logi.jpg',
              //   width: 100.w,
              //   height: 100.h,
              // ),
              Text(
                'DIGITAL MINE',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    height: 0,
                    fontFamily: 'Lato'),
              ),
            ],
          ),
          SizedBox(
            height: 320.0.h(),
          ),
          // const Spacer(),
          const Center(
            child: Text(
              'Login',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          TextField(
            controller: empId,
            onChanged: (value) {
              setState(() {});
            },
            inputFormatters: [
              FilteringTextInputFormatter.deny(RegExp(r'\s')),
            ],
            onSubmitted: (text) {
              FocusScope.of(context).requestFocus(passwordFocusNode);
            },
            decoration: InputDecoration(
              filled: true,
              isDense: true,
              prefixIcon:
                  const Icon(Icons.person, color: Color(0xFF666666), size: 25),
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              hintText: 'Employee ID',
              hintStyle: const TextStyle(
                color: Color(0xFF666666),
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 0,
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          TextField(
            controller: password,
            focusNode: passwordFocusNode,
            onChanged: (value) {
              setState(() {});
            },
            inputFormatters: [
              FilteringTextInputFormatter.deny(RegExp(r'\s')),
            ],
            obscureText: obsecureText,
            decoration: InputDecoration(
              filled: true,
              isDense: true,
              prefixIcon:
                  const Icon(Icons.lock, color: Color(0xFF666666), size: 25),
              suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      obsecureText = !obsecureText;
                    });
                  },
                  icon: obsecureText
                      ? const Icon(Icons.visibility_off_outlined,
                          color: Color(0xFF666666), size: 25)
                      : const Icon(Icons.visibility_outlined,
                          color: Color(0xFF666666), size: 25)),
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              hintText: 'Password',
              hintStyle: const TextStyle(
                color: Color(0xFF666666),
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 0,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                null;
              },
              child: const Text(
                'Forgot Password?',
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 22.h,
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              disabledBackgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: notvalid() ? null : login,
            // onPressed: () async {
            //   Position position = await _determinePosition();
            //   print('position lat $position.latitude');
            //   print('position long $position.longitude');
            //   myLocation =
            //       'lat ${position.latitude}, Long: ${position.longitude}';
            //   getAddress(position);
            //   setState(() {});
            // },
            child: const Text(
              'Login',
              style: TextStyle(
                color: Color(0xFF1E1E1E),
                fontSize: 18,
                fontFamily: 'Lato',
                fontWeight: FontWeight.w500,
                height: 0,
              ),
            ),
          ),
          SizedBox(
            height: 30.h,
          ),
        ]);
  }
}
