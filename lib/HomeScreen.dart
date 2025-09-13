import 'package:flutter/material.dart';
import 'package:untitled32/StoryItem.dart';
import 'package:untitled32/colorsmanager/ColorsManager.dart';
import 'package:untitled32/createStory.dart';
import 'package:untitled32/customStory.dart';
import 'package:untitled32/extention/Extention.dart';
import 'package:untitled32/postScreen.dart';
import 'package:untitled32/posts.dart';
import 'StoryItem.dart';
import 'StoryScreen.dart';
import 'package:untitled32/extention/Extention.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return
      DefaultTabController(length: 5,
        child: Scaffold(
            appBar: AppBar(
              actions: [

                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: ColorsManager.black,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.add, color: ColorsManager.white, size: 24,),
                ),


                SizedBox(width: 20),
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: ColorsManager.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.search, color: ColorsManager.black, size: 30,),
                ),
                SizedBox(width: 20),
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: ColorsManager.black,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.messenger, color: ColorsManager.white, size: 24,),
                ),


              ],

              bottom: TabBar(labelColor: Colors.blue,

                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(icon: Icon(Icons.home)),
                  Tab(icon: Icon(Icons.mail)),
                  Tab(icon: Icon(Icons.person)),
                  Tab(icon: Icon(Icons.notifications)),
                  Tab(icon: Icon(Icons.menu)),

                ],

              ),

              title: Row(
                children: [
                  Image.asset(
                    'assets/images/Facebook.png', width: 90, height: 90,),

                ],

              ),


            ),

            body:

               CustomScrollView(
                 slivers: [
                   SliverToBoxAdapter(

                 child: Column(

                  children: [
                    Row(

                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(
                              'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),
                        ),
                        SizedBox(width: 10),
                        Text("Whats your mind", style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w500),),
                        Spacer(),
                        Icon(Icons.email, color: Colors.green,)
                      ],
                    ),
                        Divider(),
        ],
      ),

    ),

SliverToBoxAdapter(
    child:

                    //SizedBox(height: 20),

                    SizedBox(
                      height: context.getheight * 0.18,


                      child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          separatorBuilder: (context, index) => SizedBox(width: 10),
                          scrollDirection: Axis.horizontal,
                          itemCount: 10,
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return Createstory();
                            } else {
                              return
                                Storyitem();
                            }
                          }
                      ),
                    ),
                    //Divider(),

),
                    SliverToBoxAdapter(
                      child: Divider(),
                    ),
                    // Posts(),
                    // Expanded(
                    //child:
                    //         SizedBox(height: 5),


                   SliverList(delegate: SliverChildBuilderDelegate((context,index)=>Posts(),
                   childCount: 10
                   ),

    ),
    ],
    )

    )
    );
  }
}

//                    Expanded(
//                       child: ListView.separated(
//                           shrinkWrap: true,
//                          // physics: NeverScrollableScrollPhysics(),
//                           padding: EdgeInsets.zero,
//                           separatorBuilder: (context, index) => Divider(),
//
//                           itemCount: 10,
//                           itemBuilder: (context, index) {
//                             return
//
//                               Posts();
//                             //
//
//
//                           }
//                       ),
//                     ),
//                   ],
//                                ),
//                ),
//
//
//       );
//   }
// }

    // SizedBox(
    //   height: context.getheight*0.18,
    //   child:ListView.separated(
    //     separatorBuilder: (context,index)=>SizedBox(width: 10),
    //     scrollDirection: Axis.horizontal,
    //     itemBuilder: (context,index)=>Storyitem(),
    //     itemCount: 50,


    //  SingleChildScrollView(
    // scrollDirection: Axis.horizontal,
    // child:
    // Row(

//      children: [
    //   Column(
    //     children: [
    //     Expanded(
    //
    //       child: Container(
    //
    //         decoration: BoxDecoration(
    //           image: DecorationImage(image: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),fit: BoxFit.cover),
    //         ),
    //       ),
    //     ),
    //   //
    //     Expanded(
    //
    //       child: Container(
    //         //height: 150,
    //         //width: 150,
    //         decoration: BoxDecoration(
    //           color: Colors.white,
    //          // image: DecorationImage(image: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),fit: BoxFit.cover),
    //         ),
    //       ),
    //     ),
//Text("ffff"),


    //Createstory(image: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),
    //  SizedBox(width: 10),
    //    Customstory(imagepath: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', circleavtar: 'assets/images/Facebook.png'),
    //  SizedBox(width: 10),
    //    Customstory(imagepath: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', circleavtar: 'assets/images/Facebook.png'),
    //    SizedBox(width: 10),
    //    Customstory(imagepath: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', circleavtar: 'assets/images/Facebook.png'),
    //    SizedBox(width: 10),
    //  ],
    // ),
    //  //  Customstory(imagepath: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', circleavtar: 'assets/images/Facebook.png'),
    //  SizedBox(width: 10),
    //  Customstory(imagepath: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', circleavtar: 'assets/images/Facebook.png'),
    //
    //
    //        Container(
    //          margin: EdgeInsets.all(16),
    //          color: Colors.red,
    //          height: 200,
    //      width: 150,
    //        ),
    // SizedBox(width: 10),
    //     Stack(
    //       children: [
    //
    //
    //        Container(
    //
    //         decoration: BoxDecoration(
    //           image: DecorationImage(image: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),fit: BoxFit.cover),
    //         ),
    //         //color: Colors.red,
    //         height: 200,
    //         width: 150,
    //       ),
    //         Positioned(
    //             top: 15,
    //             left: 15,
    //             child: CircleAvatar(radius: 30,backgroundColor: Colors.white,backgroundImage: AssetImage('assets/images/Facebook.png'),))
    //       ],
    //     ),
    //     SizedBox(width: 10),
    //     Container(
    //       color: Colors.red,
    //       height: 200,
    //       width: 150,
    //     ),
    //     SizedBox(width: 10),
    //     Container(
    //       color: Colors.blue,
    //       height: 200,
    //       width: 150,
    //     ),

    // child:  ListView(
    //   shrinkWrap: true,
    //    scrollDirection: Axis.horizontal,
    //    children: [
    //
    //   // padding: EdgeInsets.symmetric(horizontal: 5),
    //    //child:
    //    Column(
    //      children: [
    //        Expanded(
    //          flex:2,
    //            child: Container(
    //
    //          decoration: BoxDecoration(
    //            image: DecorationImage(image: AssetImage('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),fit: BoxFit.cover),
    //            borderRadius: BorderRadius.only(
    //              topLeft: Radius.circular(15),
    //              topRight: Radius.circular(15),
    //
    //            ),
    //            //color: Colors.red
    //          ),
    //        ),
    //        ),
    //        Expanded(
    //            flex: 1,
    //            child: Container(
    //          decoration: BoxDecoration(
    //            color: Colors.red,
    //            borderRadius: BorderRadius.only(
    //              bottomLeft: Radius.circular(15),
    //              bottomRight: Radius.circular(15),
    //            ),
    //          ),
    //              child: Center(
    //                child: Icon(Icons.add_circle,size: 35,color: Colors.blue,),
    //              ),
    //        ),
    //        ),
    //      ],
    //    ),
    //

    // ),
    //
    //  Divider(),
    //  Row(
    // children: [
    //   Icon(Icons.add),
    // ],
    //  ),
    //
    //  Expanded(child: ListView.builder(
    // //physics: NeverScrollableScrollPhysics(),
    //   shrinkWrap: true,
    //   itemCount: 5,
    //   itemBuilder: (context,index){
    //     return Column(
    //       children: [
    //             Image.asset('assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg'),
    //           ],
    //
    //         );
    //
    //
    //
    //
    // }),
    //  ),
    // Row(
    //   children: [
    //     Icon(Icons.favorite),
    //     SizedBox(width: 10),
    //     Icon(Icons.comment),
    //     SizedBox(width: 10),
    //     Icon(Icons.link),
    //   ],
    // ),
    //
    //


    //         body: Center(
    //
    //           child:SingleChildScrollView(
    //             scrollDirection: Axis.horizontal,
    //             child: Column(
    //             children: [
    //               SizedBox(height: 0.18),
    //
    //             Row(
    //               children: [
    //                 StoryScreen(storyImage: "assets/images/Meta Logo.png", userImage: 'assets/images/Meta Logo.png', username: "Aliaa"),
    //
    //                 StoryScreen(storyImage: "assets/images/Meta Logo.png", userImage: 'assets/images/Meta Logo.png', username: "Aliaa"),
    //
    //                 StoryScreen(storyImage: "assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg", userImage: 'assets/images/IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', username: "Aliaa"),
    //
    //                 StoryScreen(storyImage: "assets/images/Meta Logo.png", userImage: 'assets/images/Meta Logo.png', username: "Aliaa"),
    //                 StoryScreen(storyImage: "assets/images/Meta Logo.png", userImage: 'assets/images/Meta Logo.png', username: "Aliaa"),
    //                 StoryScreen(storyImage: "assets/images/Meta Logo.png", userImage: 'assets/images/Meta Logo.png', username: "Aliaa"),
    //
    //               ],
    //                     ),
    //                          SizedBox(height: 20),
    // Expanded(
    //
    //   child: Container(
    //     //margin: EdgeInsets.all(10),
    //     width: 600,
    //
    //     decoration: BoxDecoration(
    //       color: ColorsManager.blue,
    //
    //     ),
    //     child: Row(
    //       children: [
    //         Icon(Icons.more),
    //       ],
    //     ),
    //   ),
    // ),
    // SizedBox(height: 10),
    // Expanded(
    //   child: Container(
    //     //margin: EdgeInsets.all(10),
    //     width: 600,
    //
    //     decoration: BoxDecoration(
    //       color: ColorsManager.blue,
    //
    //     ),
    //     child: Row(
    //       children: [
    //         Icon(Icons.more),
    //       ],
    //     ),
    //   ),
    // )
    //
    //   ],
    //
    // ),
    //
    //
    //
    //
    //            )
    //             // Expanded(child:
    //             //             ListView.separated(
    //             //               itemCount: 20,
    //             //               padding: EdgeInsets.zero,
    //             //               physics: NeverScrollableScrollPhysics(),
    //             //               shrinkWrap: true,
    //             //               separatorBuilder: (context,index)=>Divider(thickness: 1,color: Colors.white,indent: 20,endIndent: 20,),
    //             //               itemBuilder: (context,index) =>PostScreen(userimage: 'IMG_٢٠٢٤٠٧١٣_١٢٤٣٥٧.jpg', userpost:'uuuu')
    //             //
    //             //             ),
    //             // ),
    //
    //
    //
    //
    //             ),
    //    ],
    //
    //   ),
    //
    //
    //
    //     )
    //
    //   );
    //
    //
    //
    // }
//}
