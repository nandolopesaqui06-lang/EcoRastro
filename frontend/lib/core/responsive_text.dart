import 'package:flutter/widgets.dart';

/// Ajusta ligeramente el tamaño base según el ancho, manteniendo límites
/// para que la tipografía siga siendo legible en móviles y tablets.
double responsiveFontSize(BuildContext context, double baseSize) {
  final width = MediaQuery.sizeOf(context).width;
  final factor = (width / 390).clamp(0.9, 1.15);
  return baseSize * factor;
}
