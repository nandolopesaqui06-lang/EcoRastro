# AuditorÃ­a S6 â€” EcoRastro

> Borrador de entrega del grupo. Completar responsables y verificaciones en dispositivo antes de subir a Canvas. La revisiÃ³n estÃ¡ limitada al estado local del repositorio.

## Paso 0. Punto de partida

- Rama actual al iniciar: `main`.
- Commit base (â€œantesâ€): `ad036ba59b42ba375b3c7417239953b083f2591c` (Refactor: estado del favorito en detalle de especie).
- Se intentÃ³ crear `auditoria-s6`, pero el entorno rechazÃ³ la escritura en `.git` (`Permission denied`). La rama no quedÃ³ creada; repetir este paso en Git Bash con permisos de escritura.
- HabÃ­a un cambio previo en el Ã¡rbol de trabajo: `DIAGNOSTICO_REFACTOR_DETALLE.md` figura eliminado. Se dejÃ³ intacto.

## Paso 1. RadiografÃ­a automÃ¡tica

Los archivos de evidencia reunidos estÃ¡n junto a este informe, dentro de `docs/auditoria-s6/`. `flutter analyze` y `flutter test` no pudieron ejecutarse: el launcher disponible terminÃ³ con `"crumb" no se reconoce como un comando interno o externo`. Por tanto, sus archivos registran el error de entorno, no resultados de Flutter.

Las bÃºsquedas se hicieron con PowerShell sobre `lib/` y `assets/`, equivalentes a los patrones indicados. Para conteos y lÃ­neas, consultar los archivos `eje*.txt`, `archivos-grandes.txt` y `tests-existentes.txt`.

| Comando/eje | Archivo de evidencia | Resultado observado |
|---|---|---|
| `flutter analyze` | `flutter-analyze.txt` | No ejecutado: falla el launcher (`crumb` no reconocido). |
| `flutter test` | `flutter-test.txt` | No ejecutado: falla el launcher (`crumb` no reconocido). |
| Eje 1: colores, estilos y APIs | `eje1.txt` | Hay colores de marca y algunos estilos/colores locales. No aparece `withOpacity`, `surfaceVariant`, `textScaleFactor`, `primarySwatch` ni `useMaterial3: false` en esta bÃºsqueda. |
| Eje 2: medidas y MediaQuery | `eje2.txt` | TamaÃ±o fijo de 260Ã—260 en cÃ¡mara y alto fijo 300 en resultado. Usa `MediaQuery.sizeOf`, no `MediaQuery.of`. |
| Eje 3: red/Firebase | `eje3.txt` | Sin coincidencias para HTTP o `FirebaseFirestore.instance`. |
| Eje 4: navegaciÃ³n | `eje4.txt`, `eje4_go.txt` | Hay `Navigator`/`MaterialPageRoute`; no aparecen llamadas `context.go/push` con ruta literal ni dependencia de `go_router` en `pubspec.yaml`. |
| Eje 5: Provider | `eje5.txt` | Sin coincidencias para `context.watch/read` o `Provider.of`. |
| Archivos grandes | `archivos-grandes.txt` | `lib/features/book/book_screen.dart` tiene 379 lÃ­neas; el siguiente archivo mÃ¡s largo, 205. |
| Eje 7: secretos | `eje7.txt` | Sin coincidencias del patrÃ³n en `lib/` y `assets/`. La bÃºsqueda por palabras clave no sustituye una revisiÃ³n de secretos. |

## Paso 2. RevisiÃ³n IA de solo lectura

- Herramienta: Codex (esta sesiÃ³n).
- Modelo: GPT-6.
- Archivos prioritarios revisados: `lib/main.dart`, `lib/core/theme.dart`, `lib/core/app_shell.dart`, `lib/core/responsive_text.dart`, pantallas de cÃ¡mara, inicio, libro y detalle, widgets de especies, datos de especies y `test/widget_test.dart`.
- Alcance: revisiÃ³n estÃ¡tica de los archivos listados y bÃºsquedas del paso 1. No se hizo una auditorÃ­a exhaustiva lÃ­nea por lÃ­nea de todos los archivos.

## Pasos 3 y 4. Hallazgos verificados y tabla grupal

ClasificaciÃ³n estÃ¡tica: â€œConfirmado en cÃ³digoâ€ solo afirma lo observado en el repositorio; no implica verificaciÃ³n en telÃ©fono. La columna de verificaciÃ³n de dispositivo queda pendiente porque no se conectÃ³ un telÃ©fono ni se ejecutÃ³ un emulador durante esta revisiÃ³n.

| Eje | Evidencia (lÃ­nea de cÃ³digo, salida o captura) | Causa en el cÃ³digo | CorrecciÃ³n | VerificaciÃ³n | Responsable |
|---|---|---|---|---|---|
| 1. Tema, contraste y accesibilidad | `lib/core/theme.dart:4-22` define paleta propia y temas claro/oscuro. `lib/features/camera/camera_screen.dart:106,122,161,169` usa fondo negro y elementos blancos. `eje1.txt`. | Los colores de marca se escriben como constantes; la cÃ¡mara usa negro/blanco para el visor. El patrÃ³n de `Colors.*` no prueba por sÃ­ mismo un problema de contraste. **Falso positivo del grep:** `Colors.black` como fondo del preview es intencional en una pantalla de cÃ¡mara. | Mantener los colores de marca centralizados en el tema; comprobar contraste del texto sobre el fondo de cÃ¡mara en ambos temas. Reemplazar solo colores de contenido que deban adaptarse al `ColorScheme`. | **Confirmado en cÃ³digo** que existen tema claro y oscuro (`main.dart:24-26`) y colores intencionales de cÃ¡mara. **Pendiente:** capturas en claro/oscuro y con escala de texto mÃ¡xima. | Janneth Medina |
| 2. DiseÃ±o adaptable | `lib/features/camera/camera_screen.dart:146-147` fija el marco en 260Ã—260; `lib/features/camera/result_screen.dart:27` fija una altura de 300. `lib/core/responsive_text.dart:6` usa `MediaQuery.sizeOf`. `eje2.txt`. | Hay dimensiones rÃ­gidas que pueden no caber en pantallas estrechas, horizontales o divididas. En otros archivos hay `SafeArea` y `LayoutBuilder`, asÃ­ que no se generaliza a toda la app. | Dimensionar el marco desde el espacio disponible (por ejemplo, `LayoutBuilder`) y permitir que el contenido del resultado se adapte o desplace. | **Confirmado en cÃ³digo**. **Pendiente:** horizontal, letra mÃ¡xima y tableta/pantalla dividida; registrar overflow o captura. | Integrante de cÃ¡mara: por asignar |
| 3. Arquitectura en capas | `eje3.txt` no tiene coincidencias de red/Firebase. `lib/features/libros/data/especies_data.dart` contiene datos locales. `lib/features/book/book_screen.dart` mantiene una lista local dentro del estado. | No se encontrÃ³ acceso directo a HTTP/Firebase desde widgets. Los datos de especies estÃ¡n escritos localmente y la pantalla grande mezcla datos e interfaz. No hay evidencia de un repositorio o view model para probar por separado. | Si los datos pasan a persistencia o crecen, moverlos a repositorio e inyectar la dependencia en un view model. Dividir `book_screen.dart` por responsabilidades. | **Confirmado en cÃ³digo** por bÃºsqueda y lectura. Sin llamadas de red, la prueba de modo aviÃ³n no aplica a carga remota; probar que la pantalla abre y explicar que usa datos locales. | Janneth Medina |
| 4. NavegaciÃ³n | `lib/features/home/home_screen.dart:36-38`, `lib/features/camera/camera_screen.dart:81-83`, `lib/features/book/book_screen.dart:253-254` usan `Navigator`/`MaterialPageRoute`. `pubspec.yaml` no declara `go_router`; `eje4_go.txt` vacÃ­o. | La app usa navegaciÃ³n imperativa sin `go_router`; no hay mezcla observada de ambos sistemas ni rutas `:id`. **Preferencia, no defecto confirmado:** adoptar `go_router` podrÃ­a centralizar rutas, pero el criterio de mezcla no se incumple en el estado actual. | Si el equipo decide migrar, centralizar rutas y hacer la migraciÃ³n completa; mientras tanto, documentar que el router actual es `Navigator`. | **Confirmado en cÃ³digo** que no hay `go_router` ni rutas dinÃ¡micas encontradas. **Pendiente:** prueba de atrÃ¡s/cierre de sesiÃ³n solo si existe sesiÃ³n privada; no se encontrÃ³ flujo de inicio/cierre de sesiÃ³n en el alcance revisado. | Integrante de navegaciÃ³n: por asignar |
| 5. Estado con Provider | `eje5.txt` vacÃ­o; `pubspec.yaml` no declara Provider. `lib/features/book/book_screen.dart` usa estado local del widget. | No se encontrÃ³ Provider, variables de sesiÃ³n globales ni callbacks con `context.watch`. Tampoco se observÃ³ un view model con `notifyListeners()`. | No requiere correcciÃ³n por los criterios buscados. Si se incorpora estado compartido, elegir e implementar un patrÃ³n de forma consistente. | **Confirmado en cÃ³digo** mediante bÃºsqueda y dependencias. | Janneth Medina |
| 6. Pruebas | `test/widget_test.dart:1-19` contiene una prueba widget de inicio. `test/` solo lista `widget_test.dart`; no hay view model/repositorio falso en el cÃ³digo revisado. | Existe una prueba, pero no una prueba unitaria de view model con repositorio falso; todavÃ­a no se encontrÃ³ esa capa para probar. `flutter test` no pudo correr por el error del launcher. | Crear una interfaz de repositorio, un view model que reciba esa dependencia por constructor y un fake en tests; luego probar estados/acciones del view model. | **Confirmado en cÃ³digo** que hay una prueba widget y no se encontrÃ³ prueba de view model. **Pendiente:** volver a ejecutar `flutter test` en un SDK funcional. | Janneth Medina |
| 7. Datos sensibles | `eje7.txt` vacÃ­o para el patrÃ³n de claves, password, secret y bearer en `lib/` y `assets/`. | La bÃºsqueda no encontrÃ³ coincidencias. Esto es evidencia de bÃºsqueda, no prueba absoluta de ausencia de credenciales con otros nombres o formatos. | Mantener secretos fuera del repositorio; si se usan credenciales, cargarlas desde configuraciÃ³n segura y revisar el historial si alguna se expuso. | **Confirmado para el patrÃ³n ejecutado**; completar revisiÃ³n manual si hay archivos de configuraciÃ³n o claves fuera de esas carpetas. | Janneth Medina |

### Pruebas manuales del paso 3 pendientes

Completar por integrante en las pantallas asignadas, adjuntando capturas y anotando dispositivo/emulador:

- [ ] Modo claro y modo oscuro.
- [ ] TelÃ©fono en horizontal.
- [ ] Escala de texto del sistema al mÃ¡ximo.
- [ ] Tableta o pantalla dividida.
- [ ] Modo aviÃ³n: estado de error o carga indefinida. La app revisada no contiene llamadas HTTP/Firebase detectadas.
- [ ] Cerrar sesiÃ³n y usar AtrÃ¡s: confirmar que no vuelve a una pantalla privada. No se encontrÃ³ flujo de sesiÃ³n en el alcance revisado.
- [ ] Abrir un identificador inexistente (p. ej., `99999`), si se agrega/encuentra una ruta con `:id`. No se detectaron rutas `:id`.

### Plan de correcciÃ³n sugerido

1. Resolver el entorno Flutter y guardar salidas reales de `flutter analyze` y `flutter test`.
2. Hacer adaptable el marco de cÃ¡mara y el bloque de imagen/resultado; verificar orientaciÃ³n, tableta y texto grande.
3. Separar datos/UI de `lib/features/book/book_screen.dart` e introducir repositorio/view model solo si se va a probar esa lÃ³gica.
4. Completar capturas de los modos claro/oscuro y matriz manual; decidir en grupo si migrar a `go_router`.

## Evidencia adjunta

- `commit-antes.txt`
- `flutter-comando.txt`, `flutter-analyze.txt`, `flutter-test.txt`
- `eje1.txt`, `eje2.txt`, `eje3.txt`, `eje4.txt`, `eje4_go.txt`, `eje5.txt`, `eje7.txt`
- `archivos-grandes.txt`, `tests-existentes.txt`

## Actualización posterior a la auditoría

Se implementaron correcciones en la rama `auditoria-s6`:

- `df352b4`: marco de cámara adaptable con `LayoutBuilder`.
- `4554792`: clasificación fuera de `build()` mediante repositorio y view model inyectables; imagen de resultado con `AspectRatio`.
- `23bbb80`: prueba unitaria del view model con `FakeClassificationRepository`.

La verificación de `flutter analyze` y `flutter test` sigue pendiente porque el launcher local no completa y no genera `.dart_tool/package_config.json`. Tampoco hay capturas físicas antes/después, issues externos ni pull request verificables.
