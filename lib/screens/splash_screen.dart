import 'dart:async';

import 'package:application/screens/login_screen.dart';
import 'package:application/theme.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 2), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );

      //LoginScreen is pushed and all previous routes are removed from the stack, so the user cannot navigate back to the splash screen.
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryBlue,
      body: Center(
        child: Text(
          "Splash Screen",
          style: heading2.copyWith(color: textWhiteGrey),
        ),
      ),
    );
  }
}
