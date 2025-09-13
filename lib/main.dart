import 'package:flutter/material.dart';
import 'package:untitled32/SplashScreen.dart';
import 'package:untitled32/colorsmanager/ColorsManager.dart';
import 'package:untitled32/config/theme/theme%20manager.dart';
import 'package:untitled32/routesManager/routesManager.dart';
import 'SplashScreen.dart';
void main() {
  runApp( Facebook());
}

class Facebook extends StatelessWidget {
  const Facebook({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
theme: ThemeManager.light,
routes: RoutesManager.routes,
initialRoute: RoutesManager.Login,
    );
  }
}

  