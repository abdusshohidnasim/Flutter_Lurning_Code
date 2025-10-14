import 'package:flutter/material.dart';
// aita user korla malti providr use korta hoba ba intitial kora deata hoba main Funtin a
// provider class o create o korta hoba na


class Test extends StatelessWidget {
  Test({super.key});
  ValueNotifier another_use = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    print("builder");
    return Scaffold(body: Column(
      children: [
        ValueListenableBuilder(valueListenable:another_use , builder: <bool>(context,count ,child){

          return  ElevatedButton(onPressed: (){
            another_use.value = !count;
          }, child: Text(another_use.toString()));
        }),

        Text(another_use.toString())



      ],
    ),);
  }
}