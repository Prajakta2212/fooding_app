import 'package:flutter/material.dart';
import 'package:itemlist/screens/SignupScreen.dart';
import 'package:itemlist/screens/loginscreen.dart';

class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => LoginScreen()));
              },
              child: Text("Login"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => SignupScreen()));
              },
              child: Text("Signup"),
            ),
          ],
        ),
      ),
    );
  }
}