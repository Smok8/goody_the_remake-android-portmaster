# 🕵️ Goody: The Remake — Ports Android y PortMaster

📸 **Capturas del port (640×480):**

![En juego](screenshots/screenshot.png)

Ports nativos de **Goody: The Remake 1.5** para Android y para consolas Linux
con PortMaster (aarch64), hechos por **Smok**.

![Goody: The Remake en juego](https://cdn.mobygames.com/screenshots/11469538-goody-the-remake-windows-policeman.png)

*Captura de Goody: The Remake (Coptron Game Studio), remake freeware del
clásico de Opera Soft.*

## 🎩 El juego

*Goody* (1987/1988, Opera Soft) es una videoaventura de la Edad de Oro del
software español, diseñada y programada por Gonzalo (Gonzo) Suárez, con
gráficos de Carlos A. Díaz de Castro. Controlas a John Nelson, alias Goody,
un ladrón de guante blanco decidido a dar el golpe al Gran Banco de Madrid,
esquivando al agente Rodríguez por calles, alcantarillas y metro, con
ladrillos y una escalera telescópica.

*Goody: The Remake* (Coptron Game Studio, freeware) rehace el clásico con
gráficos estilo 16 bits a 640x480 y banda sonora reorquestada, manteniendo
jugabilidad, niveles y dificultad, sobre el motor Fenix/BennuGD. La
adaptación a BennuGD2 es de SplinterGU (2011) y vive en el repositorio
oficial de BennuGD2, en `games/Goody`.

## ⬇️ Descargas

En la página de [Releases](../../releases) de este repositorio:

- **Android**: APK nativo multiarquitectura (arm64-v8a, armeabi-v7a, x86,
  x86_64), probado en Retroid Pocket 5 y AYANEO Pocket Air Mini.
- **PortMaster**: `Goody-PortMaster-aarch64.zip`, probado en Knulli y
  compatible con ROCKNIX, ArkOS, muOS y demás firmwares con PortMaster.

## 📦 Instalación

### 📱 Android
Instala el APK directamente. Todo el juego va dentro de `assets/`, sin
permisos ni carpetas externas. Mando físico reconocido directamente por
SDL2 (cruceta, sticks y botones).

### 🕹️ PortMaster
Copia `Goody-PortMaster-aarch64.zip` en `ports/autoinstall/` de tu tarjeta
SD y abre PortMaster en la consola para que lo instale automáticamente.
Salida rápida con Select + Start (gptokeyb).

## ⚙️ Características técnicas

### 📱 Android
- Compilado con Android NDK 27.0.12077973 (API 21), multiarquitectura.
- Sin controles táctiles: pensado para consolas Android con mando.
- Renderizado OpenGL ES 2.0 con el backend `USE_SDL2` de libbggfx
  (compatible Adreno, Mali, PowerVR).
- Escalado dinámico según resolución nativa (`desktop_get_size`).
- Control directo por mando vía SDL2 (`select_joy(0)`).
- Recursos `.gdg` descomprimidos dentro del APK: venían en gzip y, sin
  descomprimir, el juego arrancaba con pantalla negra y música (ver
  [BUILD-ANDROID.md](BUILD-ANDROID.md)).

### 🕹️ PortMaster
- Ejecución nativa aarch64, sin emulación.
- Aceleración por hardware KMSDRM / GLES2, enlazando el libSDL2 y las
  librerías gráficas del propio firmware.
- Pantalla completa 640x480 automática (detecta `os_linux`, omite el
  lanzador de escritorio), relación 4:3 respetada en paneles 4:3 y 16:9.
- Paquete autocontenido: intérprete `bgdi`, módulos del motor, librerías
  auxiliares y recursos descomprimidos.

El detalle de cómo se hizo cada port está en [COMO-SE-HIZO.md](COMO-SE-HIZO.md),
con pasos de compilación en [BUILD-ANDROID.md](BUILD-ANDROID.md) y
[BUILD-PORTMASTER.md](BUILD-PORTMASTER.md), parches en `patches/` y el
script `scripts/descomprimir-gdg.sh` para los gráficos `.gdg` en gzip.

## ✅ Estado y limitaciones

- Android probado en Retroid Pocket 5 y AYANEO Pocket Air Mini;
  PortMaster probado en Knulli (compatible en principio con ROCKNIX,
  ArkOS y muOS, sin verificar en cada uno).
- Sin controles táctiles en Android: se juega con mando físico.
- Este repo contiene documentación, parches y el script de `.gdg`; no
  contiene el juego, sus assets ni los binarios (van en las releases).
  Los parches son reconstrucciones fieles de los cambios aplicados,
  no diffs generados automáticamente: ver la nota en
  [COMO-SE-HIZO.md](COMO-SE-HIZO.md).
- Si lo pruebas, cuenta consola/firmware y qué ves en pantalla: el
  síntoma «pantalla negra con música» apunta a `.gdg` sin descomprimir.

## 📜 Créditos y licencia

- Juego original (1987): Gonzalo Suárez / Opera Soft.
- *Goody: The Remake*: Coptron (Coptron Game Studio) — freeware.
- Adaptación a BennuGD2: SplinterGU (2011).
- Motor BennuGD2: SplinterGU y comunidad BennuGD,
  https://github.com/SplinterGU/BennuGD2 (licencia MIT).
- Ports Android y PortMaster: compilación cruzada, adaptación y
  empaquetado por Smok.

Proyecto de aficionados, sin ánimo de lucro y sin relación con Opera Soft ni
Coptron. Los gráficos, música y sonido del remake pertenecen a sus autores;
el juego es gratuito y no se puede vender.

## 🔗 Enlaces

- Ficha del remake: https://computeremuzone.com/ficha/95/goody-the-remake
- Motor BennuGD2: https://github.com/SplinterGU/BennuGD2
- Goody en Wikipedia: https://es.wikipedia.org/wiki/Goody
