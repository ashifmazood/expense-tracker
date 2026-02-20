import 'package:expense_tracker/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Auth provider/provider.dart' hide AuthProvider;
import 'package:expense_tracker/Auth provider/user_model.dart';
import 'package:expense_tracker/Auth provider/provider.dart';

//import 'package:expense_tracker/Auth provider/user_model.dart';

class Sigin extends StatefulWidget {
  const Sigin({super.key});

  @override
  State<Sigin> createState() => _SiginState();
}

class _SiginState extends State<Sigin> {
   TextEditingController _emailIDcontroller =TextEditingController();
  TextEditingController _passwordcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder:(context, State, child) => 
       Scaffold(
         body:   Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Center(child: Text("Sign In",style: TextStyle(color: Colors.black,fontSize: 50),)),
                    SizedBox(height:50 ,),
          
                     TextFormField(
                      decoration: InputDecoration(
                        hintText: "Email ID",
                        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.black))
                      ),
                      controller: _emailIDcontroller,
                    ),
                      
                     TextFormField(
                      decoration: InputDecoration(
                        hintText: "password",
                        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.black))
                      ),
                      controller: _passwordcontroller,
                    ),
                      
                       SizedBox(height:100 ,),
                    InkWell(
                      onTap: () async {
                         State.emailSignin (
                          
                        _emailIDcontroller.text,
                           _passwordcontroller.text);
                        _emailIDcontroller.clear();
                        _passwordcontroller.clear();
                        

                       await Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                      },
                      child: Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.grey),
                        child: Center(child: Text("SignIN",style: TextStyle(fontSize: 20,color: Colors.black),)),
                      ),
                    ),
                    SizedBox(height:50 ,),
                  ],
                      
                      
                  
                ),
        ),
        
      ),
    );
  }
}