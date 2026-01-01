import 'package:api_test_statemanagement/res/theme/dark_theme.dart';
import 'package:api_test_statemanagement/res/theme/ligth_theme.dart';
import 'package:flutter/material.dart';

class ThemeController extends ChangeNotifier{
  var theme = lightTheme;

  void settheme(){
    if(theme==lightTheme){
      theme = darkTheme;
    }else{
      theme=lightTheme;
    }
    notifyListeners();
  }
}