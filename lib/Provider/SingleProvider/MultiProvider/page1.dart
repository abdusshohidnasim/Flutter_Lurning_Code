import 'package:flutter/material.dart';
import 'package:flutter_larning_class/Larning_projecet/counterApp.dart';
import 'package:flutter_larning_class/Provider/SingleProvider/MultiProvider/provider.dart';
import 'package:provider/provider.dart';

void main(List<String> args) {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MultiProvider1()),
      ],
      child: MaterialApp(home: oneexample()),
    );
  }
}

class oneexample extends StatefulWidget {
  const oneexample({super.key});

  @override
  State<oneexample> createState() => onexample1State();
}

class onexample1State extends State<oneexample> {
  @override
  Widget build(BuildContext context) {
    final example1provider = Provider.of<MultiProvider1>(context);
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 20,
            width: double.infinity,
            child: Consumer<MultiProvider1>(
              builder: (context, example1providerModel, child) =>
                  Slider(
                    max: 1,
                    min: 0,
                    value:example1providerModel.valu, onChanged: (v) {
                      example1providerModel.change(v);
                    }),
            ),
          ),
          Expanded(
            child: Consumer<MultiProvider1>(
              builder: (context, example1providerModel, child) => Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(example1providerModel.valu),
                ),
              ),
            ),
          ),

          Expanded(
            child: Consumer<MultiProvider1>(
              builder: (context, example1providerModel, child) => Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(example1providerModel.valu),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
