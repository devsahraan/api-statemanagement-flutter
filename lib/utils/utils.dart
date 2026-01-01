import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
class Utils {

  void showMessage(message){

    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0
    );

  }
  void showErrorMessage(message){

    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        webBgColor :"linear-gradient(center, #ff0000, ##ff0000)",
        textColor: Colors.white,
        fontSize: 16.0
    );

  }
}