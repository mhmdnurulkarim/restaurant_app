import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RestaurantTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      textTheme: GoogleFonts.interTextTheme(),
      brightness: Brightness.light,
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      textTheme: GoogleFonts.interTextTheme(),
      brightness: Brightness.dark,
      useMaterial3: true,
    );
  }
}
