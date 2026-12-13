# Cómo se hizo: Goody: The Remake en Android y PortMaster

Documento de reconstrucción de ambos ports, contrastado con la
conversación de trabajo original (6 de diciembre de 2026, unos 105
turnos) y con los README de cada port. Lo marcado como **verificado**
consta en esas fuentes; los parches de `patches/` son reconstrucciones
fieles de los cambios descritos allí.

## Base común (verificado)

- Juego: *Goody: The Remake 1.5* (Coptron), en su adaptación a BennuGD2 de
  SplinterGU, que vive en el repo oficial https://github.com/SplinterGU/BennuGD2
  bajo `games/Goody`.
- Motor: BennuGD2. El juego es un programa BennuGD (`Goody.prg`) que se
  compila a bytecode (`Goody.dcb`) con `bgdc` y se ejecuta con el
  intérprete `bgdi` más los módulos del motor (libbggfx, libmod_gfx,
  libmod_sound, etc.).
- Backend gráfico en ambos ports: `USE_SDL2` (OpenGL ES 2.0), no SDL_gpu.
- Control: mando nativo por SDL2 con `select_joy(0)` en el código del juego.

## Port Android (verificado)

1. **Compilación cruzada**: entorno Docker con Android SDK/NDK **r27**,
   compilando desde cero el runtime (`bgdrtm`) y los módulos de BennuGD2
   (libbggfx, libmod_gfx, libmod_sound, SDL2, Ogg/Vorbis) para
   arm64-v8a, armeabi-v7a, x86 y x86_64.
2. **Backend gráfico**: SDL_gpu dejaba pantalla negra en Adreno tras el
   cambio a pantalla completa. Se sustituyó por `USE_SDL2`, ajustando
   `g_video.c` para inicializar OpenGL ES 2.0 nativo.
3. **Recursos .gdg descomprimidos** (paso clave): los gráficos `.gdg`
   de `data1/` y `data2/` venían comprimidos en gzip, con la misma
   extensión. Dentro del APK, `SDL_RWFromFile` los leía en crudo, sin
   descomprimir, provocando pantalla negra con música. Solución:
   descomprimir cada `.gdg` antes de empaquetar en `assets/`,
   conservando el nombre (`gzip -dc` sobre el propio archivo; script en
   `scripts/descomprimir-gdg.sh`). El mismo criterio se aplicó al
   paquete PortMaster, que lleva los recursos ya descomprimidos.
4. **Código del juego**: `Goody.prg` adaptado para consola Android,
   detección de resolución con `desktop_get_size` y mando con
   `select_joy(0)`.
5. **Empaquetado**: Gradle, APK autocontenido sin permisos ni carpetas
   externas. Probado en Retroid Pocket 5 y AYANEO Pocket Air Mini.

### Detalle verificado (Android)
- OpenJDK 17, NDK 27.0.12077973, API 21, SDL2-2.32.6 vía
  `build-android-deps.sh`.
- Parche `i_touch.c`: `SDL_FINGERCANCEL` no existe en SDL2-2.32.6;
  eliminados rangos y `case` (ver `patches/0002-...`).
- `Goody.prg`: selector solo saltado en `os_switch`; parche
  `os_switch || os_android` con `p_completa = 1`, `Idioma = 1`
  (CRLF/latin-1, ver `patches/0001-...`).
- Proyecto con `create_android_project.sh Goody com.coptron.goody`,
  `jniLibs/` copiado a mano, iconos convertidos y
  `assets/game.dcb` (nombre obligatorio según `core/bgdi/main.c`).
- `gradlew assembleDebug`.

## Port PortMaster aarch64 (verificado)

1. **Compilación cruzada**: entorno Debian multiarquitectura con
   `aarch64-linux-gnu`, `USE_SDL2=1`, compilando el runtime `bgdi` y los
   **14 módulos** del motor.
2. **Parches del motor**: ajustes en `g_shaders.h` y `g_video.c` para
   eliminar dependencias de GLEW y OpenGL de escritorio, dejando OpenGL
   ES 2.0 sobre KMSDRM.
3. **Código del juego**: añadido `os_linux` en la rutina de detección de
   consola de `Goody.prg` para saltar el lanzador de configuración de
   escritorio, arrancar en pantalla completa 640x480 y escalar respetando
   4:3. Bytecode final `Goody.dcb` compilado con `bgdc`.
4. **Dependencias**: en `goody/libs/` solo las librerías auxiliares
   (SDL2_image, SDL2_mixer, ogg, vorbis, theora, etc.); fuera libSDL2,
   GLES y libc, que aporta el firmware, para compatibilidad entre
   Knulli, ROCKNIX, ArkOS y muOS.
5. **Recursos descomprimidos**: los `.gdg` en gzip se descomprimieron
   antes de empaquetar, igual que en Android
   (`scripts/descomprimir-gdg.sh`); el zip va listo para instalar.
6. **Control y salida**: mando nativo SDL2 (`select_joy(0)`) más gptokeyb
   para salir con Select + Start.
7. **Instalación**: zip en `ports/autoinstall/`, instalación automática
   desde PortMaster. Probado en Knulli.

### Nota PortMaster (aprendida después)
El campo `version` de `port.json` es la versión del **esquema** de
PortMaster (máximo 4), no la versión del paquete. Debe ir fijo a `4`;
la versión del paquete va en el nombre del zip. Valores mayores hacen
que el autoinstall falle sin extraer nada.

### Detalle verificado (PortMaster)
- Debian Bookworm multiarch arm64, `gcc-aarch64-linux-gnu`,
  `USE_SDL2=1 ./build.sh linux`.
- Lanzador `Goody.sh` con `LD_LIBRARY_PATH` hacia `goody/libs/`.
- Pendiente en la conversación original: limpieza final del zip y
  licencias del paquete.
- `port.json` (version 4 fijo) y `gameinfo.xml`.

## Licencias

- BennuGD2: MIT (repo oficial de SplinterGU).
- *Goody: The Remake*: freeware de Coptron; gráficos, música y sonido de
  sus autores. Proyecto sin ánimo de lucro, no vender.
- *Goody* original: Opera Soft / Gonzalo Suárez.
