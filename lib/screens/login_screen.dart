// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oremetrics/api/api.dart';
import 'package:oremetrics/const/constant.dart';
import 'package:oremetrics/screens/tab_screen.dart';
import 'package:oremetrics/widgets/page.dart';
import 'package:resize/resize.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  @override
  dispose() {
    empId.dispose();
    password.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  login() async {
    // var api = ApiService();
    // var response =
    //     await api.doLogin(empId: empId.text, password: password.text);
    // if (response == null) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Invalid Credentials'),
    //     ),
    //   );
    // } else {
    //   SharedPreferences prefs = await SharedPreferences.getInstance();
    //   String loginData = response.toJson();
    //   prefs.setString('loginData', loginData);
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const TabsScreen()));
    // }
  }

  bool notvalid() {
    if (empId.text.trim().isEmpty || password.text.trim().isEmpty) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
    return Screen(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logi.jpg',
                width: 100.w,
                height: 100.h,
              ),
            ],
          ),
          SizedBox(
            height: 320.h,
          ),
          const Text(
            'Login into your account',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w500,
              height: 0,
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
          SizedBox(
            height: 30.h,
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
            child: const Text(
              'Login',
              style: TextStyle(
                color: Color(0xFF1E1E1E),
                fontSize: 18,
                fontFamily: 'Open Sans',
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
