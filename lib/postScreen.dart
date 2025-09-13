import 'package:flutter/material.dart';

class PostScreen extends StatelessWidget {
 // final String userimage;
  //final String userpost;
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),
    ),
            title: Text("hgff"),
            trailing: IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz)),

          ),
          Expanded(child: Image.asset('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg',fit: BoxFit.cover,width: double.infinity,)),
          Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          child: Row(
            children: [
              IconButton(onPressed: (){}, icon: Icon(Icons.favorite)),
            ],
          ),
          ),
        ],
      ),
    );
  }
}
