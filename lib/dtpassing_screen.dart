import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker/models%20and%20provider/exp_model.dart';
import 'package:expense_tracker/models%20and%20provider/exp_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DtpassingScreen extends StatefulWidget {
  final ExpModel show;
  const DtpassingScreen({super.key, required this.show});

  @override
  State<DtpassingScreen> createState() => _DtpassingScreenState();
}

class _DtpassingScreenState extends State<DtpassingScreen> {
  TextEditingController _expensecontroller =TextEditingController();
  TextEditingController _pricecontroller =TextEditingController();
    @override
  Widget build(BuildContext context) {
    _expensecontroller.text = widget.show.title;
    _pricecontroller.text =widget.show.price.toString();
    return Scaffold(
      body: Consumer<ExpProvider>(
        builder: (context, state, child) => 
         Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Center(child: Text(widget.show.title,style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.w500),)),
            Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("\$",style: TextStyle(color: Colors.blueGrey,fontWeight: FontWeight.w500,fontSize: 30),),
                Text(widget.show.price.toString(),style: TextStyle(color: Colors.blueGrey,fontWeight: FontWeight.w500,fontSize: 30),),
              ],
            ),
            SizedBox(height: MediaQuery.of(context).size.height*0.2,),
          
            InkWell(
              onTap: () async {
                await state.delete(widget.show.expID!);
                Navigator.pop(context);
              },
              child: Container(
                height: 30,
                width: 100,
                decoration: BoxDecoration(color: Colors.red,borderRadius: BorderRadius.circular(10)),
                child: Center(child: Text("Delete",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w700),))),
            ),
            
        
            InkWell(
              onTap: () {
                
              },
              child: InkWell(
                onTap: () {
                   showDialog(context: context, builder: (context) => AlertDialog(
            title: Center(child: Text("update",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),)),
            content:Column(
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
                  
                  ExpModel expens = ExpModel(
                    title: _expensecontroller.text
                  , price: _pricecontroller.hashCode,
                   createdAt: Timestamp.now()
                   );
                   await state.updateexp(expens);
                },
                child: Container(
                            height: 30,
                            width: 100,
                            decoration: BoxDecoration(color: Colors.black,borderRadius: BorderRadius.circular(10)),
                            child: Center(child: Text("Update",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w700),))),
              ),
          
              ],
            ),

             actions: [
          TextButton(onPressed: () {
            Navigator.pop(context);
          }, child: Text('Cancel')),
             ]
          ),);
                },
                child: Container(
                  height: 30,
                  width: 100,
                  decoration: BoxDecoration(color: Colors.black,borderRadius: BorderRadius.circular(10)),
                  child: Center(child: Text("Update",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w700),))),
              ),
            ),
            
            SizedBox(height: 50,), 
        
          ],),
        ),
      ),
    );
  }
}