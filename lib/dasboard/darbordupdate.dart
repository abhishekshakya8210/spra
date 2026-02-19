import 'package:flutter/material.dart';
import 'package:spra/dasboard/darbordupdatedetailepage.dart';

class Darbordupdate extends StatelessWidget {

   Darbordupdate({super.key});
  List product =  [
 {
  "name":"News",
  "pic":Icon(Icons.newspaper,)
 },
 {
  "name":"App Update",
  "pic":Icon(Icons.phone,)
 },

 {
  "name":"Security Patch",
  "pic":Icon(Icons.square,)
 },
 {
  "name":"Feature Update",
  "pic":Icon(Icons.update,)
 },
 {
  "name":"Buge",
  "pic":Icon(Icons.bug_report,)
 },
 {
  "name":"Systom Maintatence",
  "pic":Icon(Icons.newspaper,)
 },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update',style: TextStyle(fontSize: 25,
      fontWeight: FontWeight.bold,color: Colors.white),),
      backgroundColor: Colors.green,
      centerTitle: true,
      leading: IconButton(onPressed: (){
        Navigator.pop(context);
      }, 
      icon: Icon(Icons.arrow_back_ios,size:30,color: Colors.white,)),),
      
      body: SafeArea(
        child: Center(child: Column(children: [
          Expanded(
            child: ListView.builder(
              itemCount: product.length,
              itemBuilder: (context,index){
              return Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  onTap: () {
                    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Darbordupdatedetailepage(name:product[index]['name'] )));
                  },
                  leading: Icon(Icons.pages,size: 30,color: Colors.blue,),
                  title: Text(product[index]['name'],style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,),),
                  trailing: product[index]['pic'],
                ),
              ),
            );
            }),
          )
        ],),),
      ),
    );
  }
}