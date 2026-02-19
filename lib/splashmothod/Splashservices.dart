import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spra/homeservice/navigationscreen.dart';
import 'package:spra/loginmathod/loginpage.dart';

class Splashservices {

  void islogin(BuildContext context) async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool("isLogin") ?? false;

    Future.delayed(const Duration(seconds: 3), () {

      if (isLoggedIn) {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Navigationscreen()),
        );

      } else {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Loginpage()),
        );
      }

    });
  }
}
