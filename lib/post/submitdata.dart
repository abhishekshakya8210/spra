import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spra/post/submitsafedate.dart';
import 'package:spra/provider/submitdatprovider.dart';

class Submitdat extends StatelessWidget {
  String name;
   Submitdat({super.key,
  required this.name});

  @override
  Widget build(BuildContext context) {
    final submitdatprovider = Provider.of<Submitdatprovider>(context);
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

      body: 
      SafeArea(child: Center(child: Form(
        key: submitdatprovider.keyform,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                controller: submitdatprovider.namecontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your valid email';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'name',
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: submitdatprovider.passpordnumbercontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your valid email';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Password number',
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 15,),
               TextFormField(
                controller: submitdatprovider.mobilenumbercontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your valid email';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'mobile number',
                  border:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 15,),
              ElevatedButton(onPressed: ()async{
                 SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
                  sharedPreferences.setString("name", submitdatprovider.namecontroller.text);
                  sharedPreferences.setString("passwordnumber", submitdatprovider.passpordnumbercontroller.text);
                  sharedPreferences.setString("mobile", submitdatprovider.mobilenumbercontroller.text);
                if(submitdatprovider.keyform.currentState!.validate()){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>Submitsafedat()));

                }

              },
              style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              )),
               child:Text('send',style: TextStyle(fontSize: 18,color: Colors.white),))

            ],
          ),
        ),
      ),)),
    );
  }
}