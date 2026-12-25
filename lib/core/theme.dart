import 'package:flutter/material.dart';

const _accent = Color(0xFF2746B8);

ThemeData buildTheme(Brightness brightness) {
  final isLight = brightness == Brightness.light;
  final seeded = ColorScheme.fromSeed(
    seedColor: _accent,
    brightness: brightness,
  );
  // Light colours follow the approved mockup; dark ones come from the accent.
  final colors = isLight
      ? seeded.copyWith(
          primary: _accent,
          surface: const Color(0xFFEFF2F7),
          onSurface: const Color(0xFF17233F),
          onSurfaceVariant: const Color(0xFF54617A),
        )
      : seeded;

  return ThemeData(
    colorScheme: colors,
    scaffoldBackgroundColor: colors.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.surface,
      foregroundColor: colors.onSurface,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: colors.onSurface,
        fontSize: 26,
        fontWeight: FontWeight.w700,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isLight ? Colors.white : colors.surfaceContainer,
    ),
  );
}
