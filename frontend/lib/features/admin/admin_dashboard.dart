import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'avistamiento.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({
    required this.onExit,
    required this.isDarkMode,
    required this.onToggleTheme,
    super.key,
  });

  final VoidCallback onExit;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final _busqueda = TextEditingController();
  final _avistamientos = crearAvistamientosDemo();
  _FiltroAvistamientos _filtro = _FiltroAvistamientos.todos;
  DateTime _mesInforme = DateTime(DateTime.now().year, DateTime.now().month);

  @override
  void dispose() {
    _busqueda.dispose();
    super.dispose();
  }

  List<Avistamiento> get _filtrados {
    final ahora = DateTime.now();
    final consulta = _busqueda.text.trim().toLowerCase();
    return _avistamientos.where((item) {
      final dias = ahora.difference(item.fecha).inDays;
      final coincideFecha = switch (_filtro) {
        _FiltroAvistamientos.todos => true,
        _FiltroAvistamientos.sieteDias => dias <= 7,
        _FiltroAvistamientos.treintaDias => dias <= 30,
      };
      final coincideTexto =
          consulta.isEmpty ||
          item.usuario.toLowerCase().contains(consulta) ||
          item.especie.toLowerCase().contains(consulta);
      return coincideFecha && coincideTexto;
    }).toList()..sort((a, b) => b.fecha.compareTo(a.fecha));
  }

  List<Avistamiento> get _avistamientosDelMes => _avistamientos
      .where(
        (item) =>
            item.fecha.year == _mesInforme.year &&
            item.fecha.month == _mesInforme.month,
      )
      .toList();

  Map<String, int> _frecuencias(List<Avistamiento> datos) {
    final resultado = <String, int>{};
    for (final item in datos) {
      resultado.update(
        item.especie,
        (cantidad) => cantidad + 1,
        ifAbsent: () => 1,
      );
    }
    return resultado;
  }

  String _textoInforme() {
    final datos = _avistamientosDelMes;
    final frecuencias = _frecuencias(datos).entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final usuarios = datos.map((item) => item.usuario).toSet().length;
    final pendientes = datos
        .where((item) => item.estado == EstadoAvistamiento.requiereRevision)
        .length;
    final especies = frecuencias.isEmpty
        ? 'Sin registros en el mes seleccionado.'
        : frecuencias.map((item) => '- ${item.key}: ${item.value}').join('\n');
    final detalle = datos.isEmpty
        ? 'Sin avistamientos registrados.'
        : (datos..sort((a, b) => a.fecha.compareTo(b.fecha)))
              .map(
                (item) =>
                    '${_fechaHora(item.fecha)} · ${item.categoria} · ${item.especie} · ${item.usuario} · ${item.lugar} · ${item.latitud.toStringAsFixed(4)}, ${item.longitud.toStringAsFixed(4)}',
              )
              .join('\n');
    return 'INFORME MENSUAL · ${_nombreMes(_mesInforme.month)} ${_mesInforme.year}\n'
        'Avistamientos: ${datos.length}\n'
        'Usuarios participantes: $usuarios\n'
        'Pendientes de revisión: $pendientes\n\n'
        'Frecuencia por especie:\n$especies\n\n'
        'Detalle de registros (fecha · tipo · especie · usuario · lugar · coordenadas):\n$detalle';
  }

  Future<void> _mostrarInforme() async {
    final texto = _textoInforme();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Informe mensual',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                'Generado automáticamente con los registros de ${_nombreMes(_mesInforme.month)} ${_mesInforme.year}.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SelectableText(texto),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: texto));
                  if (!context.mounted) return;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Informe copiado.')),
                  );
                },
                icon: const Icon(Icons.copy_all_outlined),
                label: const Text('Copiar informe'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _cambiarMes(int diferencia) {
    setState(() {
      _mesInforme = DateTime(_mesInforme.year, _mesInforme.month + diferencia);
    });
  }

  @override
  Widget build(BuildContext context) {
    final datos = _filtrados;
    final porEspecie = _frecuencias(datos);
    final reporte = _avistamientosDelMes;
    final usuarios = datos.map((item) => item.usuario).toSet().length;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de administración'),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode
                ? 'Activar modo claro'
                : 'Activar modo oscuro',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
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
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF173E2D), Color(0xFF2F805B)],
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
                    Icon(
                      Icons.admin_panel_settings_outlined,
                      color: Colors.white,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'DEMO · ADMINISTRACIÓN',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  'Seguimiento de avistamientos',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Registros, actividad e informes mensuales',
                  style: TextStyle(color: Color(0xFFD8E9DD)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _IndicadorAdmin(
                  icono: Icons.visibility_outlined,
                  valor: '${datos.length}',
                  etiqueta: 'Avistamientos',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _IndicadorAdmin(
                  icono: Icons.groups_2_outlined,
                  valor: '$usuarios',
                  etiqueta: 'Usuarios activos',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _IndicadorAdmin(
                  icono: Icons.pending_actions_outlined,
                  valor:
                      '${datos.where((item) => item.estado == EstadoAvistamiento.requiereRevision).length}',
                  etiqueta: 'Por revisar',
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Avistamientos',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                '${datos.length} registros',
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _busqueda,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Buscar por usuario o especie',
              prefixIcon: Icon(Icons.search_rounded),
              isDense: true,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SegmentedButton<_FiltroAvistamientos>(
              segments: const [
                ButtonSegment(
                  value: _FiltroAvistamientos.todos,
                  label: Text('Todo'),
                ),
                ButtonSegment(
                  value: _FiltroAvistamientos.sieteDias,
                  label: Text('7 días'),
                ),
                ButtonSegment(
                  value: _FiltroAvistamientos.treintaDias,
                  label: Text('30 días'),
                ),
              ],
              selected: {_filtro},
              showSelectedIcon: false,
              onSelectionChanged: (seleccion) =>
                  setState(() => _filtro = seleccion.first),
            ),
          ),
          const SizedBox(height: 12),
          if (datos.isEmpty)
            const _EstadoVacio()
          else
            ...datos.map(
              (item) => _TarjetaAvistamiento(
                item: item,
                frecuencia: porEspecie[item.especie] ?? 1,
              ),
            ),
          const SizedBox(height: 28),
          Row(
            children: [
              Icon(Icons.summarize_outlined, color: colors.primary),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Informe mensual',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Mes anterior',
                        onPressed: () => _cambiarMes(-1),
                        icon: const Icon(Icons.chevron_left),
                      ),
                      Expanded(
                        child: Text(
                          '${_nombreMes(_mesInforme.month)} ${_mesInforme.year}',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Mes siguiente',
                        onPressed: () => _cambiarMes(1),
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _DatoReporte(
                          valor: '${reporte.length}',
                          etiqueta: 'Avistamientos',
                        ),
                      ),
                      Expanded(
                        child: _DatoReporte(
                          valor:
                              '${reporte.map((item) => item.especie).toSet().length}',
                          etiqueta: 'Especies',
                        ),
                      ),
                      Expanded(
                        child: _DatoReporte(
                          valor:
                              '${reporte.map((item) => item.usuario).toSet().length}',
                          etiqueta: 'Participantes',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Frecuencia por especie',
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  _BarrasFrecuencia(frecuencias: _frecuencias(reporte)),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _mostrarInforme,
                    icon: const Icon(Icons.auto_awesome_outlined),
                    label: const Text('Generar informe del mes'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Demo con datos ficticios. Los registros se reinician al salir.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

enum _FiltroAvistamientos { todos, sieteDias, treintaDias }

class _IndicadorAdmin extends StatelessWidget {
  const _IndicadorAdmin({
    required this.icono,
    required this.valor,
    required this.etiqueta,
  });

  final IconData icono;
  final String valor;
  final String etiqueta;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono, size: 19, color: colors.primary),
            const SizedBox(height: 9),
            Text(
              valor,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              etiqueta,
              maxLines: 2,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaAvistamiento extends StatelessWidget {
  const _TarjetaAvistamiento({required this.item, required this.frecuencia});

  final Avistamiento item;
  final int frecuencia;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final revisado = item.estado == EstadoAvistamiento.validado;
    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(
                    item.categoria == 'Flora'
                        ? Icons.eco_outlined
                        : Icons.pets_outlined,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.especie,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        item.usuario,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                _EstadoChip(
                  texto: revisado ? 'Validado' : 'Revisar',
                  validado: revisado,
                ),
              ],
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Wrap(
            spacing: 16,
            runSpacing: 9,
            children: [
              _DatoIcono(icono: Icons.calendar_today_outlined, texto: _fechaHora(item.fecha)),
              _DatoIcono(icono: Icons.place_outlined, texto: item.lugar),
            ],
          ),
        ),
        children: [
          const Divider(height: 1),
          const SizedBox(height: 12),
          Text('Detalles del avistamiento',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 10,
            children: [
              _DatoIcono(icono: Icons.category_outlined, texto: item.categoria),
              _DatoIcono(icono: Icons.repeat_rounded, texto: '$frecuencia ${frecuencia == 1 ? 'vez' : 'veces'} en el filtro'),
              _DatoIcono(icono: Icons.person_outline, texto: item.usuario),
              _DatoIcono(icono: Icons.verified_outlined, texto: 'Confianza ${(item.confianza * 100).round()}%'),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.primaryContainer.withValues(alpha: .42),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Icon(Icons.location_on_outlined, color: colors.primary, size: 19),
                  const SizedBox(width: 7),
                  Text('Ubicación registrada', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                ]),
                const SizedBox(height: 8),
                Text(item.lugar, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 4),
                SelectableText(
                  'Latitud: ${item.latitud.toStringAsFixed(6)}\nLongitud: ${item.longitud.toStringAsFixed(6)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EstadoChip extends StatelessWidget {
  const _EstadoChip({required this.texto, required this.validado});
  final String texto;
  final bool validado;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: validado ? colors.primaryContainer : colors.tertiaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: validado
              ? colors.onPrimaryContainer
              : colors.onTertiaryContainer,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DatoIcono extends StatelessWidget {
  const _DatoIcono({required this.icono, required this.texto});
  final IconData icono;
  final String texto;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icono, size: 15, color: Theme.of(context).colorScheme.primary),
      const SizedBox(width: 5),
      Text(texto, style: Theme.of(context).textTheme.labelMedium),
    ],
  );
}

class _DatoReporte extends StatelessWidget {
  const _DatoReporte({required this.valor, required this.etiqueta});
  final String valor;
  final String etiqueta;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        valor,
        style: Theme.of(context).textTheme.titleLarge
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
      Text(
        etiqueta,
        style: Theme.of(context).textTheme.labelSmall,
        textAlign: TextAlign.center,
      ),
    ],
  );
}

class _BarrasFrecuencia extends StatelessWidget {
  const _BarrasFrecuencia({required this.frecuencias});
  final Map<String, int> frecuencias;

  @override
  Widget build(BuildContext context) {
    final entradas = frecuencias.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = entradas.take(4).toList();
    if (top.isEmpty) {
      return Text(
        'No hay registros para este mes.',
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }
    final maximo = top.first.value;
    return Column(
      children: [
        for (final entrada in top)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 112,
                  child: Text(
                    entrada.key,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: entrada.value / maximo,
                      minHeight: 10,
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${entrada.value}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _EstadoVacio extends StatelessWidget {
  const _EstadoVacio();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(28),
    child: Column(
      children: [
        Icon(
          Icons.search_off_rounded,
          size: 42,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(height: 8),
        const Text('No hay avistamientos con esos filtros.'),
      ],
    ),
  );
}

String _fechaHora(DateTime fecha) =>
    '${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}/${fecha.year} · ${fecha.hour.toString().padLeft(2, '0')}:${fecha.minute.toString().padLeft(2, '0')}';

String _nombreMes(int mes) => const [
  'Enero',
  'Febrero',
  'Marzo',
  'Abril',
  'Mayo',
  'Junio',
  'Julio',
  'Agosto',
  'Septiembre',
  'Octubre',
  'Noviembre',
  'Diciembre',
][mes - 1];
