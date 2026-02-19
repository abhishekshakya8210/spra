import 'package:flutter/material.dart';

class Colenderdetailepage extends StatelessWidget {
  String name;
  Colenderdetailepage({super.key,
  required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: Text(
          name,
          style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios,
              size: 30, color: Colors.white),
        ),
      ),

      body: Center(child: Text(name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),),
    );
  }
}