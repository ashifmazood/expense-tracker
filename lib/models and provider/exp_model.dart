import 'package:cloud_firestore/cloud_firestore.dart';

class ExpModel   {

  String title;
  int price;
  String? total;
  String? expID;
  Timestamp createdAt;
  ExpModel({required this.title,required this.price, this.total,required this.createdAt,this.expID});

  Map<String ,dynamic> toMap(){
    return <String , dynamic>{
     "title":title,
     "price":price,
       "total":total,
       "expID":expID,
       "createdAt":createdAt
    };
  }

  factory ExpModel.fromMap(Map<String,dynamic>map){
    return ExpModel(
      title: map ["title"] as String,
     price: map["price"] as int,
     total: map["total"] as String,
     createdAt: map["craetedAt"] as Timestamp
     );
  }
}