import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';


class Profilescreen extends StatefulWidget {
    
   Profilescreen({super.key});
  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}
class _ProfilescreenState extends State<Profilescreen> {
    ScreenshotController screenshotController = ScreenshotController();
   String fullname = '';
  String email = '';
  String passport = '';
  String phone = '';  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getdata();
  }

  Future<void> getdata()async {
   SharedPreferences sharedPrefer  = await SharedPreferences.getInstance();
   setState(() {
     fullname = sharedPrefer.getString("fullname")??"you name no availble";
   email = sharedPrefer.getString("email")??"you email no availble";
   passport = sharedPrefer.getString("passport")??"your passport no availble";
   phone = sharedPrefer.getString("phone")??"your phone no availble";
  
   });
  }
  @override
  Widget build(BuildContext context) {
    //final profilescreenprovider = Provider.of<Profilescreenprovider>(context);
    final h = MediaQuery.of(context).size.height;
     final w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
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
      
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(child: Column(
            children: [
              SizedBox(height: h*0.02,),
              Lottie.asset('assets/anitated.json',height: 150,width: 150),
               SizedBox(height: h*0.02,),
               Screenshot(
                  controller: screenshotController,
                  child: Card(
                    elevation: 5,
                    child: Container(
                     
                      height: 270,
                      width: 370,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image:
                              const AssetImage('assets/maleshiya.png'),
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.7),
                            BlendMode.darken,
                          ),
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [

                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Smart Access Card',
                                        style: TextStyle(
                                            fontSize: 21,
                                            color: Colors.white,
                                            fontWeight:
                                                FontWeight.bold),
                                      ),
                                      SizedBox(height: h * 0.01),
                                      Text('Name:$fullname',
                                          style: const TextStyle(
                                              fontSize: 17,
                                              color: Colors.white)),
                                      Text('Email:$email',
                                          style: const TextStyle(
                                              fontSize: 17,
                                              color: Colors.white)),
                                      Text('Passwort:$passport',
                                          style: const TextStyle(
                                              fontSize: 17,
                                              color: Colors.white)),
                                      Text('Mobile Number:$phone',
                                          style: const TextStyle(
                                              fontSize: 17,
                                              color: Colors.white)),
                                    ],
                                  ),

                                  Container(
                                    height: 110,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      image: const DecorationImage(
                                          image:
                                              AssetImage('assets/pay.png'),
                                          fit: BoxFit.cover),
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  )
                                ],
                              ),

                              // const Spacer(),

                              const Text(
                                'C27, Jalan Some Street, Kuala Lumpur, Maleshiya',
                                style: TextStyle(
                                    fontSize: 17,
                                    color: Colors.white),
                              ),
                              SizedBox(height: h*0.02,),
                                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('9648-628-225',style: TextStyle(
                                fontSize: 24,color: Colors.white,fontWeight: FontWeight.bold),),
                                Container(
                                  height: 40,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    
                                  ),
                                  child: Center(child: Image(image: AssetImage('assets/applogo.png',),height: 50,width: 130,)))
                              
                                  ],
                                )
                               

                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),  SizedBox(height: h*0.02,),
                Padding(
                  padding: const EdgeInsets.only(left: 190),
                  child: Card(color: Colors.white,
                  
                    elevation: 5,
                    child: Container(
                      height: 50,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30)
                      ),
                      child: Center(child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () async{
                             final image =
                        await screenshotController.capture();

                    if (image == null) return;

                    final directory =
                        await getTemporaryDirectory();

                    final imagePath =
                        await File('${directory.path}/card.png')
                            .create();

                    await imagePath.writeAsBytes(image);

                    await Share.shareXFiles(
                      [XFile(imagePath.path)],
                      text: "My Smart Access Card",
                    );
                  
                            
                          },
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(Icons.share,size: 30,color: Colors.black,),
                              Text('Share Card',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)
                            ],
                          ),
                        ),
                      ),),
                    ),
                  ),
                ),
                 SizedBox(height: h*0.02,),
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text('${fullname}',style: TextStyle(
                                  fontSize: 25,color: Colors.black,fontWeight: FontWeight.bold),),
                      //  SizedBox(height: h*0.01,),   
                        Text('${email}',style: TextStyle(
                                  fontSize: 17,color: Colors.grey,fontWeight: FontWeight.normal),),
                                  SizedBox(height: h*0.01,),
                      Text('Phone Number:',style: TextStyle(
                                  fontSize: 17,color: Colors.black,fontWeight: FontWeight.normal),),
                                   Text('${phone}',style: TextStyle(
                                  fontSize: 17,color: Colors.grey,fontWeight: FontWeight.normal),),
                     
                     SizedBox(height: h*0.01,),
                     Text('Address:',style: TextStyle(
                                  fontSize: 17,color: Colors.black,fontWeight: FontWeight.normal),),
                                   Text('C27, Jalan Some Street, Kuala Lumpur, Maleshiya',style: TextStyle(
                                  fontSize: 17,color: Colors.grey,fontWeight: FontWeight.normal),),
                     
                                  SizedBox(height: h*0.01,),
                     Text('Passport No:',style: TextStyle(
                                  fontSize: 17,color: Colors.black,fontWeight: FontWeight.normal),),
                                   Text('${passport}',style: TextStyle(
                                  fontSize: 17,color: Colors.grey,fontWeight: FontWeight.normal),),
                      
                     
                    ],
                   ),
                 ),              
        
             
            ],
          ),),
        ),
      ),
    );
  }
}

















//  SizedBox(height: h*0.02,),
//                                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text('9648-628-225',style: TextStyle(
//                                 fontSize: 24,color: Colors.white,fontWeight: FontWeight.bold),),
//                                 Container(
//                                   height: 40,
//                                   width: 150,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(20),
                                    
//                                   ),
//                                   child: Center(child: Image(image: AssetImage('assets/applogo.png',),height: 50,width: 130,)))
                              
//                                   ],
//                                 )
                               