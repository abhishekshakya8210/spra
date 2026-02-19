import 'package:flutter/material.dart';

class Darbordopengate extends StatelessWidget {
  const Darbordopengate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);}
          , icon: Icon(Icons.arrow_back_ios_new,color: Colors.white,size: 30,)),
        title: Icon(Icons.home,size: 70,color: Colors.white,),
        backgroundColor: Colors.green,
        centerTitle: true,

      ),
      body: Center(child: Container(
        height: 300,
        width: 300,
        decoration: BoxDecoration(
          color: Colors.red,
         shape: BoxShape.circle
          
        ),
        child: Center(
          child: Container(
            height: 150,
            width: 150,
            decoration:BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle
            ),
            child: Center(child: Icon(Icons.lock,color: Colors.blue,size: 80,),),
          ),
        ),
        
        )),
    );
  }
}