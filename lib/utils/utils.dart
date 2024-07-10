import 'package:google_fonts/google_fonts.dart';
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
      primaryColor: const Color.fromRGBO(255, 255, 255, 1),
      colorScheme: const ColorScheme.light(
        surface: Color.fromRGBO(238, 238, 238, 1),
        primary: Color.fromARGB(255, 17, 48, 101),
        secondary: Colors.amberAccent,
        tertiary: Color.fromRGBO(229, 235, 240, 1),
      ),
      appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 17, 48, 101),
          foregroundColor: Colors.amberAccent,
          iconTheme: const IconThemeData(color: Colors.amberAccent),
          titleTextStyle: GoogleFonts.aBeeZee(
            color: Colors.amberAccent,
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
          )),
      buttonTheme: const ButtonThemeData(
        buttonColor: Colors.white,
        textTheme: ButtonTextTheme.primary,
      ),
      switchTheme: SwitchThemeData(
        thumbColor:
            WidgetStateProperty.all(const Color.fromRGBO(189, 189, 189, 1)),
      ),
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.aBeeZee(
          color: Colors.amberAccent,
          fontSize: 30.0,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 30.0,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        bodyMedium: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
        bodySmall: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
        labelSmall: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 15.0,
        ),
        labelMedium: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 16.0,
        ),
        labelLarge: GoogleFonts.aBeeZee(
          color: const Color.fromRGBO(237, 11, 11, 1),
          fontSize: 12.0,
        ),
      ));
}

ThemeData darkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color.fromRGBO(0, 0, 0, 1),
    colorScheme: const ColorScheme.dark(
        surface: Color.fromARGB(255, 217, 212, 212),
        primary: Color.fromRGBO(66, 66, 66, 1),
        secondary: Color.fromRGBO(150, 147, 147, 1),
        tertiary: Color.fromARGB(255, 147, 94, 94)),
    appBarTheme: AppBarTheme(
        backgroundColor: const Color.fromRGBO(66, 66, 66, 1),
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 19, 215, 230),
          fontSize: 30.0,
          fontWeight: FontWeight.bold,
        )),
    buttonTheme: const ButtonThemeData(
        buttonColor: Colors.grey, textTheme: ButtonTextTheme.primary),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(const Color.fromRGBO(195, 30, 30, 1)),
    ),
    textTheme: TextTheme(
      headlineLarge: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 19, 215, 230),
        fontSize: 30.0,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 19, 215, 230),
        fontSize: 30.0,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 148, 8, 3),
        fontSize: 25.0,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 23, 170, 50),
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
      ),
      bodySmall: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 112, 9, 88),
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
      ),
      labelSmall: GoogleFonts.aBeeZee(
        color: const Color.fromRGBO(150, 147, 147, 1),
        fontSize: 15.0,
      ),
      labelMedium: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 17, 48, 101),
        fontSize: 16.0,
      ),
      labelLarge: GoogleFonts.aBeeZee(
        color: const Color.fromRGBO(237, 11, 11, 1),
        fontSize: 12.0,
      ),
    ),
  );
}
