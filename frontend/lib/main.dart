import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'core/app_shell.dart';
import 'features/auth/login_screen.dart';
import 'features/admin/admin_dashboard.dart';
import 'features/expert/expert_dashboard.dart';

void main() => runApp(const EcoRastroApp());

class EcoRastroApp extends StatefulWidget {
  const EcoRastroApp({super.key});

  @override
  State<EcoRastroApp> createState() => _EcoRastroAppState();
}

class _EcoRastroAppState extends State<EcoRastroApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  _ModoApp _modo = _ModoApp.acceso;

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
      home: switch (_modo) {
        _ModoApp.invitado => AppShell(
              isDarkMode: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
              onLogout: () => setState(() => _modo = _ModoApp.acceso),
            ),
        _ModoApp.admin => AdminDashboard(
            onExit: () => setState(() => _modo = _ModoApp.acceso),
            isDarkMode: _themeMode == ThemeMode.dark,
            onToggleTheme: _toggleTheme,
          ),
        _ModoApp.experto => ExpertDashboard(
            onExit: () => setState(() => _modo = _ModoApp.acceso),
            isDarkMode: _themeMode == ThemeMode.dark,
            onToggleTheme: _toggleTheme,
          ),
        _ModoApp.acceso => LoginScreen(
            onContinueAsGuest: () => setState(() => _modo = _ModoApp.invitado),
            onAdminDemo: () => setState(() => _modo = _ModoApp.admin),
            onExpertDemo: () => setState(() => _modo = _ModoApp.experto),
          ),
      },
    );
  }
}

enum _ModoApp { acceso, invitado, admin, experto }
