import 'package:flutter/material.dart';
import 'HomeScreen.dart';
class Storyitem extends StatelessWidget {
  const Storyitem({super.key});

  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.sizeOf(context);
    return Stack(children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child:   Image.asset('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg',height: double.infinity,width: size.width*0.35,fit: BoxFit.cover,),

      ),
      Container(
        margin: EdgeInsets.all(10),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(image: AssetImage('assets/images/Facebook.png'),fit: BoxFit.cover),
        ),
      )
    ],

    );
  }
}
