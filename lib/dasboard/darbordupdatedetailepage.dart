import 'package:flutter/material.dart';

class Darbordupdatedetailepage extends StatelessWidget {
  String name;
  
 Darbordupdatedetailepage({super.key,
  required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name,style: TextStyle(fontSize: 25,
      fontWeight: FontWeight.bold,color: Colors.white),),
      backgroundColor: Colors.green,
      centerTitle: true,
      leading: IconButton(onPressed: (){
        Navigator.pop(context);
      }, 
      icon: Icon(Icons.arrow_back_ios,size:30,color: Colors.white,)),),
      

      body: Center(child:Text('Detaile of ${name}',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),) ,),
    );
  }
}