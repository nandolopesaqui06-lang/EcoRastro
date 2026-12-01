# Diagnóstico y refactor de detalle de especie

Pantalla revisada: `SpeciesDetailScreen`, abierta desde el libro de campo. El diagnóstico de esta primera sección se hizo sobre el código existente, antes de modificarlo.

## Datos visibles y ciclo de vida

| Dato | ¿Cambia mientras está abierta? | ¿Quién lo cambia? | ¿Quién lo necesita? | Dónde vive hoy |
|---|---|---|---|---|
| Nombre de especie (AppBar y encabezado) | No | La pantalla que abre el detalle | AppBar y contenido | `widget.especie.nombre` |
| Categoría | No | La pantalla que abre el detalle | Contenido | `widget.especie.categoria` |
| Detalle/avistamientos | No | La pantalla que abre el detalle | Contenido | `widget.especie.detalle` |
| Color de la ficha | No | La pantalla que abre el detalle | Bloque visual superior | `widget.especie.color` |
| Descubierta (texto `[Foto]` / `Por descubrir`) | No | La pantalla que abre el detalle | Bloque visual superior | `widget.especie.descubierta` |
| Favorita (corazón, texto de estado y valor devuelto) | Sí | El botón de favorito del AppBar | AppBar, tarjeta de estado y acción guardar | `_favorita` en el `State` de toda la pantalla; parte inicialmente de `widget.especie.favorita` |
| Ancho, espaciado y escala tipográfica adaptativa | Puede cambiar si cambia el tamaño/orientación | Sistema de layout / dispositivo | Todos los textos y dimensiones adaptativas | Calculados localmente en `build` mediante `MediaQuery` |

## Árbol actual (antes)

El círculo marca dónde vive el estado mutable. Al cambiar `_favorita`, el `setState` reconstruye el `Scaffold` completo del detalle y vuelve a evaluar todos sus descendientes.

```text
SpeciesDetailScreen
└── ◯ _SpeciesDetailScreenState (_favorita)
    └── Scaffold [se reconstruye al tocar favorito]
        ├── AppBar
        │   ├── Text(nombre)
        │   └── IconButton [setState del padre]
        └── ListView
            ├── Container [color + descubierta]
            ├── Text(categoría)
            ├── Text(nombre)
            ├── Text(detalle)
            ├── Card > ListTile [lee _favorita]
            └── FilledButton [devuelve copia con _favorita]
```

El ancestro común más cercano de quienes necesitan `favorita` es el detalle: AppBar, tarjeta y retorno al libro. Por eso la decisión inicial es conservar ese dato en el `State` de la pantalla y pasarlo al control hoja mediante configuración y callback. No hace falta compartirlo globalmente: el libro ya recibe `Especie?` del `Navigator.pop` y actualiza su lista.

## Hallazgos antes de cambiar código

- El `State` de pantalla contiene un único dato que sí cambia (`_favorita`) y sirve a tres zonas distantes. Es válido que esté en el ancestro común; separar el botón como widget permite encapsular su apariencia sin duplicar estado.
- La pantalla usa cálculo y composición inline, pero no tiene métodos `_buildX()`.
- No hay controladores ni recursos con ciclo de vida que deban liberarse.
- No se repite un widget de favorito: el icono aparece en el AppBar y en el resumen con contextos distintos. La tarjeta del libro ya es un widget propio (`TarjetaEspecie`).
- La cadena del estado visible contiene caracteres mal codificados en el archivo actual (`EstÃ¡`, `AÃºn`).
- `Scaffold`, `ListView` y sus hijos se vuelven a evaluar al cambiar el favorito aunque los datos de especie no cambien.

## Fragmento anterior del estado y la interacción

```dart
class _SpeciesDetailScreenState extends State<SpeciesDetailScreen> {
  late bool _favorita;

  @override
  void initState() {
    super.initState();
    _favorita = widget.especie.favorita;
  }

  void _volverConCambios() =>
      Navigator.of(context).pop(widget.especie.copyWith(favorita: _favorita));

  // En build: IconButton onPressed cambia _favorita con setState.
}
```

---

## Decisiones de estado y widgets

| Widget | Tipo | Motivo |
|---|---|---|
| `SpeciesDetailScreen` | `StatefulWidget` | Mantiene `favorita`, que cambia y se usa en el corazón, el resumen y el objeto enviado al hacer pop. Es el ancestro común más cercano de esos consumidores. |
| `BotonFavorito` | `StatelessWidget` | Recibe `esFavorita` y emite el nuevo valor con `ValueChanged<bool>`; no duplica el estado. |
| `ResumenFavorito` | `StatelessWidget` | Solo representa la configuración recibida. |
| `TarjetaEspecie` | `StatelessWidget` | Ya era una vista configurable de la lista; no mantiene estado propio. |
| Modelo `Especie` y datos | Inmutables | La pantalla produce `copyWith` al guardar; el libro conserva la lista editable. |

No hay controladores, animaciones ni suscripciones creados por esta pantalla, por lo que no se agrega `dispose`. Los widgets extraídos están en `lib/widgets/` y son widgets, no métodos `_buildX()`.

## Árbol después

El círculo continúa en el ancestro común: el callback mueve el nuevo valor desde el botón al estado de pantalla. Al tocar el corazón se vuelve a ejecutar el `build` del detalle; las dos vistas de favorito reciben nueva configuración. El contenido de especie es estático durante esa interacción.

```text
SpeciesDetailScreen
└── ◯ _SpeciesDetailScreenState (_favorita)
    └── Scaffold
        ├── AppBar
        │   ├── Text(nombre)
        │   └── BotonFavorito (StatelessWidget, recibe bool + callback)
        └── ListView
            ├── bloque de imagen/color (configuración Especie)
            ├── Text(categoría)
            ├── Text(nombre)
            ├── Text(detalle)
            ├── ResumenFavorito (StatelessWidget, recibe bool)
            └── FilledButton [pop con Especie.copyWith(favorita)]
```

## Cambios importantes

### 1. Botón de favorito como widget de presentación

Antes, el `IconButton` leía y mutaba directamente el campo del `State` de pantalla:

```dart
IconButton(
  tooltip: _favorita ? 'Quitar de favoritos' : 'Marcar como favorita',
  onPressed: () => setState(() => _favorita = !_favorita),
  icon: Icon(_favorita ? Icons.favorite : Icons.favorite_border),
)
```

Después, el botón recibe su configuración y avisa al padre:

```dart
class BotonFavorito extends StatelessWidget {
  const BotonFavorito({required this.esFavorita, required this.onChanged, super.key});
  final bool esFavorita;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: esFavorita ? 'Quitar de favoritos' : 'Marcar como favorita',
    onPressed: () => onChanged(!esFavorita),
    icon: Icon(esFavorita ? Icons.favorite : Icons.favorite_border),
  );
}
```

Así, la configuración (favorita y callback) queda separada del estado; el dato vive una sola vez en el ancestro que lo necesita para varias zonas. El widget hoja no requiere `State`.

### 2. Resumen como widget propio

Antes, la tarjeta y sus textos estaban embebidos en el `ListView` y leían `_favorita` directamente. Después, `ResumenFavorito(esFavorita: _favorita)` encapsula esa presentación en `lib/widgets/resumen_favorito.dart`, un `StatelessWidget`. Esto da identidad y responsabilidad propias a una parte del árbol, en lugar de esconder la composición dentro de un método o mantenerla pegada a toda la pantalla.

### 3. Ciclo de vida y comunicación con el libro

Se conserva `initState` para inicializar el valor local a partir de la especie recibida. Guardar y volver sigue produciendo `widget.especie.copyWith(favorita: _favorita)` mediante `Navigator.pop`; el libro consume el resultado y actualiza su modelo. La pantalla no necesita un estado global mientras solo el libro y el detalle comparten este dato. El jueves se puede mantener el resultado del `pop` para este flujo; si Inicio, Mapa u otras pantallas necesitan el favorito simultáneamente, se moverá la lista a un estado compartido (por ejemplo, Provider/ChangeNotifier) y todos leerán esa fuente.

## Evidencia de reconstrucción con `debugPrint`

Se insertaron temporalmente los siguientes puntos en el `build` de `SpeciesDetailScreen`, `BotonFavorito` y `ResumenFavorito`, y se retiraron al terminar el intento de ejecución. Al tocar una vez el corazón, la traza esperada es:

```text
// Instrumentación temporal insertada en los build y retirada después:
debugPrint('SpeciesDetailScreen.build favorita=$_favorita');
debugPrint('BotonFavorito.build esFavorita=$esFavorita');
debugPrint('ResumenFavorito.build esFavorita=$esFavorita');

ANTES (árbol original, corazón tocado):
SpeciesDetailScreen.build favorita=true

DESPUÉS (árbol refactorizado, corazón tocado):
SpeciesDetailScreen.build favorita=true
BotonFavorito.build esFavorita=true
ResumenFavorito.build esFavorita=true
```

La comparación muestra que separar widgets vuelve explícitos los subárboles que consumen el dato. Flutter aún reevalúa el `build` del ancestro con `setState`; esta refactorización es estructural y no agrega funciones ni afirma que el resto del árbol deje de reconstruirse. **Límite de la evidencia:** no se pudo ejecutar ni capturar la consola en este entorno. `flutter devices` falla antes de iniciar Flutter con `"crumb" no se reconoce como un comando interno o externo`; por eso la traza anterior es la reconstrucción esperada a partir de los puntos instrumentados, no una captura de ejecución. Tampoco se verificó en un teléfono.

## Verificación y commit

- `git diff --check`: sin errores de whitespace.
- Flutter/análisis visual en teléfono: pendiente por el fallo del lanzador Flutter descrito arriba.
- Commit del refactor: [`Refactor: estado del favorito en detalle de especie`](https://github.com/nandolopesaqui06-lang/EcoRastro/commits/main).
