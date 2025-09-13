import 'package:flutter/material.dart';
import 'package:untitled32/HomeScreen.dart';
import 'package:untitled32/colorsmanager/ColorsManager.dart';
import 'package:untitled32/routesManager/routesManager.dart';
import 'HomeScreen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObscurePassword=true;
  final _formkey=GlobalKey<FormState>();
final TextEditingController password=TextEditingController();
  @override
  Widget build(BuildContext context) {
    double ScreenWidth=MediaQuery.of(context).size.width;
    double Screenhight=MediaQuery.of(context).size.height;
    return Scaffold(
resizeToAvoidBottomInset: false,
body:
   Center(
  
    child: Padding(
      padding: const EdgeInsets.all(40),
      child:Form(
        key: _formkey,
  
  
        child: Column(
        
          
            
                children: [

                        
                Icon(Icons.facebook,color: ColorsManager.blue,weight: 20,size: 100,),

                TextField(
                  onChanged: (input){
                        
                  },
                  cursorColor: Colors.amber,
                  style: TextStyle(fontSize: 18,color: ColorsManager.Gray,fontWeight: FontWeight.w400),
                  decoration: InputDecoration(
                    labelText: "Enter name or phone",
                    labelStyle: TextStyle(fontSize: 21,fontWeight: FontWeight.bold),
                        
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: ColorsManager.Gray,width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: ColorsManager.blue,width: 2),
                    ),
                  ),
                  
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: password,
                  onChanged: (input){
                        
                  },
                        
                  cursorColor: Colors.amber,
                  style: TextStyle(fontSize: 18,color: ColorsManager.Gray,fontWeight: FontWeight.w400),
                  obscureText: isObscurePassword,
                  decoration: InputDecoration(
                        
                    labelText: "password",
                        
                    labelStyle: TextStyle(fontSize: 21,fontWeight: FontWeight.bold),
                        
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: ColorsManager.Gray,width: 1),
                    ),
                        
                        
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: ColorsManager.blue,width: 2),

                    ),
                      errorBorder: OutlineInputBorder(

                      ),
                        
                        
                suffixIcon: IconButton(onPressed: (){
                  setState(() {
                     isObscurePassword=!isObscurePassword;
                     });
                        
                },
                        
                  icon:Icon(isObscurePassword?Icons.visibility_off:Icons.visibility),
                ),
                        
                        
                        
                //     suffixIcon: IconButton(onPressed: (){
                // setState(() {
                // obscurePassword=!obscurePassword;
                // });
                // },
                  ),
                  validator: (value){
                    if(value==null||value.isEmpty){
                      return "password required";
                    }else if(!value.contains(RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$'))){
                      return "Passward must at least 6 character";
                    }
                    return null;
                  }
                        
                ),
                // ElevatedButton(onPressed: (){
                //             Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>HomeScreen()));
                // },
                        SizedBox(height: 20),
                    ElevatedButton(
                        
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          minimumSize: Size(320,45)),
                        
                      onPressed:() {
                        if (_formkey.currentState!.validate()) {
                          //ScaffoldMessenger.of(context).showSnackBar(
                          //SnackBar(content: Text("true password")),
                          //);
                        
                        
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => HomeScreen()));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("true password")),
                          );
                        }
                      },
                      child: Text("Login",style: TextStyle(fontSize: 18,color: ColorsManager.white)),
                    ),
                    SizedBox(height: 10),
                    //textbutton
                TextButton(onPressed: (){}, child: Text("Forgetten password?",style: TextStyle(color: ColorsManager.Gray,fontSize: 24),)),
                    SizedBox(height: 60),
                        OutlinedButton(
                        
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: ColorsManager.blue,width: 1.5),
                          padding: EdgeInsets.symmetric(vertical: 16,horizontal: 90),
                          shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: (){}, child: Text("create account",style: TextStyle(color: ColorsManager.blue,fontSize: 20),)),

                        

                           Column(
                          children: [
                          
                            Text("from",style: TextStyle(fontSize: 24,color: ColorsManager.Gray),),
                           // SizedBox(height: 1),
                            Image.asset('assets/images/Meta Logo.png',width: 80,height: 80,),
                          SizedBox(height: 20),
                          ]
                          ),


                 // child: Container(
                 //     color: ColorsManager.blue,
                 //     child: Text("Login",style: TextStyle(color: ColorsManager.white),)))
                ],
              ),
            
        
        
        ),
      ),
  
      ),
    




    );

  }
}
//icon: Icon(obscurePassword?Icons.visibility_off:Icons.visibility),