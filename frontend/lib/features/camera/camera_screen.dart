import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import 'result_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({
    required this.isActive,
    required this.onClose,
    super.key,
  });

  final bool isActive;
  final VoidCallback onClose;

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver {
  CameraController? _ctrl;
  String? _error;
  bool _capturando = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.isActive) _iniciar();
  }

  @override
  void didUpdateWidget(covariant CameraScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive == widget.isActive) return;
    if (widget.isActive) {
      _iniciar();
    } else {
      final ctrl = _ctrl;
      _ctrl = null;
      ctrl?.dispose();
    }
  }

  Future<void> _iniciar() async {
    try {
      final camaras = await availableCameras();
      if (camaras.isEmpty) {
        setState(() => _error = 'No se encontró ninguna cámara.');
        return;
      }
      final trasera = camaras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => camaras.first,
      );
      final ctrl = CameraController(
        trasera,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await ctrl.initialize();
      if (!mounted || !widget.isActive) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _ctrl = ctrl;
        _error = null;
      });
    } on CameraException catch (e) {
      setState(() {
        _error = e.code == 'CameraAccessDenied'
            ? 'Necesitamos el permiso de cámara para identificar especies. '
                  'Actívalo en los ajustes del teléfono.'
            : 'Error de cámara: ${e.description}';
      });
    }
  }

  // Libera la cámara al salir de la app y la reabre al volver
  @override
  void didChangeAppLifecycleState(AppLifecycleState estado) {
    final ctrl = _ctrl;
    if (estado == AppLifecycleState.inactive ||
        estado == AppLifecycleState.paused) {
      if (ctrl == null || !ctrl.value.isInitialized) return;
      ctrl.dispose();
      setState(() => _ctrl = null);
    } else if (estado == AppLifecycleState.resumed && widget.isActive) {
      _iniciar();
    }
  }

  Future<void> _capturar() async {
    final ctrl = _ctrl;
    if (ctrl == null || !ctrl.value.isInitialized || _capturando) return;
    setState(() => _capturando = true);
    try {
      final foto = await ctrl.takePicture();
      if (!mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ResultScreen(rutaFoto: foto.path)),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo tomar la foto.')),
        );
      }
    } finally {
      if (mounted) setState(() => _capturando = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ctrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child: _contenido()),
    );
  }

  Widget _contenido() {
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.no_photography_outlined,
                  color: Colors.white70, size: 52),
              const SizedBox(height: 16),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _iniciar,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    final ctrl = _ctrl;
    if (ctrl == null || !ctrl.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return Stack(
      children: [
        Center(child: CameraPreview(ctrl)),
        // Marco guía
        Center(
          child: SizedBox(
            width: 270,
            height: 270,
            child: CustomPaint(painter: _MarcoEscaneoPainter()),
          ),
        ),
        const Positioned(
          top: 20,
          left: 56,
          right: 56,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0x99000000),
              borderRadius: BorderRadius.all(Radius.circular(18)),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.center_focus_weak, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Centra la especie en el marco',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          child: IconButton(
            tooltip: 'Cerrar',
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: widget.onClose,
          ),
        ),
        // Botón de captura
        Positioned(
          bottom: 24,
          left: 0,
          right: 0,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton.filled(
                  tooltip: 'Tomar foto',
                  onPressed: _capturando ? null : _capturar,
                  icon: _capturando
                      ? const SizedBox.square(
                          dimension: 28,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.camera_alt_rounded, size: 30),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF2F805B),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.black54,
                    fixedSize: const Size(76, 76),
                    side: const BorderSide(color: Colors.white, width: 4),
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'Tomar foto',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    shadows: [Shadow(color: Colors.black, blurRadius: 8)],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MarcoEscaneoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE5B45B)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    const largo = 36.0;
    final esquinas = [
      (Offset.zero, const Offset(largo, 0), const Offset(0, largo)),
      (Offset(size.width, 0), Offset(size.width - largo, 0),
          Offset(size.width, largo)),
      (Offset(0, size.height), Offset(largo, size.height),
          Offset(0, size.height - largo)),
      (Offset(size.width, size.height),
          Offset(size.width - largo, size.height),
          Offset(size.width, size.height - largo)),
    ];
    for (final (origen, horizontal, vertical) in esquinas) {
      canvas.drawLine(origen, horizontal, paint);
      canvas.drawLine(origen, vertical, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
