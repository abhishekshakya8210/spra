import 'package:flutter/material.dart';

class Allsecvicedetaile extends StatefulWidget {
  final String name;

  const Allsecvicedetaile({
    super.key,
    required this.name,
  });

  @override
  State<Allsecvicedetaile> createState() => _AllsecvicedetaileState();
}

class _AllsecvicedetaileState extends State<Allsecvicedetaile> {

  List<String> cityList = ["Delhi", "Mumbai", "Pune"];
  String selectedValue = "select desnition";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.name,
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

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: selectedValue,
                decoration: InputDecoration(
                  hintText: 'Select City',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: cityList.map((city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(city),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value!;
                  });
                },
              ),
              SizedBox(height: 15,),

              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Date Time',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
               SizedBox(height: 15,),
             DropdownButtonFormField<String>(
                value: selectedValue,
                decoration: InputDecoration(
                  hintText: 'Select City',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: cityList.map((city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(city),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value!;
                  });
                },
              ),
              SizedBox(height: 15,),

              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Unit No and Address',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
              SizedBox(height: 15,),

              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Contact person Mobile',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
              ),
               SizedBox(height: 20,),
            ElevatedButton(onPressed: (){}, 
            style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.green,shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10)
            )),
            child: Text('Submit',style: TextStyle(fontSize: 17,color: Colors.white),))
            ],
          ),
        ),
      ),
    );
  }
}
