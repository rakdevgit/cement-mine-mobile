import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:oremetrics/screens/login_screen.dart';
import 'package:oremetrics/screens/tab_screen.dart';
import 'package:resize/resize.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'const/constant.dart';

final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: primaryColor,
    primary: primaryColor,
  ),
  textTheme: GoogleFonts.latoTextTheme(),
);

void main() {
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
  Widget app = LoginScreen();
  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    var prefs = await SharedPreferences.getInstance();
    var loginData = prefs.getString('loginData');
    if (loginData != null) {
      setState(() {
        app = const TabsScreen();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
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
      title: 'Ore Metric',
      theme: theme,
      debugShowCheckedModeBanner: false,
      home: app,
    );
  }
}
