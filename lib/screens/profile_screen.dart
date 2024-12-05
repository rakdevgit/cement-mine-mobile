import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:oremetrics/Provider/get_user_profile_provider.dart';
import 'package:oremetrics/models/get_user_profile_model.dart';
import 'package:resize/resize.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Provider/api_provider.dart';
import '../SharedPreference/shared_preference.dart';
import '../const/appPrint.dart';
import '../const/constant.dart';
import '../const/notify.dart';
import 'login_screen.dart';

class ProfilePage extends ConsumerStatefulWidget {
  final bool? isLogedIn;
  const ProfilePage({super.key, this.isLogedIn});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  GetUserProfile? userProfile;
  String? loginId;
  String? shiftSupervisorId;

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    await _loadLoginId();
  }

  Future<String?> supervisorId() async {
    return await AppSharedPrefrence().getSupervisorId();
  }

  Future<void> _loadLoginId() async {
    final value = await AppSharedPrefrence.appSharedPrefrence.getUserLoginId();
    setState(() {
      loginId = value;
      print("tyyyyyyyyyyyyyyyyyy $loginId");
    });
    print("value $value");
  }

  void handleLogout() async {
    print('okayokay');
    final api = ref.read(apiProvider);
    shiftSupervisorId = await supervisorId();
    var response = await api.logOutShift(supervisorId: shiftSupervisorId ?? '');
    appPrint("response $response");
    if (response == null || response.isEmpty) {
      appPrint(response);
    } else {
      SharedPreferences.getInstance().then((prefs) {
        prefs.remove('loginData');
        prefs.remove('materialExtractionShiftId');
        prefs.remove('stockpileShifId');
        prefs.remove('weighbridgeShiftId');
        prefs.remove('supervisorId');
        prefs.remove('latLong');
        prefs.remove('materialExtractionRole');
        prefs.remove('weighbridgeRole');
        prefs.remove('stockpileRole');
        prefs.remove('supervisorName');
        prefs.remove('startTimmer');
      });

      notify(
        context: context,
        text: 'Supervisor Logout Successfully',
        color: primaryColor,
      );

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final getProfileData = ref.watch(getUserProfileProvider(loginId));

    getProfileData.when(
      data: (userProfileDetails) {
        userProfile = userProfileDetails;
        print("userProfile============== $userProfile");
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () {
        // SystemNavigator.pop();
        Navigator.pop(context); // Navigate back to the previous screen
        return Future.value(true);
      },
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Stack(
              alignment: AlignmentDirectional.topEnd,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: AlignmentDirectional.bottomCenter,
                      children: [
                        Container(
                          width: 360.w,
                          height: 190.h,
                          padding: EdgeInsets.only(bottom: 40.h),
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                            child: Image.asset(
                              'assets/images/profilebackground.png',
                              fit: BoxFit.cover,
                              alignment: Alignment.bottomLeft,
                            ),
                          ),
                        ),
                        Container(
                          height: 100,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            shape: BoxShape.circle,
                            image: const DecorationImage(
                                image: AssetImage('assets/images/dp.jpg')),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      userProfile?.data?.fullname ?? "",
                      style: const TextStyle(
                        color: Color(0xFF1E1E1E),
                        fontSize: 20,
                        fontFamily: 'Open Sans',
                        fontWeight: FontWeight.w500,
                        height: 0,
                      ),
                    ),

                    const SizedBox(
                      height: 7,
                    ),

                    Text(
                      userProfile?.data?.role?.name ?? "",
                      style: const TextStyle(
                        color: Color(0xFF898989),
                        fontSize: 13,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 0,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 210.h,
                              width: 330.w,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromARGB(
                                        255, 235, 235, 235)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 45.h,
                                    width: 306.w,
                                    margin: const EdgeInsets.only(top: 25),
                                    decoration: const BoxDecoration(
                                      color: Color.fromARGB(255, 246, 246, 246),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                    ),
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        left: 20,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.email_outlined,
                                              color: Colors.yellow),
                                          const SizedBox(width: 10),
                                          Text(userProfile?.data?.email ?? "",
                                              style: const TextStyle(
                                                color: Color(0xFF5C5C5C),
                                                fontSize: 14,
                                                fontFamily: 'Open Sans',
                                                fontWeight: FontWeight.w400,
                                                height: 0,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 45.h,
                                    width: 306.w,
                                    margin: const EdgeInsets.only(top: 15),
                                    decoration: const BoxDecoration(
                                      color: Color.fromARGB(255, 246, 246, 246),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                    ),
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        left: 20,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.local_phone_outlined,
                                              color: Colors.yellow),
                                          const SizedBox(width: 10),
                                          Text(userProfile?.data?.phone ?? "",
                                              style: const TextStyle(
                                                color: Color(0xFF5C5C5C),
                                                fontSize: 14,
                                                fontFamily: 'Open Sans',
                                                fontWeight: FontWeight.w400,
                                                height: 0,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 45.h,
                                    width: 306.w,
                                    margin: const EdgeInsets.only(top: 15),
                                    decoration: const BoxDecoration(
                                      color: Color.fromARGB(255, 246, 246, 246),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                    ),
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                        left: 20,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.location_on_outlined,
                                              color: Colors.yellow),
                                          const SizedBox(width: 10),
                                          Text(userProfile?.data?.address ?? "",
                                              style: const TextStyle(
                                                color: Color(0xFF5C5C5C),
                                                fontSize: 14,
                                                fontFamily: 'Open Sans',
                                                fontWeight: FontWeight.w400,
                                                height: 0,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],
                        ),
                      ),
                    ),

                    // Container(
                    //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                    //   child: Column(
                    //     children: [
                    //       const TextFieldWidget(hint: 'Mine ID', text: '665321'),
                    //       const SizedBox(
                    //         height: 20,
                    //       ),
                    //       TextFieldWidget(
                    //           icon: Icon(
                    //             Icons.mail_outline,
                    //             color: primaryColor,
                    //           ),
                    //           hint: 'Email',
                    //           text: 'Rahulp@gmail.com'),
                    //       const SizedBox(
                    //         height: 20,
                    //       ),
                    //       TextFieldWidget(
                    //           icon: Icon(
                    //             Icons.call_outlined,
                    //             color: primaryColor,
                    //           ),
                    //           text: '9234567890'),
                    //       const SizedBox(
                    //         height: 20,
                    //       ),
                    //       TextFieldWidget(
                    //           icon: Icon(
                    //             Icons.location_on_outlined,
                    //             color: primaryColor,
                    //           ),
                    //           hint: 'Email',
                    //           text: '251, London Street, Nagpur, 440033'),
                    //       const SizedBox(height: 30),

                    AspectRatio(
                      aspectRatio: 1.5,
                      child: Image.asset(
                        'assets/images/map.jpg',
                        fit: BoxFit.fill,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    const Text(
                      "Mine Fencing Diagram",
                      style: TextStyle(
                        color: Color(0xFF898989),
                        fontSize: 12,
                        fontFamily: 'Lato',
                        fontWeight: FontWeight.w400,
                        height: 0,
                      ),
                    ),
                    const SizedBox(height: 30),

                    widget.isLogedIn == null
                        ? Column(
                            children: [
                              // const SizedBox(height: 30),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF4D3),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "Not able to log out, shift is ongoing",
                                  style: TextStyle(
                                    color: Color(0xFF303030),
                                    fontSize: 12,
                                    fontFamily: 'Lato',
                                    fontWeight: FontWeight.w400,
                                    height: 0,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Container(),
                    const SizedBox(height: 20),

                    Center(
                      child: widget.isLogedIn == true
                          ? GestureDetector(
                              onTap: () async {
                                handleLogout();
                              },
                              child: Container(
                                height: 45.h,
                                width: 320.w,
                                decoration: BoxDecoration(
                                  color: Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Container(
                                  margin: const EdgeInsets.only(left: 20),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.logout,
                                        color: Color.fromARGB(255, 242, 0, 0),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        'Log out',
                                        style: TextStyle(
                                          color: Color.fromARGB(255, 242, 0, 0),
                                          fontSize: 16,
                                          fontFamily: 'Lato',
                                          fontWeight: FontWeight.w500,
                                          height: 0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          : Container(
                              height: 45.h,
                              width: 320.w,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Container(
                                margin: const EdgeInsets.only(left: 20),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.logout,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Log out',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                        fontFamily: 'Lato',
                                        fontWeight: FontWeight.w500,
                                        height: 0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                    ),
                    const SizedBox(height: 20),
                    //     ],
                    //   ),
                    // )
                  ],
                ),

                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: IconButton(
                //       onPressed: () async {
                //         SharedPreferences.getInstance().then((prefs) {
                //           prefs.remove('loginData');
                //         });
                //         Navigator.pushReplacement(
                //             context,
                //             MaterialPageRoute(
                //                 builder: (context) => const LoginScreen()));
                //       },
                //       icon: Icon(
                //         Icons.logout,
                //         color: primaryColor,
                //         size: 30,
                //       )),
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
