import 'package:flutter/material.dart';
import 'package:spra/detaile/colenderdetailepage.dart';

class Colenderpage extends StatelessWidget {
   Colenderpage({super.key});
  List namepage = [
    {
      "a":'Annual Genral Metting',
      "b":Icon(Icons.calendar_month,size: 30,color: Colors.blue,),
    },
    {
      "a":'Blood Donation',
      "b":Icon(Icons.medical_information_outlined,size: 30,color: Colors.blue,),
    },
    {
      "a":'CNY Event',
      "b":Icon(Icons.content_paste_go,size: 30,color: Colors.blue,),
    },
    {
      "a":'Hari Raya Event',
      "b":Icon(Icons.medical_information_outlined,size: 30,color: Colors.blue,),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Update Events',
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

      body: Center(child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: namepage.length,
              itemBuilder: (context,index){
              return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Colenderdetailepage(name: namepage[index]['a'])));
                    },
                    leading: namepage[index]['b'],
                    title: Text(namepage[index]['a'],style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                    trailing: Icon(Icons.arrow_forward_ios,color: Colors.grey,size: 30,) ,
                  ),
                ),
              ),
            );
            }),
          )
        ],
      )),
    );
  }
}