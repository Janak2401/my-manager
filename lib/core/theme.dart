import 'package:flutter/material.dart';

/// The theme choices. The names are saved in the database, so never rename one.
enum AppTheme {
  system('System', ThemeMode.system),
  light('Light', ThemeMode.light),
  dark('Dark', ThemeMode.dark),

  /// Dark with a pure black background, which saves battery on AMOLED screens.
  amoled('Amoled', ThemeMode.dark);

  const AppTheme(this.label, this.mode);

  final String label;
  final ThemeMode mode;
}

const _accent = Color(0xFF2746B8);

/// With [black], a dark theme gets a pure black background.
ThemeData buildTheme(Brightness brightness, {bool black = false}) {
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
      : black
      ? seeded.copyWith(
          surface: Colors.black,
          surfaceDim: Colors.black,
          surfaceContainerLowest: Colors.black,
          surfaceContainerLow: const Color(0xFF0D0E12),
          surfaceContainer: const Color(0xFF14161B),
          surfaceContainerHigh: const Color(0xFF1B1D23),
          surfaceContainerHighest: const Color(0xFF272A31),
        )
      : seeded;

  final raised = isLight ? Colors.white : colors.surfaceContainer;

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
    navigationBarTheme: NavigationBarThemeData(backgroundColor: raised),
    cardTheme: CardThemeData(
      color: raised,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    dividerTheme: DividerThemeData(
      color: isLight ? const Color(0xFFE6EAF1) : colors.outlineVariant,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
