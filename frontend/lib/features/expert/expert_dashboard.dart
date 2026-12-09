import 'package:flutter/material.dart';

import '../admin/avistamiento.dart';

class ExpertDashboard extends StatefulWidget {
  const ExpertDashboard({
    required this.onExit,
    required this.isDarkMode,
    required this.onToggleTheme,
    super.key,
  });

  final VoidCallback onExit;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<ExpertDashboard> createState() => _ExpertDashboardState();
}

class _ExpertDashboardState extends State<ExpertDashboard> {
  final _avistamientos = crearAvistamientosDemo();

  List<int> get _pendientes => [
    for (var i = 0; i < _avistamientos.length; i++)
      if (_avistamientos[i].estado == EstadoAvistamiento.requiereRevision) i,
  ];

  void _resolver(int indice, EstadoAvistamiento estado) {
    setState(() => _avistamientos[indice] = _avistamientos[indice].copyWith(
          estado: estado,
        ));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(estado == EstadoAvistamiento.validado
            ? 'Avistamiento validado en este demo.'
            : 'Avistamiento marcado para nueva revisión.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendientes = _pendientes;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de experto'),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode
                ? 'Activar modo claro'
                : 'Activar modo oscuro',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDarkMode
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined),
          ),
          IconButton(
            tooltip: 'Salir del demo',
            onPressed: widget.onExit,
            icon: const Icon(Icons.logout_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF25466D), Color(0xFF387B92)],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.biotech_outlined, color: Colors.white),
                    SizedBox(width: 8),
                    Text('DEMO · EXPERTO',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        )),
                  ],
                ),
                SizedBox(height: 12),
                Text('Revisión de identificaciones',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                    )),
                SizedBox(height: 4),
                Text('Ayuda a validar las observaciones de campo.',
                    style: TextStyle(color: Color(0xFFE0EAF4))),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colors.tertiaryContainer,
                foregroundColor: colors.onTertiaryContainer,
                child: const Icon(Icons.fact_check_outlined),
              ),
              title: Text('${pendientes.length} por revisar',
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: const Text('Identificaciones con menor confianza'),
              trailing: const Icon(Icons.arrow_downward_rounded),
            ),
          ),
          const SizedBox(height: 22),
          Text('Bandeja de revisión',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              )),
          const SizedBox(height: 12),
          if (pendientes.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: Column(
                  children: [
                    Icon(Icons.task_alt_rounded,
                        size: 44, color: colors.primary),
                    const SizedBox(height: 10),
                    const Text('Todo está revisado por ahora.'),
                  ],
                ),
              ),
            )
          else
            for (final indice in pendientes)
              _RevisionCard(
                avistamiento: _avistamientos[indice],
                onValidar: () =>
                    _resolver(indice, EstadoAvistamiento.validado),
                onSolicitarRevision: () =>
                    _resolver(indice, EstadoAvistamiento.pendiente),
              ),
          const SizedBox(height: 10),
          Text(
            'Las decisiones se guardan solo durante esta sesión de demostración.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _RevisionCard extends StatelessWidget {
  const _RevisionCard({
    required this.avistamiento,
    required this.onValidar,
    required this.onSolicitarRevision,
  });

  final Avistamiento avistamiento;
  final VoidCallback onValidar;
  final VoidCallback onSolicitarRevision;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(
                    avistamiento.categoria == 'Flora'
                        ? Icons.eco_rounded
                        : Icons.pets_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(avistamiento.especie,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      Text('${avistamiento.categoria} · ${avistamiento.usuario}',
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                _ConfianzaChip(valor: avistamiento.confianza),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.place_rounded, size: 18, color: colors.primary),
                const SizedBox(width: 7),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(avistamiento.lugar,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(
                        '${avistamiento.latitud.toStringAsFixed(4)}, ${avistamiento.longitud.toStringAsFixed(4)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 16),
                const SizedBox(width: 6),
                Text(_fecha(avistamiento.fecha)),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onSolicitarRevision,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Revisar luego'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onValidar,
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('Validar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfianzaChip extends StatelessWidget {
  const _ConfianzaChip({required this.valor});
  final double valor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.tertiaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text('${(valor * 100).round()}% confianza',
          style: TextStyle(
            color: colors.onTertiaryContainer,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          )),
    );
  }
}

String _fecha(DateTime fecha) =>
    '${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}/${fecha.year}';
