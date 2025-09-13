import 'package:flutter/cupertino.dart';
import 'package:untitled32/HomeScreen.dart';
import 'package:untitled32/LoginScreen.dart';

import '../SplashScreen.dart';

class RoutesManager{
  static const String Splash="/splash";
  static const String Login="/Login";
  static const String Home="/Home";

  static Map<String,WidgetBuilder>routes={
    Splash:(context)=>SplashScreen(),
    Login:(context)=>LoginScreen(),
    Home:(context)=>HomeScreen(),


  };



}