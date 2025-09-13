import 'package:flutter/material.dart';

class Customstory extends StatelessWidget {
  final String imagepath;
  final String circleavtar;
  const Customstory({super.key,required this.imagepath,required this.circleavtar});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [


        Container(

          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(imagepath),fit: BoxFit.cover),
          ),
          //color: Colors.red,
          height: 200,
          width: 150,
        ),
        Positioned(
            top: 15,
            left: 15,
            child: CircleAvatar(radius: 30,backgroundColor: Colors.white,backgroundImage: AssetImage(circleavtar),))
      ],
    );
  }
}
