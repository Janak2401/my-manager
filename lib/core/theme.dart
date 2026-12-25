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
