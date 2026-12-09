# EcoRastro

El repositorio está organizado por áreas:

- `frontend/`: aplicación Flutter y sus plataformas compatibles.
- `backend/`: espacio para el futuro servidor y datos de origen. Actualmente no hay un servicio backend implementado; `data/dataset_flora_fauna.csv` es el conjunto de datos disponible.

La aplicación Flutter vive únicamente en `frontend/`. La carpeta raíz contiene la documentación y el espacio para servicios futuros.

Para ejecutarla:

```powershell
cd frontend
flutter pub get
flutter run
```

## Arquitectura evolutiva

El frontend usa una organización por funcionalidades:

- `lib/core/`: tema, navegación y componentes compartidos.
- `lib/features/<funcionalidad>/`: cada módulo de negocio aislado.
- `lib/features/libros/data/`: lectura del CSV y futuras fuentes de datos.
- `lib/features/libros/domain/`: contratos y reglas de filtrado, sin dependencia de Flutter.
- `lib/features/libros/presentation/`: pantallas y widgets de interfaz.

El libro depende de `EspecieRepository`, no directamente del CSV. Para conectar una API o una base de datos, crea otra implementación de ese contrato y pásala a `BookScreen`; la interfaz y los filtros no necesitan reescribirse.
