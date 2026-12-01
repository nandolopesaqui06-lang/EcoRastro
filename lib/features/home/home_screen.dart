import 'package:flutter/material.dart';

import '../camera/camera_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.isDarkMode,
    required this.onToggleTheme,
    super.key,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final anchoDisponible = MediaQuery.sizeOf(context).width;
    final apilarDatos = anchoDisponible <= 360;

    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoRastro'),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Activar modo claro' : 'Activar modo oscuro',
            icon: Icon(
              isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
          const Text('Sector Cajanuma'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CameraScreen()),
            ),
            child: const Text('Identificar especie'),
          ),
          const SizedBox(height: 24),
          if (apilarDatos) ...[
            const _Dato(valor: '12', etiqueta: 'Avistamientos'),
            const _Dato(valor: '3', etiqueta: 'Sin sincronizar'),
          ] else
            Row(
              children: const [
                Expanded(
                  child: _Dato(valor: '12', etiqueta: 'Avistamientos'),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _Dato(valor: '3', etiqueta: 'Sin sincronizar'),
                ),
              ],
            ),
          const SizedBox(height: 24),
          Text(
            'Últimos registros',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              title: Text('Colibrí'),
              subtitle: Text('Sincronizado'),
            ),
          ),
          const Card(
            child: ListTile(
              title: Text('Tángara'),
              subtitle: Text('Pendiente'),
            ),
          ),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  final String valor;
  final String etiqueta;
  const _Dato({required this.valor, required this.etiqueta});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(valor, style: Theme.of(context).textTheme.headlineMedium),
            Text(etiqueta),
          ],
        ),
      ),
    );
  }
}
