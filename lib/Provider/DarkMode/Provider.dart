import 'package:flutter/material.dart';

class ThemChanger with ChangeNotifier{
  ThemeMode _thimemode = ThemeMode.dark;
  ThemeMode get thimemode =>_thimemode;
  void setMode (ThemeMode thimeMode){
    _thimemode = thimeMode;
    notifyListeners();

  }



}