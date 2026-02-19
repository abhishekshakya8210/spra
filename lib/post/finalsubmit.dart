import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:spra/dasboard/eform.dart';

class Finalsubmit extends StatelessWidget {
  const Finalsubmit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade800,
      body: Center(child: 
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
        
         
      Lottie.asset('assets/anitated.json',height: 100,width: 100),
       SizedBox(
            height: 20,
          ),
          Text('Your application submited successfully.\n please wait for aproval. \nthank you 🙏🏼🙏🏼',
          style: TextStyle(fontSize: 22,color: Colors.white,fontWeight: FontWeight.bold),),

              SizedBox(
                height: 30,
              ),
              ElevatedButton(onPressed: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>Eform()));
              }, 
              style: ElevatedButton.styleFrom(fixedSize: Size(330, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              )),
              child: Text('Exite',style: TextStyle(
                fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),))
           
        ],),
      ),),
    );
  }
}