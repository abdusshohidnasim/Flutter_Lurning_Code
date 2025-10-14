import 'package:flutter/material.dart';

class Providericon with ChangeNotifier{
  bool _i = true;
  bool get i =>_i;
  void setbool (bool i){
    _i =i;
    notifyListeners();
  }
}