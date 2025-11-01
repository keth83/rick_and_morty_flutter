import 'package:flutter/material.dart';

class RMColors {
  // Core
  static const portalGreen = Color(0xFF21F36B);
  static const mortyYellow = Color(0xFFF7EA48);
  static const rickCyan    = Color(0xFF2DE2E6);

  // Neutrals
  static const lightBg     = Color(0xFFF9FBFF);
  static const darkBg      = Color(0xFF0B0F14);
  static const darkSurface = Color(0xFF10151B);
}

ColorScheme _lightScheme = const ColorScheme(
  brightness: Brightness.light,
  primary: RMColors.portalGreen,
  onPrimary: Color(0xFF00210D),
  primaryContainer: Color(0xFFBFFFD8),
  onPrimaryContainer: Color(0xFF00210D),

  secondary: RMColors.mortyYellow,
  onSecondary: Color(0xFF231B00),
  secondaryContainer: Color(0xFFFFF5A3),
  onSecondaryContainer: Color(0xFF231B00),

  tertiary: RMColors.rickCyan,
  onTertiary: Color(0xFF00191A),
  tertiaryContainer: Color(0xFFBDF8FA),
  onTertiaryContainer: Color(0xFF00191A),

  error: Color(0xFFB00020),
  onError: Colors.white,

  background: RMColors.lightBg,
  onBackground: Color(0xFF0B0F14),

  surface: Colors.white,
  onSurface: Color(0xFF0E1216),

  surfaceVariant: Color(0xFFE6EEF7),
  onSurfaceVariant: Color(0xFF424B57),

  outline: Color(0xFFB7C6D8),
  shadow: Colors.black,
);

ColorScheme _darkScheme = const ColorScheme(
  brightness: Brightness.dark,
  primary: RMColors.portalGreen,
  onPrimary: Color(0xFF00210D),
  primaryContainer: Color(0xFF0F3A24),
  onPrimaryContainer: Color(0xFFBFFFD8),

  secondary: RMColors.mortyYellow,
  onSecondary: Color(0xFF191300),
  secondaryContainer: Color(0xFF4B4300),
  onSecondaryContainer: Color(0xFFFFF5A3),

  tertiary: RMColors.rickCyan,
  onTertiary: Color(0xFF00191A),
  tertiaryContainer: Color(0xFF0B3B3D),
  onTertiaryContainer: Color(0xFFBDF8FA),

  error: Color(0xFFFF6B6B),
  onError: Color(0xFF2B0000),

  background: RMColors.darkBg,
  onBackground: Colors.white,

  surface: RMColors.darkSurface,
  onSurface: Colors.white,

  surfaceVariant: Color(0xFF1C2330),
  onSurfaceVariant: Color(0xFFC3D1E1),

  outline: Color(0xFF465368),
  shadow: Colors.black,
);

ThemeData _baseTheme(ColorScheme scheme) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor:
    scheme.brightness == Brightness.dark ? RMColors.darkBg : RMColors.lightBg,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      centerTitle: false,
    ),
    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: scheme.primary.withOpacity(0.18),
      backgroundColor: scheme.surface,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(color: selected ? scheme.primary : scheme.onSurfaceVariant);
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        );
      }),
    ),
    cardTheme: CardTheme(
      color: scheme.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      surfaceTintColor: scheme.primary, // лёгкий M3 тинт
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 3,
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        overlayColor: WidgetStatePropertyAll(scheme.primary.withOpacity(0.08)),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: scheme.primaryContainer.withOpacity(0.35),
      selectedColor: scheme.primaryContainer,
      labelStyle: TextStyle(color: scheme.onPrimaryContainer),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}

ThemeData get lightTheme => _baseTheme(_lightScheme);
ThemeData get darkTheme  => _baseTheme(_darkScheme);




