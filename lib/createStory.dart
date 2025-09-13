import 'package:flutter/material.dart';

class Createstory extends StatelessWidget {

  const Createstory({super.key});

  @override
  Widget build(BuildContext context) {
    var Size = MediaQuery.sizeOf(context);


    return

        Column(

                   children: [
                     Expanded(
                         flex: 3,
                         child:
                     Stack(
                       alignment: Alignment.bottomCenter,
                       clipBehavior: Clip.none,
                       children: [
                         ClipRRect(
                             borderRadius: BorderRadius.only(
                               topRight: Radius.circular(16),
                               topLeft: Radius.circular(16),
                             ),
                             child: Image.asset('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg',width: Size.width*0.35,fit: BoxFit.cover),

                         ),
                         Positioned(
                           bottom: -20,
                           child: Container(
padding: EdgeInsets.all(8),

                             decoration: BoxDecoration(

                             color: Colors.blue,
                               shape: BoxShape.circle,
                               border: Border.all(color: Colors.white,width: 2),
                               ),

                             child: Icon(Icons.add,color: Colors.white,),
                           ),
                         ),


                       ],
                     ),

                     ),


                     Expanded(
                       flex: 1,
                         child: Text("create a\nStory",textAlign: TextAlign.center,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)),
                     // Expanded(
                     //   flex:2,
                     //     child: Container(
                     //
                     //   decoration: BoxDecoration(
                     //     image: DecorationImage(image: AssetImage(image),fit: BoxFit.cover),
                     //     borderRadius: BorderRadius.only(
                     //       topLeft: Radius.circular(15),
                     //       topRight: Radius.circular(15),
                     //
                     //     ),
                     //     //color: Colors.red
                     //   ),
                     // ),
                     // ),
                     // Expanded(
                     //     flex: 1,
                     //     child: Container(
                     //   decoration: BoxDecoration(
                     //
                     //     borderRadius: BorderRadius.only(
                     //       bottomLeft: Radius.circular(15),
                     //       bottomRight: Radius.circular(15),
                     //     ),
                     //   ),
                     //       child: Center(
                     //         child: Icon(Icons.add_circle,size: 35,color: Colors.blue,),
                     //       ),
                     // ),
                     // ),
        ],
        );



    }
}