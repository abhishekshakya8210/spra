import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Safedateprovider with ChangeNotifier{
  String name = '';
  String passwordnumber = '';
  String mobilenumber = '';
  Future<void>getdata()async{
    SharedPreferences sharedPrefe = await SharedPreferences.getInstance();
     name= sharedPrefe.getString("name")??'no name availble';
   passwordnumber = sharedPrefe.getString("passwordnumber")??'no pasword availble';
   mobilenumber  = sharedPrefe.getString("mobile")??'no mobilenumber availble';
      notifyListeners();
  }
  
}