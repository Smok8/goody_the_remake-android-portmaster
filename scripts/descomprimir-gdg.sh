#!/bin/sh
# Descomprime en sitio los graficos .gdg que vienen en gzip.
#
# Por que: en el remake los .gdg vienen comprimidos con gzip. Dentro del
# APK, SDL_RWFromFile los leia en crudo (sin descomprimir) y el juego
# arrancaba con pantalla negra y musica. La solucion aplicada en ambos
# ports fue descomprimir los .gdg antes de empaquetar (assets/ en
# Android, carpeta del juego en PortMaster), conservando el mismo nombre
# de archivo.
#
# Uso:  ./descomprimir-gdg.sh [directorio_del_juego]
#       (por defecto, el directorio actual; busca data1/ y data2/)
#
# Solo toca archivos .gdg cuyo contenido sea realmente gzip; si un .gdg
# ya esta descomprimido, lo deja como esta. Es seguro ejecutarlo dos veces.
set -eu

DIR="${1:-.}"
count=0
for f in "$DIR"/data1/*.gdg "$DIR"/data2/*.gdg; do
    [ -f "$f" ] || continue
    # Comprobar magic bytes gzip (1f 8b) antes de tocar nada.
    magic=$(od -An -tx1 -N2 "$f" | tr -d ' \n')
    if [ "$magic" = "1f8b" ]; then
        echo "Descomprimiendo $f"
        gzip -dc "$f" > "$f.tmp"
        mv "$f.tmp" "$f"
        count=$((count + 1))
    fi
done
echo "Listo: $count archivo(s) .gdg descomprimido(s) en $DIR"
