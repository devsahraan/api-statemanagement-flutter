import 'package:flutter/material.dart';

var lightTheme=ThemeData(
  scaffoldBackgroundColor: Colors.white,
shadowColor: const Color.fromARGB(255, 167, 167, 167),
   colorScheme: ColorScheme.dark(
    primary: const Color.fromARGB(255, 216, 216, 216)
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Colors.black,fontSize: 22),
    bodyMedium: TextStyle(color: Colors.black,fontSize: 20),
  )

);