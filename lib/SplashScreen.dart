import 'dart:async';

import 'package:flutter/material.dart';
import 'package:untitled32/colorsmanager/ColorsManager.dart';

import 'LoginScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (context) => LoginScreen()),

      );
    }

    );
  }


  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Center(

        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(

                children: [
          Spacer(
          flex: 4,
          ),
                  Icon(Icons.facebook,color: ColorsManager.blue,weight: 20,size: 100,),
                  //Image.asset('assets/images/download.png'),
                  Spacer(
                    flex: 6,
                  ),
                  Column(
                  children: [

                  Text("from",style: TextStyle(fontSize: 24,color: ColorsManager.Gray),),
SizedBox(height: 1),
                  Image.asset('assets/images/Meta Logo.png',width: 80,height: 80,)

                ]
            ),
        ],
          ),
        ),

      ),
    );
  }
}