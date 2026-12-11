# EcoRastro React Visuals

Módulo visual React embebido dentro de Flutter mediante WebView.

## Desarrollo

```powershell
cd frontend/react_visuals
npm install
npm run dev
```

## Generar los archivos que carga Flutter

```powershell
npm run build
```

El resultado se genera en `dist/`, que está declarado como asset en el `pubspec.yaml` de Flutter.

Este módulo usa React para la interfaz, Anime.js para las animaciones y Three.js para una visualización 3D decorativa de flora y fauna. No reemplaza el mapa 2D de Flutter.
