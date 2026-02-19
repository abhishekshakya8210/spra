import 'package:flutter/material.dart';

class Loginprovider with ChangeNotifier{
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  bool loading = false;
  ValueNotifier<bool> toggle = ValueNotifier<bool>(false);

}