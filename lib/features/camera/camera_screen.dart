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
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.scrim,
      body: SafeArea(child: _contenido()),
    );
  }

  Widget _contenido() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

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
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onPrimary,
                ),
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
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              border: Border.all(color: colorScheme.secondary, width: 3),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
        Positioned(
          top: 16,
          left: 0,
          right: 0,
          child: Text(
            'Centra el animal o la planta en el marco',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onPrimary,
            ),
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          child: IconButton(
            tooltip: 'Cerrar',
            icon: Icon(Icons.close, color: colorScheme.onPrimary),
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
                  color: _capturando
                      ? colorScheme.surfaceContainerHighest
                      : colorScheme.secondary,
                  border: Border.all(color: colorScheme.onPrimary, width: 6),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
