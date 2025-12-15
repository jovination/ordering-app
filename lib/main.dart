import 'package:flutter/material.dart';
import 'package:ordering_app/pages/home.dart';
import 'package:ordering_app/pages/login.dart';
import 'package:ordering_app/pages/onboarding.dart';
import 'package:ordering_app/pages/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/signup': (context) => Signup(),
        '/login': (context) => Login(),
        '/home': (context) => Home(),
      },
      home: Onboarding(),
    );
  }
}
