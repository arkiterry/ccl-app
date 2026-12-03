# CCL · Market Intelligence v0.2 (PWA)

Actualización de la PWA original. Conserva sus módulos y añade lectura de informes por secciones, controles de voz y Laboratorio CCL.

## Novedades v0.2
- Un botón para leer el informe completo y un botón independiente para cada apartado detectado.
- Detecta encabezados numerados (1., 2), Punto 3, encabezados Markdown, etc. No está limitado a 14 apartados: crea tantos botones como secciones encuentre.
- Controles de pausar, continuar, detener y velocidad de lectura (0,9× a 1,5×).
- Laboratorio CCL: seguimiento de Salesforce/valoración, Bitcoin/estabilización, semiconductores y demanda laboral MongoDB/Salesforce; registro de evidencia, estado e invalidación.
- Watchlist ampliada: Alphabet, NVIDIA, Palo Alto, Salesforce, AMD, MongoDB, SLS, Bitcoin, Solana y oro.
- Conserva hipótesis, cartera manual, informes locales, exportación e integración de gráficos TradingView.

## Actualizar una instalación existente
1. Sustituye los archivos publicados por los de esta versión, manteniendo la misma URL/ruta de la PWA.
2. En Android, abre la URL instalada/Chrome, recarga la página y espera unos segundos. El service worker v2 sustituye la caché anterior.
3. Si no ves los cambios: Chrome → Ajustes → Configuración de sitios → [tu dominio] → Almacenamiento → Borrar datos del sitio; después vuelve a abrir la URL. Esto puede borrar datos locales de la app; antes exporta informes, hipótesis y cartera desde sus pantallas.
4. No necesitas instalar un icono nuevo si mantienes la misma URL; la app instalada se actualizará.

## Primera instalación Android
Publica la carpeta `ccl-app` en un hosting HTTPS (GitHub Pages, Netlify, etc.), abre la URL en Chrome Android → menú ⋮ → Instalar aplicación / Añadir a pantalla de inicio.

## Voz
Usa la síntesis de voz del navegador/dispositivo (SpeechSynthesis), no crea archivos MP3. La disponibilidad de voces españolas y la reproducción con pantalla apagada dependen de Android/Chrome y del fabricante. Mantén la pestaña/app abierta para una lectura fiable.

## Límites que siguen vigentes
No incluye generación IA automática de informes, cotizaciones propias en tiempo real, backend, sincronización entre dispositivos, alertas push reales ni ejecución programada 08:00/22:00. Los informes se pegan y guardan manualmente en el almacenamiento local. TradingView puede mostrar datos retrasados. Las API keys no deben introducirse en el frontend.
