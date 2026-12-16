// The visual theme of the whole app (Material 3).
//
// One theme for the whole project keeps the screens consistent
// and avoids repeating colours in every screen file.

import 'package:flutter/material.dart';

/// Builds the app theme. Called once from main.dart.
abstract final class AppTheme {
  static ThemeData light() {
    return ThemeData(
      // Material 3 is required by the subject.
      useMaterial3: true,
      // All colours are generated from this single seed colour.
      colorSchemeSeed: Colors.indigo,
    );
  }
}
