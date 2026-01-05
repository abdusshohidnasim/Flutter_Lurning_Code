import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Fluttertofirebasedataadd extends StatelessWidget {
   Fluttertofirebasedataadd({super.key});
  Future Sentdata ()async {
    final db = FirebaseFirestore.instance.collection("user").add({
      "nm":"Naiem"
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: ElevatedButton(onPressed: Sentdata, child: Text("naiem"))),

    );
  }
}
