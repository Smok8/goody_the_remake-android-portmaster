# Compilar el port Android de Goody: The Remake 1.5

Reconstruido de la conversación de trabajo original (6 de diciembre de
2026) y contrastado con el README del port. Porter: Smok.

## Base

- Motor y juego: https://github.com/SplinterGU/BennuGD2, carpeta
  `games/Goody` (`Goody.prg`, `data1/`, `data2/`).
- Entorno: Docker Ubuntu 24.04, trabajo en `/work`.
- Dependencias host: `libgl1-mesa`, `libglu1-mesa`, `libtheora` y el
  vendor `sdl-gpu` del propio repo (solo para la compilación host).
- `./build.sh linux` compila el motor host; `bgdc Goody.prg` genera
  `Goody.dcb` (778085 bytes, 112 procesos en la referencia).

## Toolchain Android

- OpenJDK 17.
- Android NDK **27.0.12077973**, API 21.
- ABI: arm64-v8a, armeabi-v7a, x86, x86_64.
- `./build-android-deps.sh` compila las dependencias, entre ellas
  SDL2-2.32.6, Ogg/Vorbis.

## Parches necesarios

1. `patches/0002-bennugd2-i-touch-sdl-fingercancel.patch`:
   `modules/libbginput/i_touch.c` usa `SDL_FINGERCANCEL`, inexistente en
   SDL2-2.32.6. Eliminar rangos y `case` correspondientes.
2. `patches/0001-goody-prg-skip-selector-android-linux.patch` (parte
   Android): el selector de escritorio solo se saltaba en `os_switch`;
   añadir `os_android` forzando `p_completa = 1` e `Idioma = 1`.
   Ojo: `Goody.prg` tiene CRLF y latin-1; editar con regex tolerante.
3. Backend gráfico final: **`USE_SDL2=1 ./build.sh android`**. Con
   SDL_gpu había pantalla negra en Adreno (viewport tras pantalla
   completa); el backend SDL2/OpenGL ES 2.0 lo resolvió.
4. Recursos `.gdg`: descomprimir los gzip antes de empaquetar (ver
   sección siguiente; sin esto, pantalla negra con música).

## Recursos .gdg: hay que descomprimirlos (importante)

Los gráficos `.gdg` del remake (en `data1/` y `data2/`) vienen
**comprimidos en gzip**, aunque conservan la extensión `.gdg`. Dentro
del APK, `SDL_RWFromFile` los leía en crudo, sin descomprimir, y el
resultado era el síntoma clásico de este port: **pantalla negra con
música** (el sonido cargaba, los gráficos no).

La solución aplicada fue **descomprimir los `.gdg` antes de empaquetar**
en `assets/`, conservando el mismo nombre de archivo:

```sh
# En la carpeta del juego (la que contiene data1/ y data2/):
for f in data1/*.gdg data2/*.gdg; do
    gzip -dc "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done
```

O con el script incluido en este repo, que solo toca los `.gdg` cuyo
contenido sea realmente gzip y es seguro ejecutarlo dos veces:

```sh
./scripts/descomprimir-gdg.sh /ruta/al/juego
```

Sin este paso el APK instala y suena, pero no se ve nada.

## Proyecto y APK

```sh
./create_android_project.sh Goody com.coptron.goody
# copiar a mano los .so de cada ABI a jniLibs/<abi>/
# convertir iconos del juego a los tamaños Android
# assets/game.dcb  <- nombre obligatorio (core/bgdi/main.c lo busca así)
# assets/data1, assets/data2 con los .gdg YA descomprimidos (ver arriba)
./gradlew assembleDebug
```

- APK autocontenido: juego en `assets/`, sin permisos ni carpetas
  externas.
- Escalado dinámico con `desktop_get_size`, mando físico SDL2 con
  `select_joy(0)`. Sin controles táctiles.
- Probado en Retroid Pocket 5 (y AYANEO Pocket Air Mini según README).
