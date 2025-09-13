


  import 'package:flutter/material.dart';

class StoryScreen extends StatelessWidget {
  final String storyImage;
  final String userImage;
  final String username;
  const StoryScreen({super.key,required this.storyImage,required this.userImage,required this.username});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(storyImage,width: 100,height: 150,fit: BoxFit.cover),
                ),
                Positioned(
    top: 8,
    left: 8,
    
    child:CircleAvatar(
    radius: 20,
    backgroundImage: AssetImage(userImage),
    ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Text(username,style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500),)
          ],
        )
      ],
    );
  }
}
