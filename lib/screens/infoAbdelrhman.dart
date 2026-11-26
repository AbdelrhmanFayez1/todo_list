import 'package:flutter/material.dart';
import 'home.dart';
class Infoabdelrhman extends StatelessWidget {
  const Infoabdelrhman({super.key});

  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
         drawer: Drawer(
        child:ListView(
          children:[
             TextButton(
              onPressed: (){
                  Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Home()),
                  );
              },
             child:  const Text('HOME'),
            ),
             TextButton(
              onPressed: (){
                  Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Infoabdelrhman()),
                  );
              },
             child:  const Text('INFO : Abdelrhman Adel'),
            ),
            
          
          ]
        )
      ),
        backgroundColor: Color(0xff253238),
        appBar: AppBar(
          backgroundColor: Color(0xff01786b),
          title: Text(
            "Personal Card",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 120,
              backgroundImage: AssetImage("images/AbdelrhmanPhoto.jpg"),
            ),
            Container(height: 17),
            Text(
              "Abdelrhman Adel",
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "Software Engineer",
              style: TextStyle(
                color: Color(0xff63b3ab),
                fontSize: 18,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 17), // sapace between element
            Container(
              height: 1,
              width: 300,
              color: Colors.white,
              margin: EdgeInsets.only(left: 50, right: 50),
            ),
            SizedBox(height: 17), // sapace between element
            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(left: 40, right: 40),
              decoration: BoxDecoration(
                color: Color(0xff01786b),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.phone, color: Colors.white, size: 25),
                  SizedBox(height: 15, width: 20),
                  Text(
                    "01025463791",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 17), // sapace between element

            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(left: 40, right: 40),
              decoration: BoxDecoration(
                color: Color(0xff01786b),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.email, color: Colors.white, size: 25),
                  SizedBox(height: 15, width: 20),
                  Text(
                    "A.Adel@gmail.com",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 17), // sapace between element

            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(left: 40, right: 40),
              decoration: BoxDecoration(
                color: Color(0xff01786b),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.facebook, color: Colors.white, size: 25),
                  SizedBox(height: 15, width: 20),
                  Text(
                    "Abdelrhman Adel Fayez",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
