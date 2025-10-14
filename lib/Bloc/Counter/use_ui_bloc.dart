import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Bloc.dart';
import 'Event.dart';
import 'State.dart';
void main(){
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MultiBlocProvider(providers: [
        BlocProvider(create: (context)=>CounterBloc()),
      ], child: MyHome()),
    );
  }
}
class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    final BolcModel = context.read<CounterBloc>();
    return Scaffold(
      body: Column(
        children: [
          BlocBuilder<CounterBloc,CounteSate>(builder: (context,Counter){
            return Text(Counter.countervalu.toString());
          }),


          ElevatedButton(onPressed: (){
            BolcModel.add(Increment());


          }, child: Text("Incremant")),
          ElevatedButton(onPressed: (){
            BolcModel.add(Decrement());
          }, child: Text("Decremant")),
        ],
      ),

    );
  }
}