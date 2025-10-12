import 'package:flutter/cupertino.dart';

class sigleprovider with ChangeNotifier{
  int _conutn = 50; 
  int get countn =>_conutn; 

  void countefuntion (){
    _conutn++; 
    notifyListeners();
  }

}