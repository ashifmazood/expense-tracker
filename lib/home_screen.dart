import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker/dtpassing_screen.dart';
import 'package:expense_tracker/models%20and%20provider/exp_model.dart';
import 'package:expense_tracker/models%20and%20provider/exp_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController _expensecontroller =TextEditingController();
  TextEditingController _pricecontroller =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: InkWell(
        onTap: () {
          showDialog(context: context, builder: (context) => AlertDialog(
            title: Center(child: Text("Addnew",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),)),
            content:Consumer<ExpProvider>(
              builder: (context, stste, child) => 
               Column(
                children: [
              
               TextFormField(
                decoration: InputDecoration(
                  hintText: "TITLE",
                  border: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey,width: 3),
                  borderRadius: BorderRadius.circular(10)
                  )
                ),
                controller: _expensecontroller,
              ),
                        SizedBox(height: 50,),
               TextFormField(
                decoration: InputDecoration(
                  hintText: "Amount",
                  border: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey,width: 3),
                  borderRadius: BorderRadius.circular(10)
                  )
                ),
                controller: _pricecontroller,
              ),
               SizedBox(height: 50,),
                InkWell(
                  onTap: () async {
                    if(_expensecontroller.text.isNotEmpty&&_pricecontroller.text.isNotEmpty){
                      ExpModel expenses = ExpModel(
                        title: _expensecontroller.text,
                         price: int.parse(_pricecontroller.text),
                           createdAt: Timestamp.now(),
                           );
                           await stste.addexp(expenses);
                    }
                     _expensecontroller.clear();
                     _pricecontroller.clear();
                     Navigator.pop(context);
                  },
                  child: Container(
                              height: 30,
                              width: 100,
                              decoration: BoxDecoration(color: Colors.black,borderRadius: BorderRadius.circular(10)),
                              child: Center(child: Text("Save",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w700),))),
                ),
                        
                ],
              ),
            ),

             actions: [
          TextButton(onPressed: () {
            Navigator.pop(context);
          }, child: Text('Cancel')),
             ]
          ),);
        },
        child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(color: Colors.blue,borderRadius: BorderRadius.circular(15)),
          child: Center(child: Icon(Icons.add,color: Colors.black,size: 30,)),
        ),
      ),
      body: Consumer<ExpProvider>(
        builder: (context, state, child) => 
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Hello User",style: TextStyle(color: Colors.grey,fontSize: 20,fontWeight: FontWeight.w500),),
                  InkWell(
                    onTap: () {
                      
                    },
                    child: Text("Clear",style: TextStyle(color: Colors.red,fontSize: 18,fontWeight: FontWeight.w600),))
                ],
              ),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey)
                  ),
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search,color: Colors.grey,size: 20,),
                ),
              ),
        
              Divider(color: Colors.black,thickness: 1,),
        
              Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.red,width: 2)),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("TOTAL",style: TextStyle(color:Colors.redAccent,fontSize: 20,fontWeight: FontWeight.w500),),
                          Row(
                            children: [
                              Text("\$",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                              Text(state.total.toString(),style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),

                            ],
                          )
                        ],
                      ),
                    ),
                  ),
              ),

              InkWell(
                onTap: () async {
                  await state.getexp();
                },
                child: Container(
                  height: 40,
                  width: 100,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),border: Border.all(color: Colors.black),
                  
                  ),
                  child: Center(child: Text("Get data",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.w600),))
                ),
              ),
        
              Expanded(
                child: ListView.separated(
                  itemCount: state.Allexp.length,
                  itemBuilder: (context, index) {
                    final data = state.Allexp[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => DtpassingScreen(show: data,),));
                      },
                      child: Container(
                        
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(borderRadius:BorderRadius.circular(10),
                        gradient: LinearGradient(colors: [
                          Colors.red,
                          Colors.yellow
                        ])
                         ),
                         child: 
                         Padding(
                           padding: const EdgeInsets.all(10),
                           child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                               Text(data.title,style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                                 Text("\$",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                                  Text(data.price.toString(),style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                            ],
                           ),
                         ),
                      ),
                    );
                  }, 
                  separatorBuilder:(context, index) {
                    return SizedBox(height: 15,);
                  }, ),
              )
            ],
          ),
        ),
      ),
    );
  }
}