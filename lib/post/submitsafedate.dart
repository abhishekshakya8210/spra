import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spra/post/finalsubmit.dart';
import 'package:spra/provider/safedateprovider.dart';

class Submitsafedat extends StatelessWidget {
  
   Submitsafedat({super.key});

  @override
  Widget build(BuildContext context) {
    final safedateprovider = Provider.of<Safedateprovider>(context);
    safedateprovider.getdata();
    return Scaffold(
       appBar: AppBar(
        title: Text(
          'Member data',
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
     

      body: Container(
      
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/maleshiya.png',),fit: BoxFit.cover,
        
         colorFilter: ColorFilter.mode(
        Colors.black.withOpacity(0.6),
        BlendMode.darken,
      ),
        )
      ),
       
      child: 
        
         Center(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
         mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Full name: ${safedateprovider.name}',style: TextStyle(fontSize: 19,color: Colors.white,fontWeight: FontWeight.bold),),
             Text('Password: ${safedateprovider. passwordnumber}',style: TextStyle(fontSize: 19,color: Colors.white,fontWeight: FontWeight.bold),),
              Text('Mobile Number: ${safedateprovider. mobilenumber}',style: TextStyle(fontSize: 19,color: Colors.white,fontWeight: FontWeight.bold),),

              SizedBox(
                height: 30,
              ),
              ElevatedButton(onPressed: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>Finalsubmit()));
              }, 
              style: ElevatedButton.styleFrom(fixedSize: Size(330, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              )),
              child: Text('Submit',style: TextStyle(
                fontSize: 16,color: Colors.white,fontWeight: FontWeight.bold),))
          ],
        ),),
    ),
    );
      
    
  }
}