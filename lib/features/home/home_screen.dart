import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EcoRastro')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Sector Cajanuma'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.photo_camera),
            label: const Text('Identificar especie'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(72),
            ),
          ),
          const SizedBox(height: 24),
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
