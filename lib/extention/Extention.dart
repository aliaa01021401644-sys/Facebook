import 'package:flutter/cupertino.dart';

extension ContextExtentions on BuildContext{
  double get getwidth=>MediaQuery.sizeOf(this).width;
  double get getheight=>MediaQuery.sizeOf(this).height;
}