import 'package:flutter/material.dart';

var darkTheme=ThemeData(
  scaffoldBackgroundColor: Colors.black,
shadowColor: const Color.fromARGB(255, 228, 228, 228),

  colorScheme: ColorScheme.dark(
    primary: const Color.fromARGB(255, 76, 76, 76)
  ),

   textTheme: TextTheme(
    bodyLarge: TextStyle(color: Colors.white,fontSize: 22),
    bodyMedium: TextStyle(color: Colors.white,fontSize: 20),
  )
);