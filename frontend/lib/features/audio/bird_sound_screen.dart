import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:record/record.dart';

class BirdSoundScreen extends StatefulWidget {
  const BirdSoundScreen({required this.isActive, super.key});

  final bool isActive;

  @override
  State<BirdSoundScreen> createState() => _BirdSoundScreenState();
}

class _BirdSoundScreenState extends State<BirdSoundScreen> {
  final _grabadora = AudioRecorder();
  StreamSubscription<Uint8List>? _suscripcion;
  Timer? _reloj;
  BytesBuilder? _buffer;
  Uint8List? _audioCapturado;
  bool _grabando = false;
  int _segundos = 0;
  int _bytes = 0;
  String? _error;

  @override
  void didUpdateWidget(covariant BirdSoundScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive && !widget.isActive && _grabando) {
      _detenerGrabacion();
    }
  }

  @override
  void dispose() {
    _reloj?.cancel();
    _suscripcion?.cancel();
    unawaited(_grabadora.dispose());
    super.dispose();
  }

  Future<void> _iniciarGrabacion() async {
    setState(() => _error = null);
    try {
      if (!await _grabadora.hasPermission()) {
        setState(() {
          _error = 'Activa el permiso del micrófono para grabar el canto.';
        });
        return;
      }

      _buffer = BytesBuilder(copy: false);
      _segundos = 0;
      _bytes = 0;
      _audioCapturado = null;
      final stream = await _grabadora.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 24000,
          numChannels: 1,
          autoGain: false,
          echoCancel: false,
          noiseSuppress: false,
        ),
      );
      _suscripcion = stream.listen(
        (chunk) {
          _buffer?.add(chunk);
          _bytes += chunk.length;
        },
        onError: (Object error) {
          if (mounted) setState(() => _error = 'Error al recibir el audio.');
        },
      );
      setState(() => _grabando = true);
      _reloj = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted) return;
        setState(() => _segundos++);
        if (_segundos >= 30) _detenerGrabacion();
      });
    } on Exception catch (_) {
      if (mounted) {
        setState(() => _error = 'No se pudo iniciar la grabación de audio.');
      }
    }
  }

  Future<void> _detenerGrabacion() async {
    if (!_grabando) return;
    _reloj?.cancel();
    try {
      await _grabadora.stop();
      await _suscripcion?.cancel();
      final audio = _buffer?.takeBytes() ?? Uint8List(0);
      if (!mounted) return;
      setState(() {
        _audioCapturado = audio;
        _bytes = audio.length;
        _grabando = false;
      });
    } on Exception catch (_) {
      if (mounted) {
        setState(() {
          _grabando = false;
          _error = 'No se pudo finalizar la grabación.';
        });
      }
    }
  }

  void _identificarCanto() {
    final audio = _audioCapturado;
    if (audio == null || audio.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Audio listo. El modelo de identificación de cantos aún no está conectado.',
        ),
      ),
    );
  }

  String get _tiempo =>
      '${(_segundos ~/ 60).toString().padLeft(2, '0')}:${(_segundos % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final tieneAudio = _audioCapturado?.isNotEmpty ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Sonidos de aves')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF234A3C), Color(0xFF327B69)],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.graphic_eq_rounded,
                    color: Colors.white, size: 34),
                SizedBox(height: 16),
                Text('Escucha el bosque',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    )),
                SizedBox(height: 7),
                Text(
                  'Graba hasta 30 segundos del canto para preparar su identificación.',
                  style: TextStyle(color: Color(0xFFE1EEE8), height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                children: [
                  SizedBox(
                    height: 90,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: List.generate(21, (i) {
                        final height = _grabando
                            ? 14.0 + ((i * 17 + _segundos * 13) % 55)
                            : 15.0 + ((i * 11) % 24);
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          width: 5,
                          height: height,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: _grabando ? colors.primary : colors.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(_tiempo,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(
                    _grabando
                        ? 'Grabando ambiente… toca para detener'
                        : tieneAudio
                        ? 'Audio capturado · ${(_bytes / 1024).toStringAsFixed(1)} KB'
                        : 'Busca un lugar tranquilo y acerca el teléfono a las aves.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Semantics(
                    button: true,
                    label: _grabando ? 'Detener grabación' : 'Grabar canto',
                    child: IconButton.filled(
                      tooltip: _grabando ? 'Detener grabación' : 'Grabar canto',
                      onPressed: _grabando ? _detenerGrabacion : _iniciarGrabacion,
                      icon: Icon(
                        _grabando ? Icons.stop_rounded : Icons.mic_rounded,
                        size: 32,
                      ),
                      style: IconButton.styleFrom(
                        fixedSize: const Size(76, 76),
                        backgroundColor: _grabando ? colors.error : colors.primary,
                        foregroundColor: _grabando
                            ? colors.onError
                            : colors.onPrimary,
                      ),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 14),
                    Text(_error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colors.error)),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: tieneAudio && !_grabando ? _identificarCanto : null,
            icon: const Icon(Icons.auto_awesome_outlined),
            label: const Text('Identificar canto'),
          ),
          const SizedBox(height: 10),
          Text(
            'La grabación se conserva temporalmente en esta pantalla. La IA acústica todavía no está conectada.',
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
