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
cd frontend
flutter pub get
flutter run
```

La raíz del repositorio no es un proyecto Flutter; el `pubspec.yaml` está dentro de esta carpeta.

## Estructura para crecer

Cada funcionalidad está aislada en `lib/features`. En el módulo `libros`, la pantalla consume el contrato `EspecieRepository` ubicado en `domain/`; la implementación actual (`data/asset_especie_repository.dart`) lee el CSV. Para cambiar a una API o base de datos, agrega otra implementación del contrato sin acoplarla a la pantalla. Las reglas de búsqueda y filtros viven en `domain/filtro_especies.dart`, por lo que pueden probarse y extenderse de forma independiente.

## Acceso

La app muestra un formulario de inicio de sesión común para los perfiles de usuario, experto y administrador. El formulario valida correo y contraseña, pero aún no autentica cuentas: eso requiere conectar un servicio de autenticación en `backend/`. Mientras se prepara, se puede entrar a la app con **Explorar como invitado**.

### Demos de roles

En la pantalla de acceso están disponibles los botones **Admin** y **Experto** para abrir los paneles de demostración sin credenciales.

- El panel admin filtra los avistamientos, muestra frecuencia por especie y calcula el resumen del mes seleccionado.
- El panel experto permite validar observaciones de baja confianza o dejarlas para revisión posterior.
- Registros, usuarios y coordenadas son ficticios. Las decisiones del experto y el informe solo existen durante la sesión; todavía no se guardan en el backend.

### Flora y reconocimiento

El libro de campo ahora incluye una categoría **Flora** y las fichas muestran nombre común, científico, familia, orden y descripción. Las fichas de plantas también presentan los campos comestible, medicinal y toxicidad. Cuando no existe una fuente confirmada, se indica que falta verificar; no debe usarse la app para decidir si se puede consumir una planta.

La identificación de fotografía continúa siendo simulada y por ahora devuelve el perfil demo del colibrí. El catálogo y la pantalla de resultados ya tienen los campos para mostrar una ficha cuando se conecte el modelo real.

### Audio de aves

La pestaña **Sonidos** graba hasta 30 segundos desde el micrófono y conserva el audio temporalmente en memoria. El modelo de identificación acústica todavía no está conectado. Para instalar dependencias ejecuta `flutter pub get` desde esta carpeta; en Android e iOS se solicita permiso del micrófono.

### Fuentes del catálogo demo

- [Plants of the World Online de Kew: *Podocarpus oleifolius*](https://powo.science.kew.org/taxon/263553-1) y [*Cinchona pubescens*](https://powo.science.kew.org/taxon/urn:lsid:ipni.org:names:746872-1).
- [Xiloteca de la Universidad Nacional de Loja: romerillo](https://xiloteca.unl.edu.ec/especie/informacion/detallada/4a69e173-8214-44e4-8007-7d5b70e7c5e3/).
- [Lozano, Delgado y Aguirre: flora endémica del Parque Nacional Podocarpus](https://lyonia.org/Archives/Lyonia%203%282%29%202003%28145-308%29/Lozano%2C%20P.%2C%20T.%20Delgado%20%26%20Z.%20Aguirre%3B%20Lyonia%203%282%29%202003%28255-2640.pdf).

## Recursos de Flutter

- [Documentación de Flutter](https://docs.flutter.dev/)
- [Codelab: crea tu primera aplicación Flutter](https://docs.flutter.dev/get-started/codelab)
