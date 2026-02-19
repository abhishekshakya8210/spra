import 'package:flutter/material.dart';
import 'package:spra/homepage/settingscreen.dart';

class Chattingscreen extends StatefulWidget {
  const Chattingscreen({super.key});

  @override
  State<Chattingscreen> createState() => _ChattingscreenState();
}

class _ChattingscreenState extends State<Chattingscreen> {

  List<Map<String, dynamic>> messages = [];
  bool isAbhishekTurn = true;

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
      drawer: Drawer(
        backgroundColor: Colors.green,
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
        onTap: () {},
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
      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {

                bool isMe = messages[index]["isMe"];

                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Row(
                    mainAxisAlignment: isMe
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [

                      if (!isMe)
                        const CircleAvatar(
                          backgroundColor: Colors.grey,
                          child: Icon(Icons.person,
                              color: Colors.white),
                        ),

                      const SizedBox(width: 5),

                      Container(
                        padding: const EdgeInsets.all(12),
                        constraints:
                            const BoxConstraints(maxWidth: 250),
                        decoration: BoxDecoration(
                          color: isMe
                              ? Colors.blue.shade300
                              : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          messages[index]["text"],
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),

                      const SizedBox(width: 5),

                      if (isMe)
                        const CircleAvatar(
                          backgroundColor: Colors.blue,
                          child: Icon(Icons.person,
                              color: Colors.white),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey,
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Search anything...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      setState(() {
                        messages.add({
                          "text": controller.text,
                          "isMe": isAbhishekTurn
                        });
                        isAbhishekTurn = !isAbhishekTurn;
                      });
                      controller.clear();
                    }
                  },
                  icon: const Icon(
                    Icons.send,
                    color: Colors.green,
                    size: 35,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
