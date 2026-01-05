import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Firebasedataface extends StatefulWidget {
  const Firebasedataface({super.key});

  @override
  State<Firebasedataface> createState() => _FirebasedatafaceState();
}

class _FirebasedatafaceState extends State<Firebasedataface> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: StreamBuilder(stream:FirebaseFirestore.instance.collection("test").snapshots() , builder:(context,snapshot){
        if (snapshot.hasError) {
          return Center(child: Text("Something went wrong"));
        }

        // 2️⃣ Loading check
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        // 3️⃣ Data empty check
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text("No data found"));
        }
        return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context,index){
              final Data = snapshot.data!.docs[index]; 
          return ListTile(title: Text("${Data["name"] ?? "N/A"}"),);
        });
      } ),
    );
  }
}
