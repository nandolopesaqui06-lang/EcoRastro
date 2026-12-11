# Plan de revisión y corrección de recursos

## Proyecto

EcoRastro, revisión del proyecto Flutter ubicado en `frontend/`.

Fecha de revisión: 10 de diciembre de 2026.

## Reparto de la revisión

Los nombres reales deben reemplazar los marcadores antes de subir el trabajo:

| Revisor | Pantallas y alcance |
|---|---|
| Integrante 1, por asignar | Inicio, login, Libro y detalle de especies |
| Integrante 2, por asignar | Mapa, cámara y sonidos |
| Integrante 3, por asignar | Paneles de administrador y experto |
| Integrante 4, por asignar | `pubspec.yaml`, Android, fuentes, íconos y tamaño del APK |

## Lista de 12 puntos

| Ítem | Estado | Evidencia y conclusión |
|---:|---|---|
| 1 | Cumple | `frontend/pubspec.yaml:64-66` declara `data/dataset_flora_fauna.csv` y `react_visuals/dist/`, que son los assets usados por el cargador CSV y el WebView React. |
| 2 | No cumple | `frontend/lib/features/libros/data/csv_especies_loader.dart:8` y `frontend/lib/features/libros/react_visual_screen.dart:31` contienen rutas literales de assets. Deben centralizarse en constantes. |
| 3 | Cumple con alcance limitado | No hay fotografías PNG de interfaz empaquetadas. El ícono Android sí tiene variantes `mdpi`, `hdpi`, `xhdpi`, `xxhdpi` y `xxxhdpi`. |
| 4 | No aplica | No se encontraron fotografías empaquetadas en `frontend/assets` ni en los recursos Android revisados. |
| 5 | No aplica | No existe un logotipo PNG/SVG de interfaz; solo se encontró el ícono de Flutter. Debe revisarse cuando se incorpore el logo corporativo. |
| 6 | Cumple parcialmente | No hay assets declarados sin referencia conocida. `assets/species.json` existe, pero no está declarado ni usado; debe eliminarse o incorporarse formalmente. |
| 7 | No cumple | `frontend/pubspec.yaml:41` usa `google_fonts`, pero no existe una carpeta de fuentes ni una declaración `fonts:` con archivos por peso. |
| 8 | Cumple | `frontend/lib/core/theme.dart:41-55` aplica Nunito y Montserrat desde `AppTheme`, no de forma repetida en cada widget. |
| 9 | No cumple | No existen archivos `.arb`. La búsqueda de `Text`, `label` y `tooltip` encontró textos visibles distribuidos en 16 archivos Dart; por ejemplo, `admin_dashboard.dart` tiene 39 coincidencias, `expert_dashboard.dart` 20, `home_screen.dart` 19, `result_screen.dart` 17 y `book_screen.dart` 16. |
| 10 | No cumple | Hay interpolaciones y textos de cantidades en widgets, por ejemplo el progreso del Libro; no existe `intl`, pluralización ni formato de fechas/montos por idioma. |
| 11 | No cumple | `frontend/lib/main.dart:32-37` crea `MaterialApp`, pero no define `localizationsDelegates` ni `supportedLocales`. |
| 12 | No cumple | `frontend/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png` es el ícono azul predeterminado de Flutter, no un ícono corporativo de EcoRastro. |

## Hallazgos y plan priorizado

| Ítem | Evidencia | Causa | Corrección concreta | Prioridad | Responsable |
|---:|---|---|---|---|---|
| 9 | No hay `.arb`; textos repartidos en 16 archivos Dart. | Los textos se escribieron directamente en widgets. | Crear `lib/l10n/app_es.arb` y `app_en.arb`, activar generación de localizaciones y reemplazar textos visibles, tooltips y etiquetas. | Alta | Integrante 1, por asignar |
| 11 | `main.dart:32-37` no declara idiomas ni delegados. | `MaterialApp` quedó con configuración predeterminada. | Agregar `flutter_localizations`, `localizationsDelegates` y `supportedLocales` con español primero. | Alta | Integrante 4, por asignar |
| 7 | No existe `fonts/` ni pesos declarados; `pubspec.yaml:41` usa carga dinámica. | La tipografía depende de la dependencia y puede cambiar o fallar offline. | Descargar Montserrat y Nunito, guardar pesos usados en `assets/fonts/`, declararlos en `pubspec.yaml` y mantener el tema como único punto de aplicación. | Alta | Integrante 4, por asignar |
| 12 | Ícono `ic_launcher.png` coincide con Flutter. | No se creó identidad visual Android. | Crear un ícono EcoRastro y generar las cinco densidades con una herramienta de iconos; actualizar recursos `mipmap-*`. | Alta | Integrante 3, por asignar |
| 2 | Rutas literales en el loader CSV y WebView. | No existe un registro central de rutas. | Crear `lib/core/config/app_assets.dart` y usar constantes para CSV, React dist y futuras imágenes. | Alta | Integrante 2, por asignar |
| 10 | Cantidades interpoladas en widgets; no hay `intl`. | No se modelaron plurales ni formatos regionales. | Añadir mensajes pluralizables en ARB y formatear fechas/montos con `intl`. | Media | Integrante 1, por asignar |
| 3 | No hay fotografías de interfaz; el único recurso con densidades es el ícono. | Aún no se incorporó un sistema de imágenes de especies. | Si se agregan fotos, conservar una fuente de hasta 1080 px y variantes 2x/3x o WebP/SVG según el uso. | Media | Integrante 2, por asignar |
| 4 | No hay fotos empaquetadas para medir. | El catálogo usa datos y tarjetas, no imágenes reales. | Antes de incorporar fotos, comprimirlas y documentar dimensiones máximas por pantalla. | Media | Integrante 2, por asignar |
| 5 | No hay logotipo independiente para revisar en ambos temas. | La identidad gráfica no está separada como asset. | Incorporar logo SVG/PNG transparente, probarlo en `AppTheme.light` y `AppTheme.dark`, y agregar una prueba visual. | Media | Integrante 3, por asignar |
| 6 | `frontend/assets/species.json` no se declara ni se referencia. | Recurso heredado sin decisión de propiedad. | Eliminarlo si el CSV es la fuente única, o declarar un repositorio JSON si se usará como catálogo offline. | Baja | Integrante 4, por asignar |

## Acción de prioridad alta para GPE S7

| Integrante | Corrección del jueves | Pantalla o área |
|---|---|---|
| Integrante 1, por asignar | Migrar textos del Libro, detalle e inicio a ARB. | Inicio, Libro y detalle |
| Integrante 2, por asignar | Centralizar rutas de CSV, React y mapa. | Libro, mapa y cámara |
| Integrante 3, por asignar | Sustituir el ícono predeterminado por el ícono EcoRastro. | Android y splash |
| Integrante 4, por asignar | Configurar localización en `MaterialApp` y empaquetar fuentes. | Configuración global |

## Medición del tamaño

Comando solicitado:

```powershell
flutter build apk --analyze-size --release
```

Resultado de esta revisión: el proceso no devolvió un resumen y tuvo que detenerse en el entorno de auditoría. Por tanto, no se inventa un porcentaje de assets. Como dato auxiliar, el APK debug existente mide `155,013,610` bytes; no es válido como sustituto del análisis release.

Mejora propuesta: ejecutar el comando en una PowerShell local con red y Gradle disponible, guardar el archivo JSON generado por Flutter y revisar específicamente el nodo de assets. Eliminar `species.json` si no se usa, empaquetar las fuentes y comprimir futuras imágenes reducirá el tamaño.

## Indicador de escalabilidad

| Cambio | Archivos que habría que tocar hoy | Después de corregir |
|---|---:|---:|
| Cambiar el logotipo | 5 archivos `mipmap-*` | 1 fuente del logo más la generación automática |
| Cambiar la tipografía | 1 archivo de tema, con dependencia gestionada en `pubspec.yaml` | 1 tema y archivos de fuente centralizados |
| Cambiar el texto del botón principal | 1 widget Dart | 1 archivo ARB por idioma, sin modificar widgets |

El indicador mejora porque la lógica visual y los textos dejan de estar dispersos; el número de archivos no siempre disminuye, pero el cambio deja de exigir tocar código de interfaz.

## Enlace al plan del repositorio

Este documento es el plan que debe publicarse en el repositorio dentro de `GTA S7/plan_recursos.md`. Si el repositorio remoto usa un issue o pull request, agregar aquí el enlace antes de entregar el PDF.
