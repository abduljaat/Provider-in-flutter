import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier{
  int _count=0;

int get count => _count;

void increment(){
  _count++;
  notifyListeners();
}

void decrement(){
  if(_count>=0){
    _count--;
  notifyListeners();
  }
  
}

}

//color Class
class ColorProvider extends ChangeNotifier{

  double _value =0.5;

  double get value => _value;

  void update(double newValue){
    _value=newValue;
    notifyListeners();
  }
  Color get currentColor => Color.lerp(Colors.red, Colors.green, _value)!;

}