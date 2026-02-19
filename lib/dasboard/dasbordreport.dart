import 'package:flutter/material.dart';

class Dasbordreport extends StatefulWidget {
  const Dasbordreport({super.key});

  @override
  State<Dasbordreport> createState() => _DasbordreportState();
}

class _DasbordreportState extends State<Dasbordreport> {
  bool selector = false;
  List<Widget> abhishek = [
    Anualy(),
    Monthalypage(),
  ];
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        
          appBar: AppBar(
            
          title: Text(
          'Financial Reports',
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
          bottom: TabBar(

            tabs: [
            Text('Annual Report',style: TextStyle(fontSize: 15,
                      color:
                       Colors.white,fontWeight: FontWeight.bold),),
                       Text('monthly Report',style: TextStyle(fontSize: 15,
                      color:
                       Colors.white,fontWeight: FontWeight.bold),)
            ]),
        ),
      
        body: TabBarView(children:abhishek )
        //SafeArea(child: Padding(
        //   padding: const EdgeInsets.all(8.0),
        //   child: Center(child: Column(
        //     children: [
        //       // Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     GestureDetector(
              //       onTap: () {
              //         setState(() {
              //           selector = true;
              //         });
              //       },
              //       child: Container(
              //         height: 45,
              //         width: 150,
              //         decoration: BoxDecoration(
              //           color:selector?
              //            Colors.green:Colors.grey,
              //           borderRadius: BorderRadius.circular(30)
              //         ),
              //         child: Center(child: Text('Annual Report',style: TextStyle(fontSize: 15,
              //         color:selector?
              //          Colors.white:Colors.black,fontWeight: FontWeight.bold),),),
              //       ),
              //     ),
              //     GestureDetector(
              //       onTap: () {
              //         setState(() {
              //           selector = false;
              //         });
              //       },
              //       child: Container(
              //         height: 45,
              //         width: 150,
              //         decoration: BoxDecoration(
              //           color: selector?Colors.grey:
              //           Colors.green,
              //           borderRadius: BorderRadius.circular(30)
              //         ),
              //         child: Center(child: Text('Monthly Report',style: TextStyle(fontSize: 15,
              //         color:selector?Colors.black:
              //          Colors.white,fontWeight: FontWeight.bold),),),
              //       ),
              //     ),
              //   ],
              // )
      
      //         Text('data')
      //       ],
      //     ),),
      //   )),
      
        
      ),
    );
  }
}

class Anualy extends StatelessWidget {
  const Anualy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Icon(Icons.grade,color: Colors.blue,size: 30,),
                    title: Text('2023 Annual Report'),
                    subtitle: Text('Revenue: \$ 120,000 \nprofile: \$ 30,000'),
                  ),
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}


class Monthalypage extends StatelessWidget {
  const Monthalypage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Icon(Icons.calendar_month,color: Colors.blue,size: 30,),
                        title: Text('2023 Annual Report'),
                        subtitle: Text('Revenue: \$ 120,000 \nprofile: \$ 30,000'),
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),),
    );
  }
}