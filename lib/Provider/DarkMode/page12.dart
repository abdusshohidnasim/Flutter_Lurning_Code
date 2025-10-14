import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'Provider.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context)=>ThemChanger()),
      ChangeNotifierProvider(create: (context)=>ThemChanger())
    ],
        child: Builder(builder: (context){
          final themChangerModel = Provider.of<ThemChanger>(context);
          return MaterialApp(

            themeMode:themChangerModel.thimemode,

            theme: ThemeData(

              brightness: Brightness.light,
              primaryColor: Colors.red,
              primarySwatch: Colors.red,

            ),
            darkTheme: ThemeData(
                brightness: Brightness.dark,
                primarySwatch: Colors.red,
                primaryColor: Colors.amber
            ),
            home: DarkThim(

            ),);},)
    );
  }
}

class DarkThim extends StatefulWidget {
  const DarkThim({super.key});

  @override
  State<DarkThim> createState() => _DarkThimState();
}

class _DarkThimState extends State<DarkThim> {
  @override
  Widget build(BuildContext context) {
    ThemChanger themChangerModel = Provider.of<ThemChanger>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Change Mode")),
      body: Column(
        children: [
          RadioListTile<ThemeMode>(
            title: Text("Light Mode"),
            value: ThemeMode.light,
            groupValue: themChangerModel.thimemode,
            onChanged: (thimeMod){
              if(thimeMod != null){themChangerModel.setMode(thimeMod);}
            },
          ),
          RadioListTile<ThemeMode>(
            title: Text("Darl Mode"),
            value: ThemeMode.dark,
            groupValue: themChangerModel.thimemode,
            onChanged: (thimeMod){
              if(thimeMod != null){themChangerModel.setMode(thimeMod);}
            },
          ),
        ],
      ),
    );
  }
}
