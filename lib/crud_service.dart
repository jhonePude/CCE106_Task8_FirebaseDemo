
import 'package:cloud_firestore/cloud_firestore.dart';

class CrudeService {
  final CollectionReference items =
  FirebaseFirestore.instance.collection('items');

  //Create 
  Future<void> addItem(String name, int quantity){
    return items.add({
      'name': name,
      'quantity': quantity,
      'createdAt': Timestamp.now(),
    });
  }

  //READ
  Stream<QuerySnapshot> getItems(){
    return items.orderBy('createdAt', descending: true).snapshots();
  }
  
  //UPDATE
  Future<void> updateItem(String id, String name, int quantity) async {
    await items.doc(id).update({
      'name': name,
      'quantity': quantity,
    });
  }
  //Delete
  Future<void> deleteItem(String id){
    return items.doc(id).delete();
  }
}