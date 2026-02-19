import 'dart:io';

import 'package:flutter/material.dart';
//import 'package:flutter_rating/flutter_rating.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:image_picker/image_picker.dart';


class Feedbackpage extends StatefulWidget {
  const Feedbackpage({super.key});

  @override
  State<Feedbackpage> createState() => _FeedbackpageState();
}

class _FeedbackpageState extends State<Feedbackpage> {
  TextEditingController searchnamecontroller  = TextEditingController();
  File? _image;
  final picker = ImagePicker();
  
  Future<void>Newimage()async{
    var picked = await picker.pickImage(source: ImageSource.gallery);
    if(picked!=null){
     setState(() {
        _image= File(picked.path);
     });
    }

  }



  final _formKey = GlobalKey<FormState>();
double _rating = 0;

  
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
       appBar: AppBar(title: Text('feedback',style: TextStyle(fontSize: 25,
      fontWeight: FontWeight.bold,color: Colors.white),),
      backgroundColor: Colors.green,
      centerTitle: true,
      leading: IconButton(onPressed: (){
        Navigator.pop(context);
      }, 
      icon: Icon(Icons.arrow_back_ios,size:30,color: Colors.white,)),),
     
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('We value your feedback!',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 13, 146, 203)),),
                SizedBox(height: h*0.02,),
                Text('Rate  your experience:',style: TextStyle(fontSize: 18,fontWeight: FontWeight.normal,color: Colors.black),),
                SizedBox(height: h*0.02,),
              //  StarRating(
              //    size: 40,
              //   mainAxisAlignment: MainAxisAlignment.start,
              //   rating: 3,
              //   color: Colors.amber,
              //   borderColor: Colors.amber,
              //   //starCount: DateTime.april,
              //   onRatingChanged: (rating) {
                  
              //   },
            
              //  ),
              RatingBar(
                
              filledIcon: Icons.star, 
              emptyIcon: Icons.star_border,
             // onRatingChanged: (value) => debugPrint('$value'),
              //initialRating: 0,
              emptyColor: Colors.orange,
              maxRating: 5,
              onRatingChanged: (value) {
  setState(() {
    _rating = value;
  });
},

            ),
                  
                   SizedBox(height: h*0.02,),
            
            TextFormField(
              controller:searchnamecontroller ,
              validator: (value) {
                if(value==null||value.isEmpty){
                  return 'please enter your opinian';
                }
              },
              maxLines: 6,
              decoration: InputDecoration(
                hintText: 'write your feedback here...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
             SizedBox(height: h*0.02,),
              Text('Upload an image!:',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 13, 146, 203)),),
                SizedBox(height: h*0.02,),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(onPressed: (){
                      Newimage();
                    },
                    style: ElevatedButton.styleFrom(fixedSize: Size(200, 60),backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )),
                     label:Icon(Icons.photo,size: 30,color: Colors.white,),),
                     //////////////
                    Container(
                      height: 130,
                      width: 120,
                      decoration: BoxDecoration(
                      //  color: Colors.amber,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(child: _image==null?
                      Center(child: Text('data not fatch'),):Image.file(_image!,fit: BoxFit.cover,)),
                    )
                  ],
                ),
                  SizedBox(height: h*0.02,),
                Center(
                  child: ElevatedButton(onPressed: (){
                    if(_formKey.currentState!.validate()){
                        if (_rating == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Please select rating")),
        );
        return;
      }

       if (_image == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Please upload image")),
        );
        return;
      }

       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.green,
          content: Text("Feedback Submitted Successfully 🎉🎉🎉🎉🎉")),
      );
                    }
                  },
                  style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.green,shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10)
                  )),
                   child:Text('Submit',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),)),
                )
               
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}