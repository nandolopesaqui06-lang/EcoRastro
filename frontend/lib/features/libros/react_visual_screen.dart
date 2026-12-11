import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ReactVisualScreen extends StatefulWidget {
  const ReactVisualScreen({super.key});

  @override
  State<ReactVisualScreen> createState() => _ReactVisualScreenState();
}

class _ReactVisualScreenState extends State<ReactVisualScreen> {
  late final WebViewController _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..addJavaScriptChannel(
        'EcoRastro',
        onMessageReceived: (message) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Especie seleccionada: ${message.message}')),
          );
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onWebResourceError: (error) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('No se pudo cargar la vista visual: ${error.description}')),
            );
          },
        ),
      )
      ..loadFlutterAsset('react_visuals/dist/index.html');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Vista interactiva'),
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        body: WebViewWidget(controller: _controlador),
      );
}
