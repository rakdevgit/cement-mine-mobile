// import 'dart:convert';

// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:oremetrics/const/socket.dart';
// import 'package:oremetrics/screens/login_screen.dart';
// import 'package:oremetrics/screens/tab_screen.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:resize/resize.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'SharedPreference/shared_preference.dart';
// import 'const/constant.dart';
// import 'notifications/notifications_services.dart';
// import 'screens/ShiftScreens/shift_dashboard_screen.dart';
// import 'screens/ShiftScreens/shift_from.dart';
// import 'screens/Stockpile Supervisor Screen/stockpile_shift_dashboard_screen.dart';
// import 'screens/Stockpile Supervisor Screen/stockpile_shift_from.dart';
// import 'screens/Stockpile Supervisor Screen/stockpile_tab_screens.dart';
// import 'screens/Weighbridge Supervisor Screen/weighbridge_shift_dashboard_screen.dart';
// import 'screens/Weighbridge Supervisor Screen/weighbridge_shift_from.dart';
// import 'screens/Weighbridge Supervisor Screen/weighbridge_tab_screen.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;

// Future<String?> getRole() async {
//   return await AppSharedPrefrence().getRole();
// }

// Future<String?> getMaterialExtractionShiftId() async {
//   return await AppSharedPrefrence().getMaterialExtractionRole();
// }

// Future<String?> getMaterialExtractionShift() async {
//   return await AppSharedPrefrence().getMaterialExtractionShiftId();
// }

// Future<String?> getWeighbridgeStartShiftId() async {
//   return await AppSharedPrefrence().getWeighbridgeRole();
// }

// Future<String?> getWeighbridgeStartShift() async {
//   return await AppSharedPrefrence().getWeighbridgeStartShiftId();
// }

// Future<String?> getStockpileStartShiftId() async {
//   return await AppSharedPrefrence().getStockpileRole();
// }

// Future<String?> getStockpileStartShift() async {
//   return await AppSharedPrefrence().getStockpileStartShiftId();
// }

// Future<String?> getStockpileId() async {
//   return await AppSharedPrefrence().getStockpileStartShiftId();
// }

// Future<String?> getWeighbridgeId() async {
//   return await AppSharedPrefrence().getWeighbridgeStartShiftId();
// }

// Future<String?> getLatLongId() async {
//   return await AppSharedPrefrence().getLatLong();
// }

// GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// final theme = ThemeData(
//   useMaterial3: true,
//   colorScheme: ColorScheme.fromSeed(
//     brightness: Brightness.light,
//     seedColor: primaryColor,
//     primary: primaryColor,
//   ),
//   textTheme: GoogleFonts.latoTextTheme(),
// );

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();

//   print("_firebaseMessagingBackgroundHandler: $message");
// }

// FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   NotificationService().initNotification();
//   tz.initializeTimeZones();
//   tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));

//   const AndroidInitializationSettings initializationSettingsAndroid =
//       AndroidInitializationSettings('@mipmap/ic_launcher');
//   const InitializationSettings initializationSettings = InitializationSettings(
//     android: initializationSettingsAndroid,
//   );

//   await flutterLocalNotificationsPlugin.initialize(initializationSettings);

//   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//     NotificationService().showNotification(
//       title: message.notification!.title,
//       body: message.notification!.body,
//     );

//   });

//   FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
//     print("onMessageOpenedApp: $message");
//     Navigator.pushNamed(navigatorKey.currentState!.context, '/',
//         arguments: {"message", 'sagar'});
//   });

//   //if Application is Terminated it will work
//   FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
//     if (message != null) {
//       Navigator.pushNamed(navigatorKey.currentState!.context, '/',
//           arguments: {"message", json.encode(message.data)});
//     }
//   });

//   AwesomeNotifications().initialize(
//     'resource://drawable/notification_icon',
//     [
//       NotificationChannel(
//         channelKey: 'scheduled_channel',
//         channelName: 'Scheduled Notifications',
//         defaultColor: Colors.amber,
//         locked: true,
//         importance: NotificationImportance.High,
//         playSound: true,
//         channelShowBadge: true,
//         channelDescription: 'Scheduled Notification Channel',
//       ),
//     ],
//   );

//   runApp(
//     Resize(
//       size: const Size(360, 800),
//       builder: () => const ProviderScope(child: MyApp()),
//     ),
//   );
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   Widget app = const LoginScreen();
//   final SocketService _socketService = SocketService();
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

//   @override
//   void initState() {
//     super.initState();
//     init();
//     getToken();
//     _initializeFCM();
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print('Received message in foreground: ${message.notification?.body}');
//     });
//     Future<void> firebaseMessagingBackgroundHandler(
//         RemoteMessage message) async {
//       await Firebase.initializeApp();
//       print('Handling background message: ${message.messageId}');
//     }

//     FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

//     _socketService.initializeSocket();
//     _socketService.onEvent('message', (data) {
//       print('Received message: $data');
//     });
//     sendMessage();
//   }

//   void getToken() async {
//     String? token = await FirebaseMessaging.instance.getToken();
//     print("FCM Token: $token");
//   }

//   @override
//   void dispose() {
//     _socketService.dispose();
//     super.dispose();
//   }

//   void sendMessage() {
//     _socketService.emitEvent('message', 'Hello from Flutter!');
//   }

//   void _initializeFCM() {
//     // // Request permission for iOS
//     // _firebaseMessaging.requestPermission();

//     // Get the token for this device
//     _firebaseMessaging.getToken().then((String? token) {
//       assert(token != null);
//       print("FCM Token: $token");
//     });

//     // Handle foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print('Received a message while in the foreground!');
//       print('Message data: ${message.data}');

//       if (message.notification != null) {
//         print('Message also contained a notification: ${message.notification}');
//       }
//     });

//     // Handle background messages
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   }

//   static Future<void> _firebaseMessagingBackgroundHandler(
//       RemoteMessage message) async {
//     await Firebase.initializeApp();
//     print('Handling a background message: ${message.messageId}');
//   }

//   // init() async {
//   //   var prefs = await SharedPreferences.getInstance();
//   //   var loginData = prefs.getString('loginData');
//   //   // if (loginData != null) {
//   //   //   String shiftId = await getMaterialExtractionShiftId();
//   //   //   setState(() {
//   //   //     if (shiftId.isNotEmpty) {
//   //   //       app = const TabsScreen();
//   //   //     } else {
//   //   //       app = const ShiftDashboard();
//   //   //     }
//   //   //   });
//   //   // }

//   //   if (loginData != null) {
//   //     String? shiftId = await getMaterialExtractionShiftId();
//   //     String? latLong = await getLatLongId();
//   //     String? weighbridgeShiftId = await getWeighbridgeStartShiftId();
//   //     String? stockpileShiftId = await getStockpileStartShiftId();
//   //     print('latLong $latLong');
//   //     print('shiftId $shiftId');

//   //     setState(() {
//   //       // if (shiftId == 'Material Extraction Supervisor' && latLong == '') {
//   //       //   app = const ShiftFrom();
//   //       // } else if (shiftId == 'Material Extraction Supervisor' &&
//   //       //     latLong == 'true') {
//   //       //   app = const TabsScreen();
//   //       // } else if (shiftId == '' && latLong == '') {
//   //       //   app = const ShiftDashboard();
//   //       // }

//   //       switch (shiftId) {
//   //         case 'Material Extraction Supervisor':
//   //           switch (latLong) {
//   //             case '':
//   //               app = const ShiftFrom();
//   //               break;
//   //             case 'true':
//   //               app = const TabsScreen();
//   //               break;
//   //             default:
//   //               app = const ShiftDashboard();
//   //               break;
//   //           }
//   //           break;
//   //         case '':
//   //           if (latLong == '') {
//   //             app = const ShiftDashboard();
//   //           }
//   //           break;
//   //         default:
//   //           app = const ShiftDashboard();
//   //           break;
//   //       }

//   //       switch (weighbridgeShiftId) {
//   //         case 'Weighbridge Supervisor':
//   //           switch (latLong) {
//   //             case '':
//   //               app = const WeighbridgeShiftFrom();
//   //               break;
//   //             case 'true':
//   //               app = const WeighbridgeTabScreen();
//   //               break;
//   //             default:
//   //               app = const WeighbridgeShiftDashboard();
//   //               break;
//   //           }
//   //           break;
//   //         case '':
//   //           if (latLong == '') {
//   //             app = const WeighbridgeShiftDashboard();
//   //           }
//   //           break;
//   //         default:
//   //           app = const WeighbridgeShiftDashboard();
//   //           break;
//   //       }

//   //       switch (stockpileShiftId) {
//   //         case 'Stockpile Supervisor':
//   //           switch (latLong) {
//   //             case '':
//   //               app = const StockpileShiftFrom();
//   //               break;
//   //             case 'true':
//   //               app = const StockpileTabScreen();
//   //               break;
//   //             default:
//   //               app = const StockpileShiftDashboard();
//   //               break;
//   //           }
//   //           break;
//   //         case '':
//   //           if (latLong == '') {
//   //             app = const StockpileShiftDashboard();
//   //           }
//   //           break;
//   //         default:
//   //           app = const StockpileShiftDashboard();
//   //           break;
//   //       }

//   //       // if (weighbridgeShiftId == 'Weighbridge Supervisor' && latLong == '') {
//   //       //   app = const WeighbridgeShiftFrom();
//   //       // } else if (weighbridgeShiftId == 'Weighbridge Supervisor' &&
//   //       //     latLong == 'true') {
//   //       //   app = const WeighbridgeTabScreen();
//   //       // } else if (weighbridgeShiftId == '' && latLong == '') {
//   //       //   app = const WeighbridgeShiftDashboard();
//   //       // }
//   //     });
//   //   }
//   // }

//   init() async {
//     // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//     //   print('Received a message in the foreground!');
//     //   if (message.notification != null) {
//     //     print('Message title: ${message.notification!.title}');
//     //     print('Message body: ${message.notification!.body}');
//     //   }
//     // });

//     // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//     //   print('Notification clicked while the app is in the background!');
//     //   // Navigate to a specific screen if needed
//     // });
//     var prefs = await SharedPreferences.getInstance();
//     var loginData = prefs.getString('loginData');
//     print(
//         'loginData loginData loginData loginData loginData loginData  $loginData');

//     if (loginData != null) {
//       String? shiftId = await getMaterialExtractionShiftId();
//       String? role = await getRole();
//       String? materialExtractionshiftId = await getMaterialExtractionShift();
//       String? weighbridgeshiftId = await getWeighbridgeStartShift();
//       String? weighbridgeShiftId = await getWeighbridgeStartShiftId();
//       String? stockpileShiftId = await getStockpileStartShiftId();
//       String? stockpileShift = await getStockpileStartShift();
//       String? stockpileId = await getStockpileId();
//       String? weighbridgeId = await getWeighbridgeId();
//       String? latLong = await getLatLongId();
//       print('shiftId $shiftId');
//       print('latLong $latLong');
//       print('weighbridgeShiftId $weighbridgeShiftId');
//       print('stockpileShiftId $stockpileShiftId');
//       print('role $role');

//       // setState(() {
//       //   // Material Extraction Supervisor logic
//       //   if (shiftId == 'Material Extraction Supervisor') {
//       //     if (latLong == null || latLong.isEmpty) {
//       //       app = const ShiftFrom();
//       //     } else if (latLong == 'true') {
//       //       app = const TabsScreen();
//       //     } else {
//       //       app = const ShiftDashboard();
//       //     }
//       //   } else if (shiftId == null || shiftId.isEmpty) {
//       //     app = const ShiftDashboard();
//       //   }

//       //   // Weighbridge Supervisor logic
//       //   if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//       //     if (latLong == null || latLong.isEmpty) {
//       //       app = const WeighbridgeShiftFrom();
//       //     } else if (latLong == 'true') {
//       //       app = const WeighbridgeTabScreen();
//       //     } else {
//       //       app = const WeighbridgeShiftDashboard();
//       //     }
//       //   } else if (weighbridgeShiftId == null || weighbridgeShiftId.isEmpty) {
//       //     app = const WeighbridgeShiftDashboard();
//       //   }

//       //   // Stockpile Supervisor logic
//       //   if (stockpileShiftId == 'Stockpile Supervisor') {
//       //     if (latLong == null || latLong.isEmpty) {
//       //       app = const StockpileShiftFrom();
//       //     } else if (latLong == 'true') {
//       //       app = const StockpileTabScreen();
//       //     } else {
//       //       app = const StockpileShiftDashboard();
//       //     }
//       //   } else if (stockpileShiftId == null || stockpileShiftId.isEmpty) {
//       //     app = const StockpileShiftDashboard();
//       //   }
//       // });

//       // setState(() {
//       //   if (latLong == null || latLong.isEmpty) {
//       //     // Check for all roles when latLong is null or empty
//       //     if (shiftId == 'Material Extraction Supervisor') {
//       //       app = const ShiftFrom();
//       //     } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//       //       app = const WeighbridgeShiftFrom();
//       //     } else if (stockpileShiftId == 'Stockpile Supervisor') {
//       //       app = const StockpileShiftFrom();
//       //     } else {
//       //       app = const ShiftDashboard(); // Default case for all roles
//       //     }
//       //   } else if (latLong == 'true') {
//       //     // Check for all roles when latLong is 'true'
//       //     if (shiftId == 'Material Extraction Supervisor') {
//       //       app = const TabsScreen();
//       //     } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//       //       app = const WeighbridgeTabScreen();
//       //     } else if (stockpileShiftId == 'Stockpile Supervisor') {
//       //       app = const StockpileTabScreen();
//       //     } else {
//       //       app = const ShiftDashboard(); // Default case for all roles
//       //     }
//       //   } else {
//       //     // Default case for all roles when latLong is neither empty nor 'true'
//       //     app = const ShiftDashboard();
//       //   }
//       // });

//       // setState(() {
//       //   if (latLong == null || latLong.isEmpty) {
//       //     // Check for all roles when latLong is null or empty
//       //     if (shiftId == 'Material Extraction Supervisor') {
//       //       app = const ShiftFrom();
//       //     } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//       //       app = const WeighbridgeShiftFrom();
//       //     } else if (stockpileShiftId == 'Stockpile Supervisor') {
//       //       app = const StockpileShiftFrom();
//       //     } else {
//       //       app = const ShiftDashboard(); // Default for other roles
//       //     }
//       //   } else if (latLong == 'true') {
//       //     // Check for all roles when latLong is 'true'
//       //     if (shiftId == 'Material Extraction Supervisor') {
//       //       app = const TabsScreen();
//       //     } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//       //       app = const WeighbridgeTabScreen();
//       //     } else if (stockpileShiftId == 'Stockpile Supervisor') {
//       //       app = const StockpileTabScreen();
//       //     } else {
//       //       app = const ShiftDashboard(); // Default for other roles
//       //     }
//       //   } else {
//       //     // Default cases for each role
//       //     if (shiftId == 'Material Extraction Supervisor') {
//       //       app = const ShiftDashboard();
//       //     } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//       //       app = const WeighbridgeShiftDashboard();
//       //     } else if (stockpileShiftId == 'Stockpile Supervisor') {
//       //       app = const StockpileShiftDashboard();
//       //     } else {
//       //       app = const ShiftDashboard(); // Default for other roles
//       //     }
//       //   }
//       // });

//       setState(() {
//         if (latLong == null || latLong.isEmpty) {
//           // Check for all roles when latLong is null or empty
//           if (shiftId == 'Material Extraction Supervisor') {
//             app = const ShiftFrom();
//           } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//             app = const WeighbridgeShiftFrom();
//           } else if (stockpileShiftId == 'Stockpile Supervisor') {
//             app = const StockpileShiftFrom();
//           } else {
//             app = const ShiftDashboard();
//           }
//         } else if (latLong == 'true') {
//           // Check for all roles when latLong is 'true'
//           if (shiftId == 'Material Extraction Supervisor') {
//             app = const TabsScreen();
//           } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
//             app = const WeighbridgeTabScreen();
//           } else if (stockpileShiftId == null ||
//               stockpileShiftId.isEmpty ||
//               stockpileShiftId == 'Stockpile Supervisor') {
//             app = const StockpileTabScreen();
//           } else {
//             app = const ShiftDashboard();
//           }
//         } else if (shiftId == '' && materialExtractionshiftId != null) {
//           if (shiftId == '' && materialExtractionshiftId != null) {
//             app = const ShiftDashboard();
//           } else if (weighbridgeShiftId == '' && weighbridgeshiftId != null) {
//             app = const WeighbridgeShiftDashboard();
//           } else if (stockpileShiftId == null ||
//               stockpileShiftId.isEmpty ||
//               stockpileShiftId == '' && stockpileShift != null) {
//             app = const StockpileShiftDashboard();
//           } else {
//             app = const ShiftDashboard();
//           }
//         } else {
//           // Default cases for each role
//           if (shiftId == '' && role == 'Material Extraction Supervisor') {
//             app = const ShiftDashboard();
//           } else if (weighbridgeShiftId == '' &&
//               role == 'Weighbridge Supervisor') {
//             app = const WeighbridgeShiftDashboard();
//           } else if (stockpileShiftId == '' && role == 'Stockpile Supervisor') {
//             app = const StockpileShiftDashboard();
//           } else {
//             app = const ShiftDashboard();
//           }
//         }
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//       statusBarColor: Colors.white, // Set the status bar color to white
//       statusBarIconBrightness:
//           Brightness.dark, // Set the status bar icon brightness to dark
//     ));
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);
//     return MaterialApp(
//       builder: (BuildContext context, Widget? child) {
//         return MediaQuery(
//           data: MediaQuery.of(context).copyWith(
//             textScaler: const TextScaler.linear(1.0),
//           ),
//           child: child ?? const SizedBox(),
//         );
//       },
//       title: 'Ore Metric',
//       // theme: theme,
//       theme: theme.copyWith(
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.white, // Set AppBar background to white
//           iconTheme:
//               IconThemeData(color: Colors.white), // Ensure icons are dark
//           titleTextStyle:
//               TextStyle(color: Colors.black), // Ensure title text is dark
//           systemOverlayStyle: SystemUiOverlayStyle(
//             statusBarColor: Colors.white, // White status bar for AppBar too
//             statusBarIconBrightness:
//                 Brightness.dark, // Dark icons on white background
//           ),
//         ),
//       ),
//       debugShowCheckedModeBanner: false,
//       home: app,
//     );
//   }
// }

import 'dart:convert';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oremetrics/const/socket.dart';
import 'package:oremetrics/screens/login_screen.dart';
import 'package:oremetrics/screens/tab_screen.dart';
import 'package:resize/resize.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'SharedPreference/shared_preference.dart';
import 'const/appPrint.dart';
import 'const/biometric_auth.dart';
import 'const/constant.dart';
import 'const/custom_snackbar.dart';
import 'notifications/notifications_services.dart';
import 'screens/ShiftScreens/shift_dashboard_screen.dart';
import 'screens/ShiftScreens/shift_from.dart';
import 'screens/Stockpile Supervisor Screen/stockpile_shift_dashboard_screen.dart';
import 'screens/Stockpile Supervisor Screen/stockpile_shift_from.dart';
import 'screens/Stockpile Supervisor Screen/stockpile_tab_screens.dart';
import 'screens/Weighbridge Supervisor Screen/weighbridge_shift_dashboard_screen.dart';
import 'screens/Weighbridge Supervisor Screen/weighbridge_shift_from.dart';
import 'screens/Weighbridge Supervisor Screen/weighbridge_tab_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

Future<String?> getRole() async {
  return await AppSharedPrefrence().getRole();
}

Future<String?> getMaterialExtractionShiftId() async {
  return await AppSharedPrefrence().getMaterialExtractionRole();
}

Future<String?> getMaterialExtractionShift() async {
  return await AppSharedPrefrence().getMaterialExtractionShiftId();
}

Future<String?> getWeighbridgeStartShiftId() async {
  return await AppSharedPrefrence().getWeighbridgeRole();
}

Future<String?> getWeighbridgeStartShift() async {
  return await AppSharedPrefrence().getWeighbridgeStartShiftId();
}

Future<String?> getStockpileStartShiftId() async {
  return await AppSharedPrefrence().getStockpileRole();
}

Future<String?> getStockpileStartShift() async {
  return await AppSharedPrefrence().getStockpileStartShiftId();
}

Future<String?> getStockpileId() async {
  return await AppSharedPrefrence().getStockpileStartShiftId();
}

Future<String?> getWeighbridgeId() async {
  return await AppSharedPrefrence().getWeighbridgeStartShiftId();
}

Future<String?> getLatLongId() async {
  return await AppSharedPrefrence().getLatLong();
}

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: primaryColor,
    primary: primaryColor,
  ),
  textTheme: GoogleFonts.latoTextTheme(),
);

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("_firebaseMessagingBackgroundHandler: $message");
}

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  NotificationService().initNotification();
  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    NotificationService().showNotification(
      title: message.notification!.title,
      body: message.notification!.body,
    );
  });

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
    print("onMessageOpenedApp: $message");
    Navigator.pushNamed(navigatorKey.currentState!.context, '/',
        arguments: {"message", 'sagar'});
  });

  FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
    if (message != null) {
      Navigator.pushNamed(navigatorKey.currentState!.context, '/',
          arguments: {"message", json.encode(message.data)});
    }
  });

  AwesomeNotifications().initialize(
    'resource://drawable/notification_icon',
    [
      NotificationChannel(
        channelKey: 'scheduled_channel',
        channelName: 'Scheduled Notifications',
        defaultColor: Colors.amber,
        locked: true,
        importance: NotificationImportance.High,
        playSound: true,
        channelShowBadge: true,
        channelDescription: 'Scheduled Notification Channel',
      ),
    ],
  );

  runApp(
    Resize(
      size: const Size(360, 800),
      builder: () => const ProviderScope(child: MyApp()),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget app = const LoginScreen();
  final SocketService _socketService = SocketService();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final BiometricAuth _biometricAuth = BiometricAuth();

  @override
  void initState() {
    super.initState();
    init();
    getToken();
    _initializeFCM();
    _socketService.initializeSocket();
    _socketService.onEvent('apiData', (data) {
      appPrint('pitdata: $data.pitsData');
      appPrint('demperlist: $data.weighbridgeDumperList');
      appPrint('stockpileDumpertripList: $data.stockpileDumpertripList');
    });
    sendMessage();
  }

  void getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");
  }

  @override
  void dispose() {
    _socketService.dispose();
    super.dispose();
  }

  void sendMessage() {
    _socketService.emitEvent('message', 'Hello from Flutter!');
  }

  void _initializeFCM() {
    _firebaseMessaging.getToken().then((String? token) {
      assert(token != null);
      print("FCM Token: $token");
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Received a message while in the foreground!');
      print('Message data: ${message.data}');

      if (message.notification != null) {
        print('Message also contained a notification: ${message.notification}');
      }
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print('Handling a background message: ${message.messageId}');
  }

  init() async {
    // bool isAuthenticated = await _biometricAuth.authenticate();
    // if (isAuthenticated) {
    //   mySnackBar(
    //       text: 'Biometric authentication not available', context: context);
    //   print('Biometric authentication not available');
    // }
    var prefs = await SharedPreferences.getInstance();
    var loginData = prefs.getString('loginData');
    print('loginData: $loginData');

    if (loginData != null) {
      String? shiftId = await getMaterialExtractionShiftId();
      String? role = await getRole();
      String? materialExtractionshiftId = await getMaterialExtractionShift();
      String? weighbridgeshiftId = await getWeighbridgeStartShift();
      String? weighbridgeShiftId = await getWeighbridgeStartShiftId();
      String? stockpileShiftId = await getStockpileStartShiftId();
      String? stockpileShift = await getStockpileStartShift();
      String? stockpileId = await getStockpileId();
      String? weighbridgeId = await getWeighbridgeId();
      String? latLong = await getLatLongId();
      print('shiftId: $shiftId');
      print('latLong: $latLong');
      print('weighbridgeShiftId: $weighbridgeShiftId');
      print('stockpileShiftId: $stockpileShiftId');
      print('role: $role');

      setState(() {
        if (latLong == null || latLong.isEmpty) {
          if (shiftId == 'Material Extraction Supervisor') {
            app = const ShiftFrom();
          } else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
            app = const WeighbridgeShiftFrom();
          } else if (stockpileShiftId == 'Stockpile Supervisor') {
            app = const StockpileShiftFrom();
          } else {
            app = const ShiftDashboard();
          }
        } else if (latLong == 'true') {
          if (shiftId == 'Material Extraction Supervisor') {
            app = const TabsScreen();
          }
          // else if (weighbridgeShiftId == 'Weighbridge Supervisor') {
          //   app = const WeighbridgeTabScreen();
          // }
          // else if (stockpileShiftId == 'Stockpile Supervisor') {
          //   app = const StockpileTabScreen();
          // }
          else {
            app = const ShiftDashboard();
          }
        } else if (shiftId == '' && materialExtractionshiftId != null) {
          app = const ShiftDashboard();
        }
        // else if (weighbridgeShiftId == '' && weighbridgeshiftId != null) {
        //   app = const WeighbridgeShiftDashboard();
        // }
        // else if (stockpileShiftId == '' && stockpileShift != null) {
        //   app = const StockpileShiftDashboard();
        // }
        else {
          if (shiftId == '' && role == 'Material Extraction Supervisor') {
            app = const ShiftDashboard();
          }
          // else if (weighbridgeShiftId == '' &&
          //     role == 'Weighbridge Supervisor') {
          //   app = const WeighbridgeShiftDashboard();
          // }
          // else if (stockpileShiftId == '' && role == 'Stockpile Supervisor') {
          //   app = const StockpileShiftDashboard();
          // }
          else {
            app = const ShiftDashboard();
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      // statusBarColor: Colors.amber,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return MaterialApp(
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.0),
          ),
          child: child ?? const SizedBox(),
        );
      },
      // title: 'Ore Metric',
      title: 'Digital Mine',
      theme: theme.copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.black),
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.white,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: app,
    );
  }
}
