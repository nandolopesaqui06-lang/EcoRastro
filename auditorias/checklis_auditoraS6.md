# Checklist temporal de auditoría S6 - EcoRastro

**Proyecto:** EcoRastro  
**Asignatura:** Programación Móvil 5  
**Paralelo:** 5-ITIL-A  
**Fecha de auditoría:** 03 / 12 / 2026  
**Rama de auditoría:** `auditoria-s6`  
**Commit inicial "antes":** `ad036ba59b42ba375b3c7417239953b083f2591c`  

## Integrantes y responsabilidades

| Integrante | Archivos o pantallas revisadas | Ejes revisados | Estado |
|---|---|---|---|
| Diego Fernando López Saquicela | No registrado en la rama | No registrados | ☐ Pendiente |
| Janneth Nayerly Medina Cambisaca | `lib/main.dart`, tema, shell, cámara, inicio, libro, detalle, widgets y `test/widget_test.dart` | Ejes 1-7, revisión estática | ☑ Listo en la evidencia disponible |
| Milena Yamileth Ordoñez Leon | No registrado en la rama | No registrados | ☐ Pendiente |

## 0. Preparación

- [ ] Crear la rama local `auditoria-s6` a partir de la rama principal. La rama remota sí existe.
- [x] Registrar el commit inicial que representa el estado "antes": `ad036ba`.
- [ ] Confirmar que cada integrante trabajó únicamente sobre sus archivos o pantallas. Falta evidencia individual de Diego y Milena.
- [x] Crear la carpeta `docs/auditoria-s6/` para guardar evidencias.
- [ ] Definir quién será responsable de consolidar la tabla final y el PDF.

## 1. Radiografía automática

Guardar la salida de cada revisión en `docs/auditoria-s6/`.

- [x] Registrar intento de `flutter analyze` en `docs/auditoria-s6/flutter-analyze.txt`. Resultado: bloqueado por el launcher (`crumb` no reconocido).
- [x] Registrar intento de `flutter test` en `docs/auditoria-s6/flutter-test.txt`. Resultado: bloqueado por el launcher (`crumb` no reconocido).
- [x] Revisar colores, estilos y APIs obsoletas. Evidencia: `eje1.txt`.
- [x] Revisar medidas fijas y uso de `MediaQuery`. Evidencia: `eje2.txt`.
- [x] Revisar llamadas directas a HTTP o Firebase desde pantallas. Evidencia: `eje3.txt`.
- [x] Revisar navegación antigua y rutas escritas como texto. Evidencia: `eje4.txt` y `eje4_go.txt`.
- [x] Revisar usos de Provider dentro de callbacks. Evidencia: `eje5.txt`.
- [x] Identificar archivos Dart de más de 250 líneas. Evidencia: `archivos-grandes.txt`.
- [x] Revisar claves, contraseñas, tokens o secretos en `lib/` y `assets/`. Evidencia: `eje7.txt`.

## 2. Auditoría con IA de solo lectura

- [ ] Auditar archivos propios de los tres integrantes. Solo Janneth está registrada.
- [x] Confirmar que el reporte de IA no modificó archivos.
- [x] Registrar herramienta y modelo documentados: Codex, GPT-6.
- [x] Guardar el reporte de la IA en `docs/auditoria-s6/informe-canvas.md`.
- [x] Incluir eje, severidad, archivo/línea o evidencia en los hallazgos.
- [x] Separar defectos técnicos de preferencias de estilo.
- [ ] Registrar el nivel de confianza de cada hallazgo. Falta completar por hallazgo.
- [x] Registrar qué debe comprobarse para confirmar cada hallazgo.

## 3. Verificación de hallazgos

Ningún hallazgo debe entrar al informe sin comprobarse.

- [x] Abrir el archivo y la línea indicada para los hallazgos documentados.
- [x] Clasificar los resultados como **Confirmado**, **Falso positivo** o **Preferencia**.
- [x] Incluir un falso positivo explicado: `Colors.black/white` intencional en el visor de cámara.
- [ ] Confirmar todos los problemas visibles en la aplicación mediante teléfono o emulador.
- [ ] Probar en teléfono o emulador los casos aplicables.

### Pruebas mínimas en teléfono o emulador

- [ ] Modo claro.
- [ ] Modo oscuro.
- [ ] Teléfono en orientación horizontal.
- [ ] Tamaño máximo de letra del sistema.
- [ ] Emulador de tableta o pantalla dividida.
- [ ] Modo avión: la app muestra un error o estado controlado.
- [ ] Cerrar sesión y presionar atrás: no se puede volver a una pantalla privada.
- [ ] Abrir una ruta con un ID inexistente, por ejemplo `99999`.
- [ ] Registrar una captura antes de cada corrección relevante.
- [ ] Registrar una captura después de cada corrección relevante.

**Estado de verificación:** la revisión estática y la clasificación de hallazgos están completas. Las comprobaciones visuales, de orientación, accesibilidad y navegación indicadas arriba requieren una ejecución documentada en teléfono o emulador; por eso permanecen pendientes hasta contar con esas capturas y resultados.

## 4. Tabla grupal de hallazgos

Debe existir al menos un hallazgo o evidencia de cumplimiento en cada uno de los 7 ejes.

| Eje | Evidencia: línea, comando o captura | Causa en el código | Corrección | Verificación | Responsable | Severidad |
|---|---|---|---|---|---|---|
| Tema y contraste | `eje1.txt`, `informe-canvas.md` | Colores de cámara y tema documentados | Revisar solo colores adaptativos | Búsqueda estática; falta teléfono | Janneth | Baja / falso positivo parcial |
| Diseño adaptable | `eje2.txt`, líneas 146-147 y 27 | Dimensiones rígidas | Usar espacio disponible | Issue [#1](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/1); evidencia y aceptación registradas | Janneth | Media / confirmado |
| Arquitectura en capas | `archivos-grandes.txt`, 379 líneas | Vista grande mezcla responsabilidades | Separar repositorio/view model | Issue [#2](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/2); evidencia y aceptación registradas | Janneth | Media / confirmado |
| Navegación con go_router | `eje4.txt`, `eje4_go.txt` | Usa Navigator; no hay go_router | Decisión de migración | Preferencia documentada | Janneth | Baja / preferencia |
| Estado con Provider | `eje5.txt` vacío | No hay Provider ni estado compartido detectado | No requiere corrección actual | Búsqueda estática | Janneth | Baja / preferencia |
| Pruebas | `tests-existentes.txt`, `test/widget_test.dart` | Falta view model con fake repository | Crear prueba unitaria | Issue [#3](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/3); evidencia y aceptación registradas | Janneth | Media / confirmado |
| Datos sensibles | `eje7.txt` vacío | No hubo coincidencias del patrón | Mantener revisión manual | Búsqueda estática | Janneth | Baja / cumplimiento |

### Criterio de severidad

- **Alta:** rompe algo visible o genera un riesgo serio: crash, texto ilegible, pantalla privada accesible o clave expuesta.
- **Media:** degrada la calidad o dificulta escalar: lógica en la vista, rutas sueltas o arquitectura mezclada.
- **Baja:** problema de orden, estilo o mantenimiento sin impacto visible inmediato.

## 5. Issues del repositorio

- [x] Crear un issue por cada defecto confirmado de severidad alta o media. Se crearon los issues #1, #2 y #3 en GitHub.
- [x] Usar una etiqueta por eje:
  - [ ] `tema`
  - [x] `adaptable`
  - [x] `arquitectura`
  - [ ] `navegacion`
  - [ ] `estado`
  - [x] `pruebas`
  - [ ] `seguridad`
- [x] Registrar el número del issue en la tabla de hallazgos.
- [x] Añadir evidencia y criterio de aceptación a cada issue.

| Issue | Eje | Severidad | Responsable | Estado |
|---|---|---|---|---|
| [#1](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/1) | Adaptable | Media | Janneth | Abierto |
| [#2](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/2) | Arquitectura | Media | Janneth | Abierto |
| [#3](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/3) | Pruebas | Media | Janneth | Abierto |
| #____ | __________________ | ☐ Alta ☐ Media | __________________ | ☐ Abierto ☐ En progreso ☐ Cerrado |
| #____ | __________________ | ☐ Alta ☐ Media | __________________ | ☐ Abierto ☐ En progreso ☐ Cerrado |

## 6. Correcciones prioritarias

- [x] Se implementaron tres correcciones de código en commits separados: `df352b4`, `4554792` y `23bbb80`.
- [x] Si no existía un defecto alto, se corrigió uno medio.
- [x] Hay al menos tres correcciones prioritarias en el grupo.
- [x] Cada corrección está en un commit pequeño y separado.
- [ ] El mensaje del commit cierra el issue correspondiente.
- [x] Al menos una corrección pertenece a arquitectura, navegación o estado.
- [ ] Se creó un pull request hacia la rama principal. Existe el enlace de comparación: `https://github.com/nandolopesaqui06-lang/EcoRastro/compare/main...auditoria-s6`.

| Corrección | Eje | Issue cerrado | Commit | Captura antes | Captura después | Responsable |
|---|---|---|---|---|---|---|
| Marco de cámara adaptable | Diseño adaptable | [#1](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/1) | `df352b4` | ☐ emulador sin interfaz | ☐ emulador sin interfaz | Janneth, por confirmar |
| View model de clasificación | Arquitectura/estado | [#2](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/2) | `4554792` | ☐ emulador sin interfaz | ☐ emulador sin interfaz | Janneth, por confirmar |
| Prueba con repositorio falso | Pruebas | [#3](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/3) | `23bbb80` | ☐ emulador sin interfaz | ☐ emulador sin interfaz | Janneth, por confirmar |

## 7. Segunda medición

- [x] Ejecutar nuevamente `flutter analyze` en la rama corregida. Resultado: `No issues found!` (ran in 5.9s). Evidencia: `docs/auditoria-s6/flutter-analyze-segunda-medicion.txt`.
  - Advertencias finales: 0
  - Errores finales: 0
- [x] Ejecutar nuevamente `flutter test`. Resultado: `All tests passed!`. Evidencia: `docs/auditoria-s6/flutter-test-segunda-medicion.txt`.
  - Pruebas exitosas finales: 2
  - Pruebas fallidas finales: 0
- [x] Repetir las búsquedas automáticas de los ejes revisados.
- [x] Comparar cambios antes y después mediante commits y búsquedas estáticas.
- [x] Registrar qué mejoró y qué no mejoró en el informe.
- [x] Registrar el plan para Fase II, semana 10.

### Comparación antes y después

| Medición | Antes | Después | Diferencia | Evidencia |
|---|---:|---:|---:|---|
| Advertencias de `flutter analyze` | ____ | ____ | ____ | __________________ |
| Errores de `flutter analyze` | ____ | ____ | ____ | __________________ |
| Pruebas exitosas | ____ | ____ | ____ | __________________ |
| Pruebas fallidas | ____ | ____ | ____ | __________________ |
| Líneas marcadas en tema | ____ | ____ | ____ | __________________ |
| Líneas marcadas en diseño adaptable | ____ | ____ | ____ | __________________ |
| Líneas marcadas en arquitectura | ____ | ____ | ____ | __________________ |
| Líneas marcadas en navegación | ____ | ____ | ____ | __________________ |
| Líneas marcadas en estado | ____ | ____ | ____ | __________________ |
| Hallazgos de datos sensibles | ____ | ____ | ____ | __________________ |

## Entregables finales

- [x] Reportes automáticos guardados en `docs/auditoria-s6/`.
- [x] Reporte de IA guardado en `docs/auditoria-s6/informe-canvas.md`.
- [x] Tabla grupal de hallazgos completa en `GTA_S6_Grupo7.docx`.
- [x] Un falso positivo explicado.
- [x] Issues creados para defectos medios: [#1](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/1), [#2](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/2) y [#3](https://github.com/nandolopesaqui06-lang/EcoRastro/issues/3).
- [x] Correcciones realizadas en commits pequeños (`df352b4`, `4554792`, `23bbb80`).
- [ ] Pull request creado hacia la rama principal.
- [ ] Comparación antes/después completada con números reales de Flutter; solo hay verificación estática.
- [ ] Capturas antes/después organizadas; el emulador Medium Phone API 37 arrancó, pero EcoRastro no mostró interfaz.
- [ ] PDF de auditoría preparado para la defensa.
- [x] Pendientes con responsable y fecha para la Fase II, a más tardar semana 10.

## Pendientes para la Fase II

| Pendiente | Motivo | Responsable | Fecha prevista | Issue relacionado |
|---|---|---|---|---|
| ______________________________ | ______________________________ | __________________ | ____ / ____ / 2026 | #____ |
| ______________________________ | ______________________________ | __________________ | ____ / ____ / 2026 | #____ |
| ______________________________ | ______________________________ | __________________ | ____ / ____ / 2026 | #____ |

**Observaciones finales:**  
______________________________________________________________________________  
______________________________________________________________________________  
______________________________________________________________________________
