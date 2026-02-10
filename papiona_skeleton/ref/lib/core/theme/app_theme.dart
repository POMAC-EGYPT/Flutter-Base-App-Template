import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(primary: const Color(0xFF4F46E5)),
    );
  }
}
