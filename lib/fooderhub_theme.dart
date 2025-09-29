import "package:flutter/material.dart";
import 'package:google_fonts/google_fonts.dart';

class FooderHubTheme {
  static TextTheme lightTextTheme = TextTheme(
    bodyLarge: GoogleFonts.openSans(
      fontSize: 14.0,
      fontWeight: FontWeight.w700,
    ),
    displayLarge: GoogleFonts.openSans(
        fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.black),
    displayMedium: GoogleFonts.openSans(
        fontSize: 21.0, fontWeight: FontWeight.w600, color: Colors.black),
    displaySmall: GoogleFonts.openSans(
        fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.black),
    titleLarge: GoogleFonts.openSans(
        fontSize: 20.0, fontWeight: FontWeight.w400, color: Colors.black),
  );

  static TextTheme darkTextTheme = TextTheme(
    bodyLarge: GoogleFonts.openSans(
      fontSize: 14.0,
      fontWeight: FontWeight.w700,
    ),
    displayLarge: GoogleFonts.openSans(
        fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.white),
    displayMedium: GoogleFonts.openSans(
        fontSize: 21.0, fontWeight: FontWeight.w600, color: Colors.white),
    displaySmall: GoogleFonts.openSans(
        fontSize: 14.0, fontWeight: FontWeight.w500, color: Colors.white),
    titleLarge: GoogleFonts.openSans(
        fontSize: 20.0, fontWeight: FontWeight.w400, color: Colors.white),
  );
  static ThemeData light() {
    return ThemeData(
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        hoverColor: Colors.yellow,
      ),
      brightness: Brightness.light,
      primaryColor: Colors.white,
      colorScheme: ColorScheme.light(
        primary: Colors.white60,
        secondary: Colors.black,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        selectionColor: Colors.green,
      ),
      textTheme: lightTextTheme,
    );
  }

  static ThemeData dark() {
    return ThemeData(
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        hoverColor: Colors.yellow,
      ),
      brightness: Brightness.dark,
      primaryColor: Colors.grey[900],
      colorScheme: ColorScheme.dark(
        primary: Colors.grey[900]!,
        secondary: Colors.green[600]!,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        selectionColor: Colors.lightBlue,
      ),
      textTheme: darkTextTheme,
    );
  }
}
