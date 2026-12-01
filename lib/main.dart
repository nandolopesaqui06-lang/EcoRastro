import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'core/app_shell.dart';

void main() => runApp(const EcoRastroApp());

class EcoRastroApp extends StatefulWidget {
  const EcoRastroApp({super.key});

  @override
  State<EcoRastroApp> createState() => _EcoRastroAppState();
}

class _EcoRastroAppState extends State<EcoRastroApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoRastro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AppShell(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
