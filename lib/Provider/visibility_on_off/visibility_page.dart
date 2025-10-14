import 'package:flutter/material.dart';

import 'package:flutter_larning_class/Provider/visibility_on_off/visibility_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => Providericon())],
      child: Myapp(),
    ),
  );
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Providericon por = Provider.of<Providericon>(context, listen: true);

    return Scaffold(
      body: Column(
        children: [
          Consumer<Providericon>(
            builder: (context, valu, child) => TextField(
              decoration: InputDecoration(
                hintText: "Password",
                prefix: InkWell(
                  onTap: () {
                    valu.setbool(!valu.i);
                  },
                  child:valu.i? Icon(Icons.visibility):Icon(Icons.visibility_off),
                ),
              ),
              obscureText: valu.i,
            ),
          ),
        ],
      ),
    );
  }
}
