import 'package:flutter/material.dart';

class AppTheme {
  static const Color _darkPrimary = Color(0xFF051125);
  static const Color _darkSecondary = Color(0xFF152642);
  static const Color _accent = Color(0xFF75E685);
  static const Color _textWhite = Colors.white;
  static const Color _textGrey = Colors.white70;

  static const Color _lightPrimary = Color(0xFFFFFFFF);
  static const Color _lightSecondary = Color(0xFFF0F0F0);
  static const Color _lightText = Color(0xFF051125);
  static const Color _lightTextGrey = Colors.black54;

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: _darkPrimary,
    primaryColor: _darkPrimary,
    colorScheme: const ColorScheme.dark(
      primary: _accent,
      surface: _darkSecondary,
      onSurface: _textWhite,
      onPrimary: Colors.black,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _darkPrimary,
      foregroundColor: _textWhite,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: _darkSecondary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white10),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: _darkSecondary,
    ),
    dividerTheme: const DividerThemeData(
      color: Colors.white24,
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: _textGrey,
      textColor: _textWhite,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _accent,
        foregroundColor: Colors.black,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _accent;
        return Colors.grey;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _darkSecondary;
        return _darkSecondary;
      }),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _textWhite),
      bodyMedium: TextStyle(color: _textWhite),
      titleLarge: TextStyle(color: _textWhite, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(color: _textWhite),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      labelStyle: TextStyle(color: _textGrey),
      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white24)),
      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: _accent)),
    ),
    iconTheme: const IconThemeData(
      color: _textGrey,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: _darkSecondary,
      selectedItemColor: _accent,
      unselectedItemColor: _textGrey,
      type: BottomNavigationBarType.fixed,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: _darkSecondary,
      titleTextStyle: TextStyle(color: _textWhite, fontSize: 20, fontWeight: FontWeight.bold),
      contentTextStyle: TextStyle(color: _textWhite, fontSize: 16),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: Colors.white24,
      inactiveTrackColor: _darkSecondary,
      thumbColor: _accent,
      overlayColor: _accent.withValues(alpha: 0.2),
      trackHeight: 6.0,
      activeTickMarkColor: Colors.transparent,
      inactiveTickMarkColor: Colors.transparent,
    ),
  );

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: _lightPrimary,
    primaryColor: _lightPrimary,
    colorScheme: const ColorScheme.light(
      primary: _accent,
      surface: _lightSecondary,
      onSurface: _lightText,
      onPrimary: Colors.black,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: _lightPrimary,
      foregroundColor: _lightText,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.black12),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: Colors.white,
    ),
    dividerTheme: const DividerThemeData(
      color: Colors.black12,
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: _lightTextGrey,
      textColor: _lightText,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _accent,
        foregroundColor: Colors.black,
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _accent;
        return Colors.white;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return _lightSecondary;
        return Colors.grey.withValues(alpha: 0.5);
      }),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _lightText),
      bodyMedium: TextStyle(color: _lightText),
      titleLarge: TextStyle(color: _lightText, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(color: _lightText),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      labelStyle: TextStyle(color: _lightTextGrey),
      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black12)),
      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: _accent)),
    ),
    iconTheme: const IconThemeData(
      color: _lightTextGrey,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: _accent,
      unselectedItemColor: _lightTextGrey,
      type: BottomNavigationBarType.fixed,
      elevation: 10,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: Colors.white,
      titleTextStyle: TextStyle(color: _lightText, fontSize: 20, fontWeight: FontWeight.bold),
      contentTextStyle: TextStyle(color: _lightText, fontSize: 16),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: Colors.grey.withValues(alpha: 0.3),
      inactiveTrackColor: Colors.grey.withValues(alpha: 0.1),
      thumbColor: _accent,
      overlayColor: _accent.withValues(alpha: 0.2),
      trackHeight: 6.0,
      activeTickMarkColor: Colors.transparent,
      inactiveTickMarkColor: Colors.transparent,
    ),
  );
}
