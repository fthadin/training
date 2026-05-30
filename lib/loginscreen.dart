import 'package:flutter/material.dart';
import 'package:quranapp/homescreen.dart';

class LoginScreen extends StatelessWidget {
  static const String routName = "loginscreen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        backgroundColor: Colors.greenAccent,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pushNamed(HomeScreen.routName);
          },
          child: Text('Enter'),
        ),
      ),
    );
  }
}
