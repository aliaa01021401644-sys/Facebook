import 'package:flutter/material.dart';

class Posts extends StatelessWidget {
  const Posts({super.key});

  @override
  Widget build(BuildContext context) {
return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(backgroundImage: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg')),
        SizedBox(width: 10),
        Icon(Icons.email),
        Spacer(),
        Icon(Icons.more_horiz),
      ],
    ),
    Image.asset('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),
    SizedBox(height: 10),
    Row(
      children: [
        Icon(Icons.favorite),
        SizedBox(width: 10),
        Icon(Icons.share),
        Spacer(),
        Icon(Icons.more_horiz),
      ],
    ),
    ],
    );
  }
  }

//     var Size = MediaQuery.sizeOf(context);
//     return Expanded(
//       child: Column(
//         children: [
//           ListTile(
//       leading: CircleAvatar(backgroundImage: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),
//           ),
//             title: Text("hgff"),
//             trailing: IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz)),
//
//           ),
//            Expanded(child: Image.asset('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg',fit: BoxFit.cover,width: double.infinity,height: Size.height*0.3)),
//           Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//
//           child: Row(
//             children: [
//               IconButton(onPressed: (){}, icon: Icon(Icons.favorite)),
//               Icon(Icons.share),
//               Spacer(),
//               Icon(Icons.email),
//             ],
//           ),
//           ),
//
//         ],
//       ),
//     );
//   }
// }
