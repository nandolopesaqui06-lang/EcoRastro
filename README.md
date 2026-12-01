# EcoRastro

Aplicación móvil para registrar e identificar especies y consultar el libro de campo.

## Trabajo de Janneth Medina

Se conectó la lista del libro de especies con una pantalla de detalle:

- Al tocar una especie, se abre su detalle y se recibe el objeto seleccionado mediante el constructor.
- Desde el detalle se puede marcar o quitar la especie de favoritos. Al guardar y volver, el cambio se devuelve a la lista y se muestra un mensaje de confirmación.
- Se bloquean toques repetidos mientras se abre el detalle para evitar rutas duplicadas.
- La tarjeta del libro refleja el estado de favorito. La flecha y el gesto de retroceso permiten volver al libro.

## Ejecutar el proyecto

Con Flutter instalado, ejecuta:

```bash
flutter pub get
flutter run
```

## Recursos de Flutter

- [Documentación de Flutter](https://docs.flutter.dev/)
- [Codelab: crea tu primera aplicación Flutter](https://docs.flutter.dev/get-started/codelab)
