import 'package:flutter/material.dart';

class MultiProvider1 with ChangeNotifier{
  double _valu = 1.0; 
  double get valu => _valu; 
  void change(v){
    _valu = v; 
    notifyListeners();
  }


}