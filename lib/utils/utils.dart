import 'dart:ffi';

import 'package:flutter/material.dart';

class CustomThemeColors {
  get primaryColor => const Color.fromARGB(255, 17, 48, 101);
  get highlightColor => Colors.amberAccent;
  get backgroundMutedColor => Colors.grey.shade200;
}

const customTheme = CustomThemeColors;

ThemeData lightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 17, 48, 101),
      foregroundColor: Colors.amberAccent,
      iconTheme: IconThemeData(color: Colors.amberAccent),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.white,
      textTheme: ButtonTextTheme.primary,
    ),
    colorScheme: const ColorScheme.light(
      //surface: Color.fromRGBO(0, 0, 0, 1),
      primary: Color.fromARGB(255, 17, 48, 101),
      secondary: Colors.amberAccent,
      tertiary: Color.fromRGBO(238, 238, 238, 1)   
    ),  
  );
}


ThemeData customDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.teal,
    colorScheme: const ColorScheme.dark(
      surface: Colors.black,
    ),
    
    scaffoldBackgroundColor: Colors.grey[800],
    textTheme: const TextTheme(
     
    ),
    appBarTheme: const AppBarTheme(
      color: Colors.black,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.teal,
      textTheme: ButtonTextTheme.primary,
    ),
  );
}

ThemeData darkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromRGBO(66, 66, 66, 1),
      foregroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.white,
      textTheme: ButtonTextTheme.primary,
    ),
    colorScheme: const ColorScheme.dark(
      surface: Color.fromRGBO(0, 0, 0, 1),
      primary: Color.fromRGBO(66, 66, 66, 1),
      secondary:Color.fromRGBO(150, 147, 147, 1),
      tertiary: Colors.white   
    ),  
  );
}

