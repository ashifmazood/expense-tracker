import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker/Auth%20provider/provider.dart' show AuthProvider;
import 'package:expense_tracker/Auth%20provider/user_model.dart';
import 'package:expense_tracker/sigin.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SigUp extends StatefulWidget {
  const SigUp({super.key});

  @override
  State<SigUp> createState() => _SigUpState();
}

class _SigUpState extends State<SigUp> {
   TextEditingController _usernamecontroller =TextEditingController();
  TextEditingController _emailIDcontroller =TextEditingController();
  TextEditingController _paswordcontroller =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, state, child) => 
       Scaffold(
      body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Center(child: Text("Sign up",style: TextStyle(color: Colors.black,fontSize: 50),)),
                SizedBox(height:50 ,),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "user name",
                    border: OutlineInputBorder(borderSide: BorderSide(color: Colors.black))
                  ),
                  controller: _usernamecontroller,
                ),
      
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
                  controller: _paswordcontroller,
                ),
                  
                   SizedBox(height:50 ,),
                InkWell(
                  onTap: () async {
            
                    state.emailSignUP(UserModel(
                      email: _emailIDcontroller.text, 
                      password: _paswordcontroller.text,
                     name: _usernamecontroller.text, 
                      createdAt: Timestamp.now()));
                    _emailIDcontroller.clear();
                    _paswordcontroller.clear();
                    _usernamecontroller.clear();
      
                 await   Navigator.push(context, MaterialPageRoute(builder: (context) =>Sigin(),));
                  },
                  child: Container(
                    height: 50,
                    width: 100,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.grey),
                    child: Text("SignUp",style: TextStyle(fontSize: 30,color: Colors.black),),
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