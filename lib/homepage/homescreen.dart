import 'dart:io';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:spra/dasboard/colenderpage.dart';
import 'package:spra/dasboard/darbordopengat.dart';
import 'package:spra/dasboard/darbordupdate.dart';
import 'package:spra/dasboard/dasbordreport.dart';
import 'package:spra/dasboard/eform.dart';
import 'package:spra/detaile/feedbackpage.dart';
import 'package:spra/homepage/allservices.dart';
import 'package:spra/homepage/settingscreen.dart';
import 'package:spra/profile/profilescreen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        title: Image(image: AssetImage('assets/applogo.png')
        ,height: 70,width: 400,),
       backgroundColor: const Color.fromARGB(255, 222, 208, 213),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Image(image: AssetImage('assets/notification.png'),height: 20,width: 20,),
          )
        ],
      ),
      drawer: Drawer(backgroundColor: Colors.green,
  child: ListView(
    padding: EdgeInsets.zero,
    children: [

      DrawerHeader(
        decoration: BoxDecoration(
          color: Colors.green, // ⭐ background add karo
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.pink.shade200,
              child: Icon(Icons.person, size: 30),
            ),

            SizedBox(height: 10),

            Text(
              'Abhishek Sakya',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),

      // Example drawer items
      ListTile(
        leading: Icon(Icons.home,color: Colors.blue,),
        title: Text('Home',style: TextStyle(color: Colors.white),),
        onTap: () {Navigator.pop(context);},
      ),

      ListTile(
        leading: Icon(Icons.person,color: Colors.blue,), // vehicles icon
        title: Text('Profile',style: TextStyle(color: Colors.white),),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Profilescreen()));
        },
      ),

      ListTile(
        leading: Icon(Icons.lock,color: Colors.blue,), // orders icon
        title: Text('change password',style: TextStyle(color: Colors.white),),
        onTap: () {},
      ),

      ListTile(
        leading: Icon(Icons.settings,color: Colors.blue,), // users icon
        title: Text('settings',style: TextStyle(color: Colors.white),),
        onTap: () {
           Navigator.push(context,MaterialPageRoute(builder: (context)=>Settingscreen()));
        },
      ),
       ListTile(
        leading: Icon(Icons.question_answer,color: Colors.blue,), // users icon
        title: Text('FAQ',style: TextStyle(color: Colors.white),),
        onTap: () {},
      ),
       ListTile(
        leading: Icon(Icons.policy,color: Colors.blue,), // users icon
        title: Text('Privacy Policy',style: TextStyle(color: Colors.white),),
        onTap: () {},
      ),
      SizedBox(height: 100,),
         Card(
          color: Colors.white,
           child: ListTile(
                   leading: Icon(Icons.logout,color: Colors.red,), // users icon
                   title: Text('logout',style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),),
                   onTap: () {},
                 ),
         ),
      
    ],
  ),
),
backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(child: Column(children: [
          Container(height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/nature.png'))
          ),
          //color: Colors.blue,
          child:Center(child: Column(children: [
            SizedBox(height: h*0.03,
            ),
            Container(
              height: 90,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text('Current OutstandingDue Date 01-fer-2026',style: TextStyle(color: Colors.white),),
                     Text('RM 1314/- ',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),
                     textAlign: TextAlign.start,)
                 
                  ],
                ),
              ),),
        
            ),
            SizedBox(height: h*0.01,
            ),
            Container(
              height: 70,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text('Current OutstandingDue Date 01-fer-2026',style: TextStyle(color: Colors.white),),
                     Text('RM 1314/- ',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),
                     textAlign: TextAlign.start,)
                 
                  ],
                ),
              ),),
        
            )
          ],),) ,
          ),
        
          ////////////////////////////////////////////////////
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               Customcard(
                color: Colors.blue,
                 name: 'Open Gate',
                  icon: Icons.lock,
                onPressed: (){
                 Navigator.push(context, 
                 MaterialPageRoute(builder: (context)=>Darbordopengate()));
                }),
                 Customcard(
                color: Colors.red,
                 name: 'SOS',
                  icon: Icons.warning,
               onPressed: () async {

  final String phone = "9648628225";
  final String message = Uri.encodeComponent("Hello sir I need help");

  Uri url;

  if (Platform.isAndroid) {
    url = Uri.parse("whatsapp://send?phone=$phone&text=$message");
  } else {
    url = Uri.parse("https://wa.me/$phone?text=$message");
  }

  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    print("WhatsApp not installed");
  }
}
 
                ),
                 Customcard(
                color: Colors.black,
                 name: 'e-Form',
                  icon: Icons.pages,
                onPressed: (){
                  // print('e-form warking');
                  Navigator.push(context, 
                 MaterialPageRoute(builder: (context)=>Eform()));

                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               Customcard(
                color: Colors.blue,
                 name: 'All Services',
                  icon: Icons.mark_chat_read_outlined,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Allservices()));
                }),
                 Customcard(
                color: Colors.blue,
                 name: 'Financial Report',
                  icon: Icons.money,
                onPressed: (){
                  // print('sos working');
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Dasbordreport()));
               
                }),
                 Customcard(
                color: Colors.blue,
                 name: 'Calender',
                  icon: Icons.calendar_month,
                onPressed: (){
                  // print('e-form warking');
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Colenderpage()));
                })
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               Customcard(
                color: Colors.blue,
                 name: 'Update',
                  icon: Icons.update,
                onPressed: (){
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context)=>Darbordupdate()));
                }),
                 Customcard(
                color: Colors.blue,
                 name: 'Feedback',
                  icon: Icons.feedback,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Feedbackpage()));
                }),
                 Customcard(
                color: Colors.deepOrange,
                 name: 'Payment Services',
                  icon: Icons.payment,
                onPressed: (){
                Share.share("hello bhai");

                 
                })
              ],
            ),
          )
        ],)),
      ),
    );
  }
}


class Customcard extends StatelessWidget {
 final String name;
  final Color color;      
  final IconData icon;
  final VoidCallback onPressed;
   Customcard({super.key,
  required this.color,
  required this.name,
  required this.icon,
  required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
                    elevation: 5,
                    child: Container(
                      height:130 ,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      
                        children: [
                          Icon(icon,color:color,size: 30,),
                          SizedBox(height: 10,),
                          Text(name,style: TextStyle(fontSize: 17,color: Colors.black,fontWeight: FontWeight.bold),)
                        ],
                      ),),
                    ),
                  ),
      ),
    );
  }
}