import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spra/main.dart';
import 'package:spra/provider/languageprovider.dart';
class Settingscreen extends StatefulWidget {
  const Settingscreen({super.key});

  @override
  State<Settingscreen> createState() => _SettingscreenState();
}

class _SettingscreenState extends State<Settingscreen> {

  bool botton = false;
  bool dark = false;
  String selectedLanguage = "English";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [

            /// Notification Switch
            Card(
              elevation: 5,
              child: ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text(
                  'Notifications',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Switch(
                  value: botton,
                  onChanged: (value) {
                    setState(() {
                      botton = value;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.all(20),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    content: Text(
      botton ? "Notification On" : "Notification Off",
    ),
    duration: const Duration(seconds: 1),
  ),
);

                  },
                  
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Dark Mode Switch
            Card(
              elevation: 5,
              child: ListTile(
                leading: Icon(
                    dark ? Icons.dark_mode : Icons.light_mode),
                title: const Text(
                  'Dark Mode',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Switch(
                  value: dark,
                  onChanged: (value) {
                    setState(() {
                      dark = value;
                    });

                    
                    MyApp.of(context)
                        ?.toggleThemeFromSettings();
                  },
                ),
              ),
            ),

             const SizedBox(height: 20),
            Card(
              child:ListTile(
                leading: Icon(Icons.language,size: 30,),
                title: Text('Language',
                style: TextStyle(fontWeight: FontWeight.bold),),
                trailing: PopupMenuButton<String>(
  icon: const Icon(Icons.language),
  onSelected: (value) {
    Provider.of<LanguageProvider>(context, listen: false)
        .changeLanguage(value);
  },
  itemBuilder: (context) => const [
    PopupMenuItem(value: 'en', child: Text("English")),
    PopupMenuItem(value: 'hi', child: Text("Hindi")),
  ],
),


        
      
              ) ,
            )

          ],
        ),
      ),
    );
  }
}
