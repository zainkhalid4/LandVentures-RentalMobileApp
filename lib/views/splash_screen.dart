import 'dart:async';
import 'package:flutter/material.dart';
import 'package:landabout/views/authentication/login/login.dart';
import 'package:landabout/views/clientSide/client_bottom_nav_bar/client_bottom_nav_bar.dart';
import 'package:landabout/views/ownerSide/bottom_nav_bar/owner_bottom_nav_bar.dart';
import '../main.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () async {
      await checkUser();
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => auth.currentUser != null
            ? userType == 'Owner'
            ? OwnerBottomNavigationBar()
            : ClientBottomNavigationBar()
            : LoginScreen(),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Customize your background color
      body: Center(
        child: Image.asset('assets/images/logo_1.png'), // Your asset image
      ),
    );
  }
}
