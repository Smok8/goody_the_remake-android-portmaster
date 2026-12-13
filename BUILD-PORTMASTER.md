# Compilar el port PortMaster de Goody: The Remake 1.5

Reconstruido de la conversación de trabajo original (6 de diciembre de
2026) y contrastado con el README del port. Porter: Smok.

## Base

- Motor y juego: https://github.com/SplinterGU/BennuGD2, carpeta
  `games/Goody` (`Goody.prg`, `data1/`, `data2/`).
- `bgdc Goody.prg` genera `Goody.dcb` (778085 bytes, 112 procesos).

## Compilación cruzada aarch64

- Entorno Debian Bookworm multiarch arm64 con `gcc-aarch64-linux-gnu`.
- **`USE_SDL2=1 ./build.sh linux`** compila `bgdi` y los módulos del
  motor para aarch64 con backend SDL2/OpenGL ES 2.0 (KMSDRM en consola).
- Ajustes en `g_shaders.h` y `g_video.c` para eliminar dependencias de
  GLEW y OpenGL de escritorio.
- No empaquetar `libSDL2` ni librerías del sistema (GLES, libc): las
  aporta el firmware, para compatibilidad entre Knulli, ROCKNIX, ArkOS
  y muOS. En `goody/libs/` solo librerías auxiliares (SDL2_image,
  SDL2_mixer, ogg, vorbis, theora, etc.).

## Parche del juego

`patches/0001-goody-prg-skip-selector-android-linux.patch` (parte
Linux): añadir `os_linux` a la detección de consola para saltar el
selector de escritorio y arrancar en pantalla completa 640x480 con
escalado 4:3 en paneles 4:3 y 16:9. Recompilar `Goody.dcb` con `bgdc`.

## Recursos .gdg descomprimidos

Igual que en Android, el paquete lleva los **recursos descomprimidos**:
los gráficos `.gdg` de `data1/` y `data2/` vienen en gzip y hay que
descomprimirlos antes de empaquetar, conservando el nombre de archivo,
para que el motor los lea directamente:

```sh
./scripts/descomprimir-gdg.sh /ruta/al/juego
# o a mano:
for f in data1/*.gdg data2/*.gdg; do
    gzip -dc "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done
```

En Android este paso era imprescindible (pantalla negra con música si
no); en PortMaster se aplicó el mismo criterio y el zip se entrega con
los recursos ya descomprimidos, listos para instalar.

## Paquete PortMaster

- Lanzador `Goody.sh`: exporta `LD_LIBRARY_PATH` hacia `goody/libs/` y
  ejecuta `bgdi` con el bytecode.
- Mando nativo SDL2 (`select_joy(0)`); gptokeyb opcional para salir con
  Select + Start.
- `port.json` con **`version: 4` fijo**: ese campo es la versión del
  esquema de PortMaster (máximo 4), no la del paquete. La versión del
  paquete va en el nombre del zip. Valores mayores hacen que el
  autoinstall falle sin extraer nada.
- `gameinfo.xml` con los datos del juego.
- Instalación: copiar el zip en `ports/autoinstall/` y abrir
  PortMaster. Probado en Knulli.

Pendiente en la conversación original: limpieza final del zip y
revisión de licencias incluidas en el paquete.
