import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spra/profile/profilescreen.dart';
import 'package:spra/provider/newdateforprofiieprovider.dart';

class Newdateforprofile extends StatelessWidget {
  String name;
   Newdateforprofile({super.key,
   required this.name});

  @override
  Widget build(BuildContext context) {
    final newdateforprofiieprovider = Provider.of<Newdateforprofiieprovider>(context);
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
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20,bottom: 20),
        child: Center(child: Form(
          key:newdateforprofiieprovider.keyform ,
          child: Column(
            children: [
              TextFormField(
                controller:newdateforprofiieprovider.fullnamecontroller ,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your name';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Guest name',
                  prefixIcon:Icon(Icons.person,color: Colors.grey,size: 25,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                
              ),
              SizedBox(
                height: 15,
              ),
              TextFormField(
                controller:newdateforprofiieprovider.emailcontroller ,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your email';
                  }else if(!value.contains('@gmail.com')){
                    return 'enter your valid email';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Guest email',
                  prefixIcon:Icon(Icons.email,color: Colors.grey,size: 25,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                
              ),
              SizedBox(
                height: 15,
              ),
              TextFormField(
                controller:newdateforprofiieprovider.passportcontroller ,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your passport';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Guest passport',
                  prefixIcon:Icon(Icons.insert_drive_file,color: Colors.grey,size: 25,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                
              ),
              SizedBox(
                height: 15,
              ),
              TextFormField(
                maxLength: 10,
                controller:newdateforprofiieprovider.phonecontroller ,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'please enter your phone number';
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Guest phone',
                  prefixIcon:Icon(Icons.phone,color: Colors.grey,size: 25,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                
              ),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(onPressed: ()async{
                if(newdateforprofiieprovider.keyform.currentState!.validate()){
                  SharedPreferences  sharedPreferences = await SharedPreferences.getInstance();
          
                  sharedPreferences.setString("fullname",newdateforprofiieprovider.fullnamecontroller.text);
                  sharedPreferences.setString("email",newdateforprofiieprovider.emailcontroller.text);
                  sharedPreferences.setString("passport",newdateforprofiieprovider.passportcontroller.text);
                  sharedPreferences.setString("phone",newdateforprofiieprovider.phonecontroller.text);
                  newdateforprofiieprovider.loading = true;
                  Future.delayed(Duration(seconds: 3),(){
                     Navigator.push(context, MaterialPageRoute(builder: (context)=>Profilescreen()));
                  });
                }
                  
                }, 
                style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
                )),
                child:newdateforprofiieprovider.loading?Center(child: CircularProgressIndicator(color: Colors.white,),):
                 Text('Submit',style: TextStyle(
                  fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),))
           
          
          
            ],
          ),
        ),),
      ),
    );
  }
}