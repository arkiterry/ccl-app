# CCL · Market Intelligence v0.3

PWA estática para GitHub Pages. Mantiene el diseño y módulos de v0.2 y cambia la gestión de informes:

- **Móvil: solo último informe** en `localStorage` (`ccl_latest_report`). Al guardar otro, sustituye al anterior local.
- **Histórico central: todos los informes** en Supabase, privado por usuario autenticado y protegido mediante Row Level Security (RLS).
- Lectura TTS del navegador: informe completo o cada apartado detectado, pausa, continuar, detener y velocidad.
- Conserva radar, laboratorio, cartera manual y gráficos TradingView.

## Importante: qué hace y qué no hace

Esta versión **no genera informes automáticamente** ni ejecuta investigaciones a las 08:00/22:00. Los informes se siguen pegando manualmente en la pantalla Informes. La nube almacena y sincroniza los informes; no es todavía el motor generador. La lectura TTS usa la voz instalada en el móvil y no guarda MP3.

## Desplegar sobre el repositorio GitHub Pages existente

1. Descarga y descomprime el ZIP.
2. En `arkiterry/ccl-app`, entra en **Code**.
3. Pulsa **Add file → Upload files**.
4. Sube el contenido de la carpeta `ccl-app` (incluyendo `index.html`, `sw.js`, `manifest.webmanifest`, `icon.svg`, `README.md` y `supabase-schema.sql`) a la raíz del repositorio. No subas la carpeta exterior `ccl-app` como una subcarpeta.
5. Confirma el commit en `main`.
6. Espera a que GitHub Pages termine el despliegue. La URL no cambia: https://arkiterry.github.io/ccl-app/

El service worker usa caché `ccl-shell-v3` y reemplaza la caché anterior al activarse. Si el móvil sigue mostrando la versión anterior, cierra la PWA, abre la URL en Chrome y recarga. Como último recurso borra los datos del sitio; antes exporta cualquier información local de v0.2.

## Configurar histórico central con Supabase

1. Crea un proyecto en https://supabase.com/.
2. En el proyecto abre **SQL Editor → New query**.
3. Copia y ejecuta todo el contenido de `supabase-schema.sql`.
4. En **Project Settings → API** copia la **Project URL** y la clave pública **anon / publishable**. Nunca uses `service_role` ni una clave secreta en la web.
5. Abre CCL → Informes → Conectar histórico central. Pega URL y clave y pulsa Guardar configuración.
6. Introduce correo y contraseña. Pulsa **Crear cuenta**; si la confirmación por correo está activada, confirma el email. Después inicia sesión.
7. Guarda un informe de prueba y comprueba que aparece en Histórico central. Prueba abrirlo y leer apartados.

RLS limita cada fila a `auth.uid()`: cada cuenta solo puede leer e insertar sus propios informes. La clave pública es apta para el navegador únicamente porque RLS está habilitado. Mantén activadas las políticas y no publiques credenciales privadas.

## Almacenamiento y privacidad

- El móvil guarda un único objeto de informe, sustituido al guardar uno nuevo.
- Supabase conserva todos los informes del usuario hasta que se borren desde la base de datos (no hay borrado de histórico desde la interfaz en esta versión).
- URL, clave pública y sesión se guardan en el almacenamiento del navegador. La contraseña no se guarda por la app; la gestiona la sesión de Supabase.
- Las hipótesis, laboratorio y operaciones siguen guardándose localmente en este dispositivo en esta versión; todavía no se sincronizan a Supabase.
- La PWA carga la librería cliente de Supabase desde un CDN, por lo que la primera conexión a la nube requiere Internet.

## Compatibilidad

Se recomienda Chrome actualizado en Android. La lectura depende de SpeechSynthesis y de las voces españolas instaladas. La reproducción con pantalla apagada puede variar según dispositivo y navegador.
