
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expense_tracker/models%20and%20provider/exp_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class ExpProvider extends ChangeNotifier{
  final firebase = FirebaseFirestore.instance.collection("EXPENSE TRACKER");
  final totalCollection = FirebaseFirestore.instance.collection("total").doc("total");

  List<ExpModel> Allexp =[];
  int total = 0;
  
  Future <void> addexp(ExpModel exp_model) async {
    try{
      final id = firebase.doc().id;
      final expRef = firebase.doc(id);
      await expRef.set(exp_model.toMap());
      exp_model.expID=id;

      total = total + exp_model.price;
      log("Add new succussfully with id $id");
    }catch (e){
      log("Errror while Adding new Expence $e");
    }
  }

  Future<void>getexp() async {
    try{
      Allexp.clear();
      final doc_collection= await firebase.get();
      final expense =doc_collection.docs.map((doc) =>ExpModel.fromMap(doc.data()) ).toList();
      Allexp.addAll(expense);
      log("getted${expense.length}getted");
      notifyListeners();
    }catch (e){
      log("Error while getting expense${e.toString()}");
    }
  }
  Future<void> delete(String expID ) async {
    try{
      await firebase.doc(expID).delete();
      
      log("delet expID $expID");
      getexp();
    }catch (e){
      log("error while delete ${e.toString()}");
    }
  }
  Future<dynamic> updateexp(ExpModel exp_model) async {
    try{
    log("update expense...");
    await firebase.doc(exp_model.expID).update(exp_model.toMap());
    log("expense update succcussfully:${exp_model.expID}");
  }catch(e){
    log("Error while updating expense ${e.toString()}");
  }
  }
}


