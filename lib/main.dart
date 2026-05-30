import 'package:flutter/material.dart';
import 'package:quranapp/calculatorscreen.dart';
import 'package:quranapp/homescreen.dart';
import 'package:quranapp/loginscreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: CalculatorScreen.routName,
      routes: {
        LoginScreen.routName: (context) => LoginScreen(),
        HomeScreen.routName: (context) => HomeScreen(),
        CalculatorScreen.routName: (context) => CalculatorScreen()
      },
    );
  }
}

/*
initialRoute: HomeScreen.routName,
      routes: {HomeScreen.routName: (context) => HomeScreen()},
 */