import 'package:flutter/material.dart';

class Submitdatprovider with ChangeNotifier{
  TextEditingController namecontroller = TextEditingController();
  TextEditingController passpordnumbercontroller = TextEditingController();
  TextEditingController mobilenumbercontroller = TextEditingController();
 final keyform = GlobalKey<FormState>();
 bool loading = false;
 
}