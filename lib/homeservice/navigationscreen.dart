import 'package:flutter/material.dart';
import 'package:spra/homepage/chattingscreen.dart';
import 'package:spra/homepage/homescreen.dart';
import 'package:spra/homepage/settingscreen.dart';

class Navigationscreen extends StatefulWidget {
  const Navigationscreen({super.key});

  @override
  State<Navigationscreen> createState() => _NavigationscreenState();
}

class _NavigationscreenState extends State<Navigationscreen> {
  List<Widget> pages = [
    Homescreen(),
    Chattingscreen(),
    Settingscreen(),
  ];
  int navi = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navi,
        onTap: (value) {
          setState(() {
          navi = value;
          });
        },
        backgroundColor: Colors.green,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.white,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home,size: 30,),label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.chat,size: 30),label: 'Chating'),
        BottomNavigationBarItem(icon: Icon(Icons.settings,size: 30),label: 'Setting'),
      ]),
      body: pages[navi],
    );
  }
}