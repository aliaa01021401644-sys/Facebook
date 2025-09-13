import 'package:flutter/material.dart';
import 'package:untitled32/colorsmanager/ColorsManager.dart';

class ThemeManager{
  static final ThemeData  light=ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.white,

    ),
    scaffoldBackgroundColor: ColorsManager.white,
  );


}