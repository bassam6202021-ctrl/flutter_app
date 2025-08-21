 import 'dart:math';   // ✅ هذا الصحيح بدل import الغلط

import 'package:flutter/material.dart';
 
void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int play = 1;
  int play1 = 2;
  int play2= 3;
  int play3= 4;
  int play4 =5;

  @override
  Widget build(BuildContext context) {
    var materialApp = MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("تطابق الصورة"),
          backgroundColor: Colors.blue[800],
        ),
        backgroundColor: Colors.blue[700],
        body: SafeArea(
          child: Column(
            children: [
              Text(
               " لم تكتمل قيد التجربة",
                style: TextStyle(
                  fontSize: 40.0,
                  color: Colors.white,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      child: Image.asset("images/image$play1.png"),
                      onPressed: () {
                        setState(() {
                           play1 = Random().nextInt(15)+1;
                           play2 = Random().nextInt(15)+1;
                           play3= Random().nextInt(15)+1;
                           play4= Random().nextInt(15)+1;
                        }); 
                      }
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                            play1 = Random().nextInt(15)+1;
                           play2 = Random().nextInt(15)+1;
                           play3= Random().nextInt(15)+1;
                           play4= Random().nextInt(15)+1;
                        });
                      },
                      child: Image.asset("images/image$play2.png"),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                       setState(() {
                           play1 = Random().nextInt(15)+1;
                           play2 = Random().nextInt(15)+1;
                           play3= Random().nextInt(15)+1;
                           play4= Random().nextInt(15)+1;
                       });
                      },
                      child: Image.asset("images/image$play3.png"),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          play1 = Random().nextInt(15)+1;
                           play2 = Random().nextInt(15)+1;
                           play3= Random().nextInt(15)+1;
                           play4= Random().nextInt(15)+1;
                        });
                      },
                      child: Image.asset("images/image$play4.png"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    return materialApp;
  }
}