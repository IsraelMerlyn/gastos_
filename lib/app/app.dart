import 'package:flutter/material.dart';
import '../shared/theme/app_theme.dart';
import 'design_system_preview_screen.dart';

class GastosApp extends StatefulWidget {
  const GastosApp({super.key});

  @override
  State<GastosApp> createState() => _GastosAppState();
}

class _GastosAppState extends State<GastosApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gastos App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: DesignSystemPreviewScreen(
        onToggleTheme: _toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}
