import 'package:flutter/material.dart';

class Newdateforprofiieprovider with ChangeNotifier{
    TextEditingController fullnamecontroller = TextEditingController();
    TextEditingController emailcontroller = TextEditingController();
    TextEditingController phonecontroller = TextEditingController();
    TextEditingController passportcontroller = TextEditingController();
    //TextEditingController controller = TextEditingController();
    final keyform = GlobalKey<FormState>();
    bool loading = false;
   void setLoading(bool value) {
    loading = value;
    notifyListeners(); // very important
  }
  
}