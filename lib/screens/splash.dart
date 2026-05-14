import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:itemlist/screens/homescreen.dart';
import 'package:itemlist/screens/loginscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash extends StatefulWidget {
  @override
  State<Splash> createState() => SplashState();
}

class SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    String username = prefs.getString("username") ?? "";

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen(username)),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text("Welcome to Restaurant"),
            Icon(Icons.restaurant, size: 40),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:itemlist/screens/homescreen.dart';
// import 'package:itemlist/screens/loginscreen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Splash extends StatefulWidget {
//   @override
//   State<Splash> createState() => SplashState();
// }

// class SplashState extends State<Splash> {

//   @override
//   void initState() {
//     super.initState();
//     checkLogin();
//   }

//   void checkLogin() async {
//     await Future.delayed(const Duration(seconds: 2));

//     final prefs = await SharedPreferences.getInstance();
//     bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

//     if (isLoggedIn) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => HomeScreen()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => LoginScreen()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             Text("Welcome to Restaurant"),
//             Icon(Icons.restaurant, size: 40),
//           ],
//         ),
//       ),
//     );
//   }
// }