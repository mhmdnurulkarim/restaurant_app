import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RestaurantTheme {
  static ThemeData get lightTheme {
    final cs = ColorScheme.fromSeed(
      seedColor: Colors.orange,
      brightness: Brightness.light,
    );

    return ThemeData(
      colorScheme: cs,
      brightness: Brightness.light,
      textTheme: GoogleFonts.interTextTheme(
        ThemeData(brightness: Brightness.light).textTheme,
      ).apply(bodyColor: cs.onSurface, displayColor: cs.onSurface),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    final cs = ColorScheme.fromSeed(
      seedColor: Colors.orange,
      brightness: Brightness.dark,
    );

    return ThemeData(
      colorScheme: cs,
      brightness: Brightness.dark,
      textTheme: GoogleFonts.interTextTheme(
        ThemeData(brightness: Brightness.dark).textTheme,
      ).apply(bodyColor: cs.onSurface, displayColor: cs.onSurface),
      useMaterial3: true,
    );
  }
}
