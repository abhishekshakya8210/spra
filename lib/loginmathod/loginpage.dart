import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spra/homeservice/navigationscreen.dart';
import 'package:spra/provider/loginprovider.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    final loginprovider = Provider.of<Loginprovider>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(child: 
        Form(
          key: loginprovider.formkey,
          child: Column(
            children: [
              SizedBox(height: 200,),
              Image(image: AssetImage('assets/applogo.png'),height: 100,
          width: 450,),
           SizedBox(height: 30,),
           TextFormField(
            maxLength: 10,
          controller: loginprovider.phonecontroller,
          validator: (value) {
            if(value==null||value.isEmpty){
              return 'please enter your phone number';
            }
          },

            decoration: InputDecoration(
              hintText: 'phone number',
              suffixIcon: Icon(Icons.phone),
              border: OutlineInputBorder(
                
                borderRadius: BorderRadius.circular(10),
              )
            ),
           ),
            SizedBox(height: 20,),
           ValueListenableBuilder(
             valueListenable: loginprovider.toggle,
             builder: (context, value, child) {
               return TextFormField(
                obscureText: loginprovider.toggle.value,
                controller: loginprovider.passwordcontroller,
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return 'enter you password';
                  }else if
                    (value.length<8){
                    return ' enter you valid password more than 8 digit';
                  
                
                  }},
                decoration: InputDecoration(
                  hintText: 'password number',
                  suffixIcon: GestureDetector(
                    onTap: () {
                      loginprovider.toggle.value = !loginprovider.toggle.value;
                    },
                    child: Icon(loginprovider.toggle.value?
                      Icons.visibility_off_outlined:Icons.visibility)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ),
               );
             }
           ),
            SizedBox(height: 30,),
           ElevatedButton(onPressed: (){
            if(loginprovider.formkey.currentState!.validate()){
              print('login successfull');
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Navigationscreen()));
            }
           }, 
           style: ElevatedButton.styleFrom(fixedSize: Size(350, 55),backgroundColor: Colors.blue,
           shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10),)),
           
           child: loginprovider.loading?Center(child: CircularProgressIndicator(color: Colors.white,),):
           Text('Login',style: TextStyle(
            fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),)),
            SizedBox(height: 30,),
          
           TextButton(onPressed: (){},
            child: 
             Text('Don`t hava a account? Signup now',style: TextStyle(
            fontSize: 15,fontWeight: FontWeight.bold,color: Colors.blue),)
            )      
          
            ],
          ),
        )
        ,),
      ),
    );
  }
}