import 'package:flutter/material.dart';

class CounterController extends ChangeNotifier{
  int counter=0;


  increment(){
    counter++;
    print(counter);
    notifyListeners();
  }
  decrement(){
    counter--;
    notifyListeners();

  }
  reset(){
    counter=0;
    notifyListeners();

  }

}