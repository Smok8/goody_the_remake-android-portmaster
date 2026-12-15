# Descripciones de release (copiar y pegar en GitHub)

> Estado verificado el 2026-12-15: el repo ya tiene About y las dos
> releases publicadas (Android y PortMaster). Este fichero queda como
> texto de referencia para futuras releases.

## Release Android

**Tag sugerido:** `android-v1.5`
**Título:** Goody: The Remake 1.5 — Android

**Descripción:**

Port nativo para Android de *Goody: The Remake 1.5* (Coptron Game Studio), el remake en 16 bits del clásico de Opera Soft de 1987. John Nelson, alias Goody, vuelve a dar el golpe al Gran Banco de Madrid, ahora en tu consola Android.

### Características

- Ejecución 100 % nativa, compilado con Android NDK r27 para arm64-v8a, armeabi-v7a, x86 y x86_64.
- Renderizado OpenGL ES 2.0 con el backend SDL2 de BennuGD2, compatible con GPUs Adreno, Mali y PowerVR.
- Escalado automático según la pantalla, sin configuración previa.
- Control directo por mando físico (cruceta, sticks y botones) mediante SDL2. No hay controles táctiles: se juega con mando.
- APK autocontenido, con todo el juego dentro, sin permisos ni carpetas externas.
- Recursos gráficos `.gdg` descomprimidos dentro del APK (venían en gzip; sin descomprimir, pantalla negra con música).

### Instalación

Descarga el APK adjunto e instálalo en tu consola o móvil Android. Si el sistema avisa de orígenes desconocidos, permite la instalación desde tu gestor de archivos.

### Probado en

Retroid Pocket 5 y AYANEO Pocket Air Mini.

### Créditos

- Juego original (1987): Gonzalo Suárez / Opera Soft
- Goody: The Remake 1.5: Coptron (Coptron Game Studio)
- Motor BennuGD2: SplinterGU y comunidad BennuGD
- Port Android: Smok

Proyecto de aficionados, sin ánimo de lucro. El remake es freeware de sus autores; este port se comparte gratis y no debe venderse.

---

## Release PortMaster

**Tag sugerido:** `portmaster-v1.5`
**Título:** Goody: The Remake 1.5 — PortMaster aarch64

**Descripción:**

Port nativo para PortMaster de *Goody: The Remake 1.5* (Coptron Game Studio), el remake en 16 bits del clásico de Opera Soft de 1987. El golpe al Gran Banco de Madrid, en tu portátil Linux.

### Características

- Ejecución 100 % nativa aarch64, sin emulación ni capas intermedias.
- Aceleración por hardware KMSDRM / GLES2 usando el SDL2 y las librerías gráficas del propio firmware.
- Pantalla completa automática 640x480, respetando la proporción 4:3 original en paneles 4:3 y 16:9.
- Control nativo por mando mediante SDL2; salida rápida al menú con Select + Start.
- Paquete autocontenido, listo para autoinstall, con los recursos `.gdg` ya descomprimidos.

### Instalación

Copia `Goody-PortMaster-aarch64.zip` en la carpeta `ports/autoinstall/` de tu tarjeta SD y abre PortMaster en la consola para que lo instale automáticamente.

### Probado en

Knulli. Compatible con ROCKNIX, ArkOS, muOS y demás firmwares con soporte PortMaster.

### Créditos

- Juego original (1987): Gonzalo Suárez / Opera Soft
- Goody: The Remake 1.5: Coptron (Coptron Game Studio)
- Motor BennuGD2: SplinterGU y comunidad BennuGD
- Port PortMaster: Smok

Proyecto de aficionados, sin ánimo de lucro. El remake es freeware de sus autores; este port se comparte gratis y no debe venderse.

---

## About del repo (ya aplicado)

Ports de Goody: The Remake 1.5 (Coptron) a Android y PortMaster aarch64 sobre BennuGD2. Probados en Retroid Pocket 5, AYANEO Pocket Air Mini y Knulli.

Topics: goody, bennugd2, portmaster, android, aarch64, retro, opera-soft
