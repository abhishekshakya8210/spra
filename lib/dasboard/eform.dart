import 'package:flutter/material.dart';
import 'package:spra/post/newdateforprofile.dart';
import 'package:spra/post/submitdata.dart';

class Eform extends StatelessWidget {
  const Eform({super.key});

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
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Submitdat(name: 'Add Family Members')));
                    },
                    leading: Icon(Icons.person_add,color: Colors.blue,size: 30,),
                    title: Text('Add Family Members',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                    trailing: Icon(Icons.arrow_forward_ios,color: Colors.grey,size: 30,) ,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Newdateforprofile(name:'Guest Invitations')));
                    },
                    leading: Icon(Icons.person_add_alt,color: Colors.blue,size: 30,),
                    title: Text('Guest Invitations',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                    trailing: Icon(Icons.arrow_forward_ios,color: Colors.grey,size: 30,) ,
                  ),
                ),
              ),
            )
        ],
      ),),
    );
  }
}