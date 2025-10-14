import 'package:flutter/material.dart';


import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import 'counter_Cubit.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MultiBlocProvider(providers: [
        BlocProvider(create: (context)=>CounterCubit())
      ], child: Myhome()

      ),



    );
  }
}


class Myhome extends StatelessWidget {
  const Myhome({super.key});

  @override
  Widget build(BuildContext context) {
    final Counter= context.read<CounterCubit>();
    return Scaffold(body: Center(
      child: Column(
        children: [
          BlocBuilder<CounterCubit,int>(builder: (context,count){
            return Text("counteg valu ${count}",style: TextStyle(fontSize: 30),);
          }),
          ElevatedButton(onPressed: (){

            Counter.increment();
          }, child: Text("incremant")),
          ElevatedButton(onPressed: (){
            Counter.Decrement();
          }, child: Text("decremant")),

        ],
      ),
    ),);
  }
}
