

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:flutter_larning_class/Provider/SingleProvider/provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => sigleprovider(),
      child: MaterialApp(home: providerhomeclass()),
    );
  }
}

class providerhomeclass extends StatefulWidget {
   providerhomeclass({super.key});

  @override
  State<providerhomeclass> createState() => _providerhomeclassState();

}

class _providerhomeclassState extends State<providerhomeclass> {
  @override
  void initState() {
    
    super.initState();
     var ssgleprovider = Provider.of<sigleprovider>(context,listen: false);
  
   Timer.periodic(Duration(seconds: 1), (timer){
    return ssgleprovider.countefuntion();
   });

  }
  @override
  Widget build(BuildContext context) {
    final ssigleprovider = Provider.of<sigleprovider>(context, listen: false);
    print("build");
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                ssigleprovider.countefuntion();
              },
              child: Text("increment"),
            ),
            Container(child: Consumer<sigleprovider>(builder: (context,valu, child){
              return Text(valu.countn.toString());
            })),
            Text("Naiem Hassan Naiem "),
          ],
        ),
      ),
    );
  }
}
