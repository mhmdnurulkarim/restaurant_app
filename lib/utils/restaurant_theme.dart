import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RestaurantTheme {
  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.orange,
      brightness: Brightness.light,
    );

    return ThemeData(
      colorScheme: scheme,
      brightness: Brightness.light,
      textTheme: GoogleFonts.interTextTheme(
        ThemeData(brightness: Brightness.light).textTheme,
      ).apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.orange,
      brightness: Brightness.dark,
    );

    return ThemeData(
      colorScheme: scheme,
      brightness: Brightness.dark,
      textTheme: GoogleFonts.interTextTheme(
        ThemeData(brightness: Brightness.dark).textTheme,
      ).apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface),
      useMaterial3: true,
    );
  }
}
