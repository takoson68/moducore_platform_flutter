// File: lib/projects/dineCore/layout/theme.dart

import 'package:flutter/material.dart';

ThemeData buildProjectTheme() {
  final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF0F766E),
  );

  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: colorScheme.surface,
  );
}
