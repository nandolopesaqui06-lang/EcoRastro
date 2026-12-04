import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import 'result_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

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
    _iniciar();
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
      if (!mounted) {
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
    if (ctrl == null || !ctrl.value.isInitialized) return;
    if (estado == AppLifecycleState.inactive) {
      ctrl.dispose();
      setState(() => _ctrl = null);
    } else if (estado == AppLifecycleState.resumed) {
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
        // Marco guía: se adapta al espacio disponible.
        LayoutBuilder(
          builder: (context, constraints) {
            final lado = (constraints.maxWidth * 0.72)
                .clamp(140.0, 260.0)
                .clamp(0.0, constraints.maxHeight * 0.55)
                .toDouble();
            return Center(
              child: SizedBox.square(
                dimension: lado,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFE59A4A),
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            );
          },
        ),
        const Positioned(
          top: 16,
          left: 0,
          right: 0,
          child: Text(
            'Centra el animal o la planta en el marco',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          child: IconButton(
            tooltip: 'Cerrar',
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        // Botón de captura
        Positioned(
          bottom: 32,
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onTap: _capturar,
              child: Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _capturando ? Colors.grey : const Color(0xFFE59A4A),
                  border: Border.all(color: Colors.white, width: 6),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
