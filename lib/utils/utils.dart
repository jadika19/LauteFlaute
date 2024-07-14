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
      shadowColor: const Color.fromARGB(255, 17, 48, 101),
      brightness: Brightness.light,
      indicatorColor: Colors.amberAccent,
      primaryColor: const Color.fromRGBO(255, 255, 255, 1),
      cardColor: const Color.fromARGB(255, 17, 48, 101),
      highlightColor: Colors.amberAccent,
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
        buttonColor: Color.fromARGB(255, 17, 48, 101),
        textTheme: ButtonTextTheme.primary,
      ),
      switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.amberAccent;
            }
            return const Color.fromRGBO(189, 189, 189, 1);
          }),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color.fromARGB(255, 235, 235, 235);
            }
            return const Color.fromARGB(255, 243, 243, 243);
          }),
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
        headlineSmall: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 20.0,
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
        displaySmall: GoogleFonts.aBeeZee(
          color: Colors.amberAccent,
          fontSize: 13.0,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 17, 48, 101),
          fontSize: 13.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      iconTheme: const IconThemeData(
        color: Color.fromARGB(255, 17, 48, 101),
      ));
}

//Color.fromARGB(221, 218, 104, 104),
//Color.fromARGB(255, 55, 144, 149),
//Color.fromARGB(255, 203, 175, 72),
//Color.fromARGB(221, 227, 72, 72),

ThemeData darkTheme() {
  return ThemeData(
    shadowColor: const Color.fromRGBO(139, 136, 136, 1),
    brightness: Brightness.dark,
    indicatorColor: Colors.amberAccent,
    primaryColor: const Color.fromARGB(255, 22, 22, 22),
    cardColor: const Color.fromARGB(255, 97, 217, 226),
    highlightColor: const Color.fromARGB(255, 22, 22, 22),
    colorScheme: const ColorScheme.dark(
      surface: Color.fromARGB(255, 212, 217, 213),
      primary: Color.fromRGBO(66, 66, 66, 1),
      secondary: Color.fromRGBO(139, 136, 136, 1),
      tertiary: Color.fromRGBO(139, 136, 136, 1),
    ),
    appBarTheme: AppBarTheme(
        backgroundColor: const Color.fromRGBO(66, 66, 66, 1),
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: GoogleFonts.aBeeZee(
          color: const Color.fromARGB(255, 97, 217, 226),
          fontSize: 30.0,
          fontWeight: FontWeight.bold,
        )),
    buttonTheme: const ButtonThemeData(
        buttonColor: Colors.grey, textTheme: ButtonTextTheme.primary),
    switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.amberAccent;
            }
            return const Color.fromRGBO(237, 11, 11, 1);
          }),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color.fromRGBO(66, 66, 66, 1);
            }
            return const Color.fromRGBO(139, 136, 136, 1);
          }),
        ),
    textTheme: TextTheme(
      headlineLarge: GoogleFonts.aBeeZee(
        color: Colors.amberAccent,
        fontSize: 30.0,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 97, 217, 226),
        fontSize: 24.0,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 97, 217, 226),
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: GoogleFonts.aBeeZee(
        color: Colors.amberAccent,
        fontSize: 25.0,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: GoogleFonts.aBeeZee(
        color: Colors.amberAccent,
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
      ),
      bodySmall: GoogleFonts.aBeeZee(
        color: Colors.amberAccent,
        fontSize: 16.0,
        fontWeight: FontWeight.bold,
      ),
      labelSmall: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 97, 217, 226),
        fontSize: 15.0,
      ),
      labelMedium: GoogleFonts.aBeeZee(
        color: Colors.amberAccent,
        fontSize: 16.0,
      ),
      labelLarge: GoogleFonts.aBeeZee(
        color: const Color.fromRGBO(237, 11, 11, 1),
        fontSize: 12.0,
      ),
      displaySmall: GoogleFonts.aBeeZee(
        color: const Color.fromARGB(255, 97, 217, 226),
        fontSize: 13.0,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: GoogleFonts.aBeeZee(
        color: Colors.amberAccent,
        fontSize: 13.0,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: const IconThemeData(
      color: Color.fromARGB(255, 22, 22, 22),
    ),
  );
}
