import 'package:flutter/material.dart';
import 'package:spra/detaile/allsecvicedetaile.dart';

class Allservices extends StatelessWidget {
   Allservices({super.key});
  List productname =  [
 {
  "name":"Wash-car Services",
  "pic":Icon(Icons.car_crash,)
 },
 {
  "name":"Gardening Services",
  "pic":Icon(Icons.grass,)
 },
 {
  "name":"Aircon Services",
  "pic":Icon(Icons.bar_chart,)
 },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Services',style: TextStyle(fontSize: 25,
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
              itemCount: productname.length,
              itemBuilder: (context,index){
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    onTap: () {
                      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Allsecvicedetaile(name:productname[index]['name'] )));
                    },
                    leading: Icon(Icons.pages,size: 30,color: Colors.blue,),
                    title: Text(productname[index]['name'],style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,),),
                    trailing: productname[index]['pic'],
                  ),
                ),
                            ),
              );
            }),
          ),
          SizedBox(height: 300,),
          TextButton(onPressed: (){}, child: Text('Customer Sevices',style: TextStyle(fontSize: 19,fontWeight: FontWeight.bold,color: Colors.blue),))
        ],),),
      ),
    );
  }
}