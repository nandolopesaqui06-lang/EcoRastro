import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'core/app_shell.dart';

void main() => runApp(const EcoRastroApp());

class EcoRastroApp extends StatelessWidget {
  const EcoRastroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoRastro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const AppShell(),
    );
  }
}
